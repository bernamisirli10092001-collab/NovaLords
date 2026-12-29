// NovaTunes video server: gives a YouTube video as ONE small WebM file (video only, 360p).
// A video is prepared once (cut out without re-encoding when it is already WebM) and every viewer gets the same file.
//   GET /v/<id>/info?key=      -> { duration }
//   GET /v/<id>/full.webm?key= -> the whole video (waits until it is ready)
// Needs yt-dlp and ffmpeg on PATH.
// Env: PORT, VIDEO_KEY (optional shared secret), YTDLP_COOKIES (optional cookies.txt), YTDLP_ARGS,
//      MAX_JOBS, MAX_LOOKUPS, MAX_DURATION (seconds, default 3600)
import http from "node:http";
import fs from "node:fs/promises";
import { createReadStream } from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawn } from "node:child_process";

const PORT = Number(process.env.PORT) || 8080;
const MAX_DURATION = Number(process.env.MAX_DURATION) || 3600;
const MAX_JOBS = Number(process.env.MAX_JOBS) || 6; // videos being prepared at the same time
const MAX_LOOKUPS = Number(process.env.MAX_LOOKUPS) || 3; // yt-dlp runs at the same time
const KEY = process.env.VIDEO_KEY || "";
const DIR = path.join(os.tmpdir(), "novatunes-video");
const IDLE_MS = 10 * 60 * 1000;
const WAIT_MS = 5 * 60 * 1000; // how long a viewer waits for a video to be prepared

const jobs = new Map(); // id -> job
const starting = new Map(); // id -> Promise<job>
const hits = new Map();
let preparing = 0;

const send = (res, status, body, type = "text/plain; charset=utf-8", extra = {}) => {
  res.writeHead(status, { "content-type": type, "cache-control": "no-store", ...extra });
  res.end(body);
};
const fail = (message, status) => Object.assign(new Error(message), { status });
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

function run(cmd, args, timeoutMs) {
  return new Promise((resolve, reject) => {
    const p = spawn(cmd, args, { stdio: ["ignore", "pipe", "pipe"] });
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

// yt-dlp is heavy: only a few lookups run at once, the others wait in line
let lookups = 0;
const lookupQueue = [];
async function lookup(id) {
  if (lookups >= MAX_LOOKUPS) await new Promise((resolve) => lookupQueue.push(resolve));
  else lookups++;
  try {
    return await lookupNow(id);
  } finally {
    const next = lookupQueue.shift();
    if (next) next(); // hands its place to the next one in line
    else lookups--;
  }
}

async function lookupNow(id) {
  const args = [
    "--no-playlist", "--no-warnings", "-f", "bestvideo[height<=360][ext=webm]/bestvideo[height<=360]/best[height<=360]",
    "--print", "%(duration)s", "--print", "%(ext)s", "--print", "urls",
  ];
  if (process.env.YTDLP_COOKIES) args.push("--cookies", process.env.YTDLP_COOKIES);
  if (process.env.YTDLP_ARGS) args.push(...process.env.YTDLP_ARGS.split(" ").filter(Boolean));
  args.push("https://www.youtube.com/watch?v=" + id);
  const lines = (await run("yt-dlp", args, 45000)).trim().split("\n");
  const duration = Number(lines[0]);
  const url = lines[2];
  if (!Number.isFinite(duration) || duration <= 0 || !/^https?:\/\//.test(url || "")) throw fail("no video", 404);
  if (duration > MAX_DURATION) throw fail("video too long", 413);
  return { duration, copy: lines[1] === "webm", url };
}

async function startJob(id) {
  if (preparing >= MAX_JOBS) throw fail("busy", 429);
  const info = await lookup(id);
  const dir = path.join(DIR, id);
  await fs.rm(dir, { recursive: true, force: true });
  await fs.mkdir(dir, { recursive: true });
  const job = { id, dir, file: path.join(dir, "full.webm"), duration: info.duration, done: false, failed: false, last: Date.now(), child: null };
  const video = info.copy
    ? ["-c:v", "copy"] // already WebM: no re-encoding
    : ["-vf", "scale=-2:360", "-c:v", "libvpx", "-b:v", "450k", "-deadline", "realtime", "-cpu-used", "8"];
  const part = job.file + ".part";
  const child = spawn("ffmpeg", [
    "-y", "-loglevel", "error", "-reconnect", "1", "-reconnect_streamed", "1", "-i", info.url, "-an", ...video, "-f", "webm", part,
  ], { stdio: ["ignore", "ignore", "pipe"] });
  let err = "";
  child.stderr.on("data", (d) => (err = (err + d).slice(-1000)));
  const timer = setTimeout(() => child.kill("SIGKILL"), Math.max(10 * 60 * 1000, info.duration * 1000)); // long videos get more time
  preparing++;
  job.child = child;
  const finish = async (ok) => {
    clearTimeout(timer);
    preparing--;
    if (ok) {
      try { await fs.rename(part, job.file); } catch { ok = false; }
    }
    job.failed = !ok && !job.killed;
    job.done = true;
    if (job.failed) console.log("ffmpeg " + id + ": " + err.trim().split("\n").pop());
  };
  child.on("close", (code) => finish(code === 0));
  child.on("error", () => finish(false));
  jobs.set(id, job);
  return job;
}

function getJob(id) {
  const known = jobs.get(id);
  if (known && !known.failed) { known.last = Date.now(); return Promise.resolve(known); }
  if (known) jobs.delete(id);
  let p = starting.get(id);
  if (!p) {
    p = startJob(id).finally(() => starting.delete(id));
    starting.set(id, p);
  }
  return p;
}

function limited(ip) {
  const now = Date.now();
  const list = (hits.get(ip) || []).filter((t) => now - t < 60000);
  list.push(now);
  if (hits.size > 5000) hits.clear();
  hits.set(ip, list);
  return list.length > 120;
}

const server = http.createServer(async (req, res) => {
  try {
    if (req.method !== "GET") return send(res, 405, "method not allowed");
    const ip = (req.headers["x-forwarded-for"] || req.socket.remoteAddress || "?").toString().split(",")[0].trim();
    if (limited(ip)) return send(res, 429, "too many requests");
    const url = new URL(req.url, "http://x");
    if (url.pathname === "/") return send(res, 200, "novatunes video server");
    if (KEY && url.searchParams.get("key") !== KEY) return send(res, 401, "bad key");
    const m = /^\/v\/([\w-]{11})\/(info|full\.webm)$/.exec(url.pathname);
    if (!m) return send(res, 404, "not found");
    const job = await getJob(m[1]);
    if (m[2] === "info") return send(res, 200, JSON.stringify({ duration: job.duration }), "application/json");
    const until = Date.now() + WAIT_MS;
    while (!job.done && Date.now() < until) await sleep(250);
    job.last = Date.now();
    if (job.failed) throw fail("could not get the video", 502);
    if (!job.done) throw fail("not ready", 504);
    const size = (await fs.stat(job.file)).size;
    res.writeHead(200, { "content-type": "video/webm", "content-length": size, "cache-control": "no-store" });
    createReadStream(job.file).pipe(res);
  } catch (e) {
    console.log(String(e.message || e));
    const status = e.status || 502;
    send(res, status, status === 429 ? "busy, try again" : status === 413 ? "video too long" : status === 504 ? "not ready" : "could not get the video");
  }
});

await fs.rm(DIR, { recursive: true, force: true });
await fs.mkdir(DIR, { recursive: true });
setInterval(async () => { // videos nobody watches any more are removed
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
