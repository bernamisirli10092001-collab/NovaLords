// NovaTunes video server: turns an MP4 into the small WebM that Roblox can play. It never talks to YouTube.
// The player downloads the MP4 itself (through the same converter service as the audio), hands the download link
// to this server, and this server makes the WebM. A video is converted once; every viewer gets the same file.
//   GET /check?key=                 -> "ok"                       (is the server up, is the key right)
//   GET /v/<id>/have?key=           -> 200 if that video is ready, 404 if not
//   GET /v/<id>/full.webm?key=      -> the WebM of a ready video
//   GET /convert?id=&url=&key=      -> downloads the MP4 from url, converts it, answers with the WebM
// Needs ffmpeg and ffprobe on PATH.
// Env: PORT, VIDEO_KEY (optional shared secret), MAX_JOBS, MAX_DURATION (seconds, default 3600), MAX_MB (default 300)
//      ALLOW_LOCAL_URLS=1 (testing only: lets /convert fetch from http/private addresses)
import http from "node:http";
import dns from "node:dns/promises";
import net from "node:net";
import fs from "node:fs/promises";
import { createReadStream, createWriteStream } from "node:fs";
import { Transform } from "node:stream";
import { pipeline } from "node:stream/promises";
import { Readable } from "node:stream";
import os from "node:os";
import path from "node:path";
import { spawn } from "node:child_process";

const PORT = Number(process.env.PORT) || 8080;
const MAX_DURATION = Number(process.env.MAX_DURATION) || 3600;
const MAX_JOBS = Number(process.env.MAX_JOBS) || 4; // videos being converted at the same time
const MAX_BYTES = (Number(process.env.MAX_MB) || 300) * 1024 * 1024;
const KEY = process.env.VIDEO_KEY || "";
const LOCAL_OK = process.env.ALLOW_LOCAL_URLS === "1";
const DIR = path.join(os.tmpdir(), "novatunes-video");
const IDLE_MS = 10 * 60 * 1000;
const WAIT_MS = 5 * 60 * 1000;
const ID = /^[\w-]{11}$/;

const jobs = new Map(); // id -> job
const hits = new Map();
let preparing = 0;

const send = (res, status, body, type = "text/plain; charset=utf-8", extra = {}) => {
  res.writeHead(status, { "content-type": type, "cache-control": "no-store", ...extra });
  res.end(body);
};
const fail = (message, status) => Object.assign(new Error(message), { status });
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

function run(cmd, args, timeoutMs, job) {
  return new Promise((resolve, reject) => {
    const p = spawn(cmd, args, { stdio: ["ignore", "pipe", "pipe"] });
    if (job) job.child = p;
    let out = "", err = "";
    const timer = setTimeout(() => p.kill("SIGKILL"), timeoutMs);
    p.stdout.on("data", (d) => (out += d));
    p.stderr.on("data", (d) => (err = (err + d).slice(-2000)));
    p.on("error", (e) => { clearTimeout(timer); reject(e); });
    p.on("close", (code) => {
      clearTimeout(timer);
      code === 0 ? resolve(out) : reject(new Error(`${cmd} exited ${code}: ${err.trim().split("\n").pop()}`));
    });
  });
}

// ---- the server must not be usable to reach private addresses ----
function isPrivate(ip) {
  if (net.isIPv6(ip)) {
    const l = ip.toLowerCase();
    if (l.startsWith("::ffff:")) return isPrivate(l.slice(7));
    return l === "::1" || l === "::" || l.startsWith("fc") || l.startsWith("fd") || l.startsWith("fe8") || l.startsWith("fe9") || l.startsWith("fea") || l.startsWith("feb");
  }
  const [a, b] = ip.split(".").map(Number);
  return a === 0 || a === 10 || a === 127 || a >= 224 || (a === 169 && b === 254) || (a === 172 && b >= 16 && b <= 31) || (a === 192 && b === 168) || (a === 100 && b >= 64 && b <= 127);
}

async function checkUrl(raw) {
  let u;
  try { u = new URL(raw); } catch { throw fail("bad url", 400); }
  if (!LOCAL_OK && (u.protocol !== "https:" || (u.port && u.port !== "443") || u.username || u.password)) throw fail("bad url", 400);
  if (LOCAL_OK && u.protocol !== "https:" && u.protocol !== "http:") throw fail("bad url", 400);
  if (!LOCAL_OK) {
    let addrs;
    try { addrs = await dns.lookup(u.hostname, { all: true }); } catch { throw fail("bad url", 400); }
    if (!addrs.length || addrs.some((a) => isPrivate(a.address))) throw fail("bad url", 400);
  }
  return u;
}

async function download(raw, file) { // follows a few redirects, checks every hop, stops at MAX_BYTES
  let url = raw;
  for (let hop = 0; hop < 4; hop++) {
    const u = await checkUrl(url);
    const res = await fetch(u, { redirect: "manual", signal: AbortSignal.timeout(5 * 60 * 1000) });
    if (res.status >= 300 && res.status < 400 && res.headers.get("location")) {
      url = new URL(res.headers.get("location"), u).toString();
      continue;
    }
    if (!res.ok || !res.body) throw fail("download failed", 502);
    let size = 0;
    const cap = new Transform({
      transform(chunk, _enc, cb) {
        size += chunk.length;
        size > MAX_BYTES ? cb(fail("file too big", 413)) : cb(null, chunk);
      },
    });
    await pipeline(Readable.fromWeb(res.body), cap, createWriteStream(file));
    return;
  }
  throw fail("too many redirects", 502);
}

async function prepare(job, url) {
  await fs.rm(job.dir, { recursive: true, force: true });
  await fs.mkdir(job.dir, { recursive: true });
  const src = path.join(job.dir, "src.mp4");
  await download(url, src);
  const probe = JSON.parse(await run("ffprobe", ["-v", "error", "-select_streams", "v:0", "-show_entries", "stream=codec_name:format=format_name,duration", "-of", "json", src], 30000, job));
  const codec = probe.streams?.[0]?.codec_name;
  const duration = Number(probe.format?.duration);
  if (!codec) throw fail("not a video", 502);
  if (Number.isFinite(duration) && duration > MAX_DURATION) throw fail("video too long", 413);
  const webm = /webm|matroska/.test(probe.format?.format_name || "") && (codec === "vp8" || codec === "vp9");
  const video = webm
    ? ["-c:v", "copy"] // already WebM: no re-encoding
    : ["-vf", "scale=-2:'min(360,ih)'", "-c:v", "libvpx", "-b:v", "450k", "-deadline", "realtime", "-cpu-used", "8"];
  const part = job.file + ".part";
  const budget = Math.max(10 * 60 * 1000, (duration || 600) * 1000);
  await run("ffmpeg", ["-y", "-loglevel", "error", "-i", src, "-an", ...video, "-f", "webm", part], budget, job);
  await fs.rename(part, job.file);
  await fs.rm(src, { force: true });
}

// registered at once (no await in between), so many viewers asking together share one job
function startJob(id, url) {
  if (preparing >= MAX_JOBS) throw fail("busy", 429);
  const dir = path.join(DIR, id);
  const job = { id, dir, file: path.join(dir, "full.webm"), done: false, failed: false, killed: false, status: 502, last: Date.now(), child: null };
  jobs.set(id, job);
  preparing++;
  prepare(job, url)
    .catch((e) => {
      job.failed = !job.killed;
      job.status = e.status || 502;
      console.log("convert " + id + ": " + String(e.message || e).slice(0, 300));
    })
    .finally(() => {
      job.done = true;
      preparing--;
    });
  return job;
}

const ready = (job) => job && job.done && !job.failed;

function limited(ip) {
  const now = Date.now();
  const list = (hits.get(ip) || []).filter((t) => now - t < 60000);
  list.push(now);
  if (hits.size > 5000) hits.clear();
  hits.set(ip, list);
  return list.length > 120;
}

async function serve(res, job) {
  job.last = Date.now();
  const size = (await fs.stat(job.file)).size;
  res.writeHead(200, { "content-type": "video/webm", "content-length": size, "cache-control": "no-store" });
  createReadStream(job.file).pipe(res);
}

const server = http.createServer(async (req, res) => {
  try {
    if (req.method !== "GET") return send(res, 405, "method not allowed");
    const ip = (req.headers["x-forwarded-for"] || req.socket.remoteAddress || "?").toString().split(",")[0].trim();
    if (limited(ip)) return send(res, 429, "too many requests");
    const url = new URL(req.url, "http://x");
    if (url.pathname === "/") return send(res, 200, "novatunes video server");
    if (KEY && url.searchParams.get("key") !== KEY) return send(res, 401, "bad key");
    if (url.pathname === "/check") return send(res, 200, "ok");

    const m = /^\/v\/([\w-]{11})\/(have|full\.webm)$/.exec(url.pathname);
    if (m) {
      const job = jobs.get(m[1]);
      if (!ready(job)) return send(res, 404, "not ready");
      return m[2] === "have" ? send(res, 200, "ready") : await serve(res, job);
    }

    if (url.pathname === "/convert") {
      const id = url.searchParams.get("id") || "";
      if (!ID.test(id)) return send(res, 400, "bad id");
      let job = jobs.get(id);
      if (job && job.failed) { jobs.delete(id); job = null; }
      if (!job) {
        const link = url.searchParams.get("url") || "";
        await checkUrl(link); // refuse bad addresses before anything is created
        job = jobs.get(id) || startJob(id, link); // another viewer may have started it meanwhile
      }
      job.last = Date.now();
      const until = Date.now() + WAIT_MS;
      while (!job.done && Date.now() < until) await sleep(250);
      if (job.failed) throw fail("could not convert", job.status);
      if (!job.done) throw fail("not ready", 504);
      return await serve(res, job);
    }
    send(res, 404, "not found");
  } catch (e) {
    console.log(String(e.message || e));
    const status = e.status || 502;
    send(res, status, status === 429 ? "busy, try again" : status === 413 ? "too big or too long" : status === 400 ? "bad request" : status === 504 ? "not ready" : "could not convert");
  }
});

await fs.rm(DIR, { recursive: true, force: true });
await fs.mkdir(DIR, { recursive: true });
setInterval(async () => { // videos nobody asks for any more are removed
  for (const [id, job] of jobs) {
    if (Date.now() - job.last > IDLE_MS) {
      job.killed = true;
      job.child?.kill("SIGKILL");
      jobs.delete(id);
      await fs.rm(job.dir, { recursive: true, force: true });
    }
  }
}, 60 * 1000).unref();
server.listen(PORT, () => console.log("listening on " + PORT));
