--[[
	╔════════════════════════════════════════════════════════════════╗
	║  NovaHub v7.3.9                                                ║
	║  Movement · Target · Visuals · Tools · Map · System            ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.3.9                                                 ║
	║  • Smoother interface changes: picking a color or dragging the ║
	║    interface size no longer repaints the whole menu each step; ║
	║    hidden pages catch up right after you let go                ║
	║  • The feature list re-sorts once after a resize, not on every ║
	║    step of it                                                  ║
	║  • Color wheel on phones: the marker now follows the finger    ║
	║    exactly (it sat a little above it before)                   ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.3.8                                                 ║
	║  • Corners are soft by default (also for old saves that never  ║
	║    picked a style); Reset appearance returns to soft           ║
	║  • Footer: the unload button fits its label in every           ║
	║    language and no longer overlaps the pin button              ║
	║  • Multi Teleport to Parts now follows Smooth teleport (it     ║
	║    always jumped); new "Parts" row in Customize > Teleport     ║
	║  • Customize: keep facing, land higher, stop momentum,         ║
	║    teleport message, target leave/respawn alerts, unload       ║
	║    confirmation (7 new settings)                               ║
	║  • Rainbow interface color by default, with a speed slider     ║
	║    (Settings > Colors); picking an accent color turns it off   ║
	║  • Neon edges glow much brighter: wider halo, stronger         ║
	║    resting light, new Neon strength slider (Effects)           ║
	║  • New sounds: soft tick for clicks, rising chime for ok,      ║
	║    even pair for warnings, falling pair for errors             ║
	║  • Cards with many options now fold the extra ones behind an   ║
	║    "Advanced (n)" row: ESP 21 > 7 shown, Server Position 9 > 3,║
	║    Aimbot and Silent Aim hitbox. Values still save and apply   ║
	║  • Feature badges are one emoji each (cards and pinned buttons);║
	║    no drawn icon or letters are used for features any more     ║
	║  • Fixed: rectangles instead of arrows. Card expand arrows,    ║
	║    run and menu arrows, Advanced row, update button and the    ║
	║    first-run guide no longer use text symbols                  ║
	║  • Home category rail redesigned: framed panel, icon, name and ║
	║    count on every chip, hover effect; the selection bar no     ║
	║    longer runs into the text                                   ║
	║  • Pinned buttons (phones): emoji and name always readable,     ║
	║    the active state is a soft tint instead of a bright fill     ║
	║  • Pinning a side menu opens a small copy of it next to the     ║
	║    button; opening that menu in the main window closes it       ║
	║  • Settings > Version history: every version's changes can     ║
	║    be read inside the script (one tap per version)             ║
	║  • Fixed: "AbsoluteVisible is not a valid member" errors when  ║
	║    changing colors or size (visibility is now checked by       ║
	║    walking up the parents)                                     ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.3.7                                                 ║
	║  • Hitbox expander (Target): bigger hitboxes, size and         ║
	║    see-through settings, restored when turned off              ║
	║  • Hitbox body parts: center, head, torso, arms, legs, all     ║
	║  • Unload: labeled footer button and a Settings button; emoji  ║
	║    boxes fixed (text icons by default, emoji optional)         ║
	║  • Drawn UI icons replace every emoji: feature cards, buttons, ║
	║    page titles, toasts and the header. They follow the accent  ║
	║    color and stay sharp at any size; no images are used        ║
	║  • Text can carry an icon: {i:name}Label (internal marker)     ║
	║  • Removed the emoji icon-style setting and the emoji filter   ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.3.6                                                 ║
	║  • Fixed: text boxes in options kicked you out in 2 columns    ║
	║  • Merged cards: servers, checkpoints, part target, auto       ║
	║    teleport, undo, target status, distance measure             ║
	║  • Aimbot and Silent Aim rewritten, [BETA] tag removed         ║
	║  • Color wheel for accent and background colors                ║
	║  • Interface settings moved to a side menu: layout, colors,    ║
	║    effects. New: corner style, animations, reset appearance    ║
	║  • Smoother color, size and transparency changes               ║
	║  • Less stutter when dragging sliders: reused click sound,     ║
	║    save waits for calm, lighter neon, one undo step per drag   ║
	║  • Fixed: lag while changing option sliders. The feature is    ║
	║    told 15 times a second at most, saving is merged            ║
	║  • Framed interface: page bars, inputs, headings, footer and   ║
	║    a plate behind pages, so empty areas are never bare         ║
	║  • Transparency never touches text; text areas stay solid      ║
	║    enough to read on a see-through window                      ║
	║  • Staged loading screen: six steps with a checklist, bar,     ║
	║    percent and tips; steps play even on fast starts            ║
	║  • Profile page (tap the N logo): avatar, username, game,      ║
	║    server, session; the status card left the home list         ║
	║  • Header shows @username under the title                      ║
	║  • First-start setup guide: language choice and a short        ║
	║    tour, shown once (Settings can show it again)               ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.3.5                                                 ║
	║  • Square corners across the whole interface                   ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.3.4                                                 ║
	║  • One ESP for players and parts, with new options             ║
	║  • Use all parts and multi teleport to parts                   ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.3.3                                                 ║
	║  • Fixed "Delete all saved data" failing on settings           ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.3.2                                                 ║
	║  • Light rings are back on switches, cards, sliders, pins      ║
	║  • Switches play a different sound for on and off              ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.3.1                                                 ║
	║  • Full-screen loading screen in one language (min 4 s)        ║
	║  • On-screen clicker button is optional, off by default        ║
	║  • Neon knob on sliders, neon switch halo, button hover        ║
	║  • Removed the light rings added in v7.3.0                    ║
	║  • Click sounds on by default for new setups                   ║
	║  • Fixed a startup error (too many local variables)            ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.3.0                                                 ║
	║  • Light rings on switches, cards, sliders, pins               ║
	║  • Slider glows while dragged and bursts on release            ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.2.9                                                 ║
	║  • Pinned buttons drag and keep their place                    ║
	║  • Neon edges with a sliding light (Settings)                  ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.2.8                                                 ║
	║  • Recordings are kept per game                                ║
	║  • Delete all data clears every module, reports failures       ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.2.7                                                 ║
	║  • Removed the "tap anywhere on phones" option                 ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.2.6                                                 ║
	║  • Full code audit: logic, leak and layout fixes               ║
	║  • Wide list, chips, settings load, phone clicker              ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.2.5                                                 ║
	║  • Event log page in System: joins, toggles, teleports         ║
	║  • Newest first, copy all, tap-twice clear, filters            ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.2.4                                                 ║
	║  • Part ESP: name and box follow the part outline on screen    ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.2.3                                                 ║
	║  • Part ESP name tags are unlimited (0 = unlimited)            ║
	║  • Highlights go to the nearest 31 parts (engine limit)        ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.2.2                                                 ║
	║  • Distance measure is a tap tool again: each tap marks a spot ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.2.1                                                 ║
	║  • Part target and distance measure open as side pages         ║
	║  • Part info page; red line to the selected player             ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.2.0                                                 ║
	║  • Header: settings, minimize and close on the right           ║
	║  • Purple glow at the top, section icons, larger card titles   ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.1.9                                                 ║
	║  • Selected category: tinted fill and accent bar               ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.1.8                                                 ║
	║  • Wide window: feature cards sit in two columns               ║
	║  • Script status card at the top of the list                   ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.1.7                                                 ║
	║  • Active feature cards get a soft accent glow                 ║
	║  • Key bindings look like keycaps and follow the theme         ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.1.6                                                 ║
	║  • Appearance: pick the accent and background color yourself   ║
	║  • Faster, snappier animations (one speed setting)             ║
	║  • Rounder cards and accent section headers                    ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.1.5                                                 ║
	║  • Layout: categories on the left, feature list on the right   ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.1.4                                                 ║
	║  • Join by ID: paste a Job ID to join that server (System)     ║
	║  • Recent joins with one-tap rejoin                            ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.1.3                                                 ║
	║  • Whitelist: skipped by targeting, teleports and ESP          ║
	║  • Target lists page: favourite targets and a whitelist        ║
	║  • Recorder: chain takes, cut the start or end of a take       ║
	║  • Restore settings from the .bak file (Settings > Saving)     ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.1.2                                                 ║
	║  • Distance measure: tap two points, see total, horizontal     ║
	║    and vertical distance in studs (Visuals, Clear button too)  ║
	╠════════════════════════════════════════════════════════════════╣
	║  Fixed in v7.1.1                                               ║
	║  • Window settings load on the first read (one read, not two)  ║
	║  • Unreadable saves are copied to .bak before replacement      ║
	║  • Removed an unused helper                                    ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v7.1.0                                                 ║
	║  • Server position: ghost where the server probably has you    ║
	║    (ping-based estimate), pull-back detection, distance warning║
	║  • Guide covers Recorder, Coordinates and Server position      ║
	╠════════════════════════════════════════════════════════════════╣
	║  Since v7.0.0                                                  ║
	║  • Help guide, Recorder, Freecam wheel and two-finger swipe    ║
	║  • Checkpoints: camera spots, freecam preview, bring character ║
	║  • Notification log in Settings, animated transitions          ║
	║  • Page-based UI, sliders, favorites, search, category tabs    ║
	║  • Languages: English / Türkçe (Settings > Language)           ║
	║  • Saves from earlier versions keep working                    ║
	║  • Re-running the script cleanly closes the previous copy      ║
	║  Shortcut: Right Shift (PC) · Round "N" button (mobile/PC)     ║
	╚════════════════════════════════════════════════════════════════╝
]]
print("[NovaHub] açılış 1/3: betik başladı")
local APP_NAME = "NovaHub"
local VERSION = "v7.3.9"
local DATA_VERSION = 6
local SAVE_FILE = "NovaHub.json"
-- ─── SERVICES AND SHUTDOWN OF THE PREVIOUS COPY ───
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local lp = Players.LocalPlayer
local pGui = lp:WaitForChild("PlayerGui")
-- ─── First-start setup: language choice and a short guide, shown once before the loading screen ───
do
local FILE = "NovaHub.json"
local canFile = type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function"
local saved, first = {}, false
if canFile then
pcall(function()
if isfile(FILE) then
local d = HttpService:JSONDecode(readfile(FILE))
if type(d) == "table" then
saved = d
end
end
end)
first = saved.setupDone ~= true
end
if first then
local old = pGui:FindFirstChild("NovaSetup")
if old then
old:Destroy()
end
local lang = (saved.lang == "tr" or saved.lang == "en") and saved.lang or nil
if not lang then
local okL, loc = pcall(function()
return game:GetService("LocalizationService").RobloxLocaleId
end)
lang = (okL and type(loc) == "string" and loc:sub(1, 2) == "tr") and "tr" or "en"
end
local S = {
en = {
head = "Setup", lang = "Choose your language", langSub = "You can change it later in Settings.",
tipsT = "Quick guide",
tip1 = "Tap the round N button (Right Shift on PC) to open and close the menu.",
tip2 = "Tap the star on a card to add it to your favorites.",
tip3 = "Settings has colors, size, corners and effects.",
readyT = "You are all set", readySub = "NovaHub loads now. This guide only appears on the first start.",
langIs = "Language: ", next = "Next", back = "Back", start = "Start",
},
tr = {
head = "Kurulum", lang = "Dilini seç", langSub = "Sonradan Ayarlar'dan değiştirebilirsin.",
tipsT = "Kısa rehber",
tip1 = "Menüyü açıp kapatmak için yuvarlak N düğmesine dokun (PC'de Sağ Shift).",
tip2 = "Bir kartın yıldızına dokunarak favorilerine ekle.",
tip3 = "Ayarlar'da renk, boyut, köşe ve efektler var.",
readyT = "Her şey hazır", readySub = "NovaHub şimdi yükleniyor. Bu rehber yalnızca ilk açılışta görünür.",
langIs = "Dil: ", next = "İleri", back = "Geri", start = "Başlat",
},
}
local ACCENT, ACCENT2 = Color3.fromRGB(0, 224, 184), Color3.fromRGB(122, 92, 255)
local PANEL, FIELD = Color3.fromRGB(14, 17, 26), Color3.fromRGB(24, 29, 44)
local function mk(class, props, parent)
local o = Instance.new(class)
for k, v in pairs(props) do
o[k] = v
end
o.Parent = parent
return o
end
local function round(o)
mk("UICorner", { CornerRadius = UDim.new(0, 2) }, o)
end
local gui = mk("ScreenGui", { Name = "NovaSetup", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 10001 }, pGui)
mk("TextButton", {
Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.35,
BorderSizePixel = 0, Text = "", AutoButtonColor = false,
}, gui)
local panel = mk("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(340, 272), BackgroundColor3 = PANEL, BorderSizePixel = 0,
}, gui)
round(panel)
local cam = workspace.CurrentCamera
local viewH = cam and cam.ViewportSize.Y or 720
local targetScale = math.clamp(viewH / 380, 0.6, 1)
local uiScale = mk("UIScale", { Scale = targetScale * 0.9 }, panel)
TweenService:Create(uiScale, TweenInfo.new(0.25, Enum.EasingStyle.Back), { Scale = targetScale }):Play()
local edge = mk("UIStroke", { Color = ACCENT, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, panel)
mk("UIGradient", { Color = ColorSequence.new(ACCENT, ACCENT2), Rotation = 45 }, edge)
local logo = mk("TextLabel", {
Position = UDim2.fromOffset(16, 14), Size = UDim2.fromOffset(34, 34), BackgroundColor3 = FIELD,
BorderSizePixel = 0, Font = Enum.Font.GothamBlack, TextSize = 20, TextColor3 = ACCENT, Text = "N",
}, panel)
round(logo)
mk("UIStroke", { Color = ACCENT, Thickness = 1.5 }, logo)
mk("TextLabel", {
BackgroundTransparency = 1, Position = UDim2.fromOffset(58, 12), Size = UDim2.fromOffset(180, 20),
Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = Color3.new(1, 1, 1), Text = "NovaHub",
TextXAlignment = Enum.TextXAlignment.Left,
}, panel)
local stepLabel = mk("TextLabel", {
BackgroundTransparency = 1, Position = UDim2.fromOffset(58, 32), Size = UDim2.fromOffset(180, 14),
Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = Color3.fromRGB(150, 160, 185), Text = "",
TextXAlignment = Enum.TextXAlignment.Left,
}, panel)
local closeBtn = mk("TextButton", {
Position = UDim2.new(1, -44, 0, 14), Size = UDim2.fromOffset(30, 30), BackgroundColor3 = FIELD,
BorderSizePixel = 0, Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = Color3.fromRGB(235, 87, 105),
Text = "{i:close}", AutoButtonColor = true,
}, panel)
round(closeBtn)
mk("Frame", {
Position = UDim2.fromOffset(16, 58), Size = UDim2.new(1, -32, 0, 1), BackgroundColor3 = ACCENT,
BackgroundTransparency = 0.6, BorderSizePixel = 0,
}, panel)
local body = mk("Frame", {
Position = UDim2.fromOffset(16, 68), Size = UDim2.new(1, -32, 0, 142), BackgroundTransparency = 1,
}, panel)
local backBtn = mk("TextButton", {
Position = UDim2.new(0, 16, 1, -46), Size = UDim2.fromOffset(92, 32), BackgroundColor3 = FIELD,
BorderSizePixel = 0, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.new(1, 1, 1),
Text = "", AutoButtonColor = true,
}, panel)
round(backBtn)
local nextBtn = mk("TextButton", {
Position = UDim2.new(1, -126, 1, -46), Size = UDim2.fromOffset(110, 32), BackgroundColor3 = ACCENT,
BorderSizePixel = 0, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = Color3.fromRGB(8, 10, 16),
Text = "", AutoButtonColor = true,
}, panel)
round(nextBtn)
local dots = {}
for i = 1, 3 do
dots[i] = mk("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, (i - 2) * 14, 1, -30),
Size = UDim2.fromOffset(8, 8), BackgroundColor3 = ACCENT, BorderSizePixel = 0,
}, panel)
mk("UICorner", { CornerRadius = UDim.new(1, 0) }, dots[i])
end
local page, finished, completed = 1, false, false
local render
local function label(props, parent)
return mk("TextLabel", {
BackgroundTransparency = 1, Font = props.Font or Enum.Font.Gotham, TextSize = props.size or 12,
TextColor3 = props.color or Color3.fromRGB(190, 198, 220), Text = props.text, TextWrapped = true,
TextXAlignment = props.align or Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
Position = props.pos, Size = props.sizeUdim,
}, parent)
end
function render()
local s = S[lang]
for _, c in ipairs(body:GetChildren()) do
c:Destroy()
end
stepLabel.Text = s.head .. "  " .. page .. " / 3"
backBtn.Text = s.back
backBtn.Visible = page > 1
nextBtn.Text = page == 3 and s.start or s.next
for i, d in ipairs(dots) do
d.BackgroundTransparency = i == page and 0 or 0.75
end
if page == 1 then
label({ text = s.lang, size = 16, color = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold,
pos = UDim2.fromOffset(0, 0), sizeUdim = UDim2.new(1, 0, 0, 22) }, body)
label({ text = s.langSub, size = 11, color = Color3.fromRGB(150, 160, 185),
pos = UDim2.fromOffset(0, 24), sizeUdim = UDim2.new(1, 0, 0, 16) }, body)
for i, code in ipairs({ "tr", "en" }) do
local on = lang == code
local b = mk("TextButton", {
Position = UDim2.new((i - 1) * 0.5, (i - 1) * 4, 0, 52), Size = UDim2.new(0.5, -4, 0, 64),
BackgroundColor3 = on and ACCENT or FIELD, BorderSizePixel = 0, Font = Enum.Font.GothamBold,
TextSize = 16, TextColor3 = on and Color3.fromRGB(8, 10, 16) or Color3.new(1, 1, 1),
Text = code == "tr" and "Türkçe" or "English", AutoButtonColor = true,
}, body)
round(b)
if not on then
mk("UIStroke", { Color = ACCENT, Thickness = 1, Transparency = 0.6 }, b)
end
b.MouseButton1Click:Connect(function()
lang = code
render()
end)
end
elseif page == 2 then
label({ text = s.tipsT, size = 16, color = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold,
pos = UDim2.fromOffset(0, 0), sizeUdim = UDim2.new(1, 0, 0, 22) }, body)
for i, key in ipairs({ "tip1", "tip2", "tip3" }) do
label({ text = "•  " .. s[key], size = 12,
pos = UDim2.fromOffset(0, 28 + (i - 1) * 38), sizeUdim = UDim2.new(1, 0, 0, 36) }, body)
end
else
label({ text = s.readyT, size = 16, color = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold,
pos = UDim2.fromOffset(0, 0), sizeUdim = UDim2.new(1, 0, 0, 22) }, body)
label({ text = s.langIs .. (lang == "tr" and "Türkçe" or "English"), size = 13, color = ACCENT,
Font = Enum.Font.GothamBold, pos = UDim2.fromOffset(0, 32), sizeUdim = UDim2.new(1, 0, 0, 18) }, body)
label({ text = s.readySub, size = 12,
pos = UDim2.fromOffset(0, 58), sizeUdim = UDim2.new(1, 0, 0, 52) }, body)
end
end
local function close(complete)
if finished then
return
end
finished, completed = true, complete
end
backBtn.MouseButton1Click:Connect(function()
page = math.max(1, page - 1)
render()
end)
nextBtn.MouseButton1Click:Connect(function()
if page >= 3 then
close(true)
else
page = page + 1
render()
end
end)
closeBtn.MouseButton1Click:Connect(function()
close(false)
end)
render()
local waited = 0
while not finished and gui.Parent and waited < 180 do
task.wait(0.1)
waited = waited + 0.1
end
if finished then
saved.version = saved.version or DATA_VERSION
saved.lang = lang
saved.setupDone = true
if completed then
saved.guideSeen = true
end
pcall(function()
writefile(FILE, HttpService:JSONEncode(saved))
end)
end
gui:Destroy()
end
end
-- ─── Loading screen: staged checklist, full screen, one language ───
local Loader = { finished = false, failed = false, total = 6, last = "", lang = "en", minTime = 3.5, startedAt = os.clock(), reached = 1 }
do
pcall(function()
if type(isfile) == "function" and type(readfile) == "function" and isfile("NovaHub.json") then
local saved = HttpService:JSONDecode(readfile("NovaHub.json"))
if type(saved) == "table" and saved.lang == "tr" then
Loader.lang = "tr"
end
end
end)
local function LL(en, tr)
return Loader.lang == "tr" and tr or en
end
Loader.text = LL
local STAGES = {
{ "Reading saved data", "Kayıtlı veriler okunuyor" },
{ "Building interface", "Arayüz kuruluyor" },
{ "Preparing pages", "Sayfalar hazırlanıyor" },
{ "Settings and profiles", "Ayarlar ve profiller" },
{ "Loading features", "Özellikler yükleniyor" },
{ "Final checks", "Son kontroller" },
}
local TIPS = {
{ "Tap the star on a card to add it to your favorites.", "Bir kartın yıldızına dokunarak favorilerine ekle." },
{ "Right Shift (PC) or the round N button opens and closes the menu.", "Sağ Shift (PC) veya yuvarlak N düğmesi menüyü açıp kapatır." },
{ "Settings has colors, size, transparency and corner style.", "Ayarlar'da renk, boyut, saydamlık ve köşe stili var." },
{ "Drag the grip in the bottom right corner to resize the window.", "Pencereyi sağ alt köşedeki tutamaçtan sürükleyerek boyutlandır." },
}
local ACCENT, ACCENT2 = Color3.fromRGB(0, 224, 184), Color3.fromRGB(122, 92, 255)
local DIM, SUB = Color3.fromRGB(78, 86, 112), Color3.fromRGB(170, 178, 200)
local function make(class, props, parent)
local o = Instance.new(class)
for k, v in pairs(props) do
o[k] = v
end
o.Parent = parent
return o
end
local gui = make("ScreenGui", { Name = "NovaLoader", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 10000 }, pGui)
local bg = make("CanvasGroup", {
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.fromRGB(8, 10, 16),
BorderSizePixel = 0,
Active = true,
}, gui)
make("UIGradient", {
Rotation = 90,
Color = ColorSequence.new(Color3.fromRGB(16, 20, 34), Color3.fromRGB(6, 8, 13)),
}, bg)
local center = make("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(0.8, 0, 0, 340),
BackgroundTransparency = 1,
}, bg)
make("UISizeConstraint", { MaxSize = Vector2.new(420, 340) }, center)
local cam = workspace.CurrentCamera
local viewH = cam and cam.ViewportSize.Y or 720
make("UIScale", { Scale = math.clamp(viewH / 430, 0.6, 1) }, center)
local logo = make("TextLabel", {
AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 0),
Size = UDim2.fromOffset(72, 72),
BackgroundColor3 = Color3.fromRGB(14, 17, 26),
BorderSizePixel = 0,
Font = Enum.Font.GothamBlack,
TextSize = 38,
TextColor3 = ACCENT,
Text = "N",
}, center)
make("UICorner", { CornerRadius = UDim.new(0, 2) }, logo)
local stroke = make("UIStroke", { Color = ACCENT, Thickness = 2.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, logo)
local ring = make("UIGradient", { Color = ColorSequence.new(ACCENT, ACCENT2) }, stroke)
make("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(0, 80),
Size = UDim2.new(1, 0, 0, 30),
Font = Enum.Font.GothamBold,
TextSize = 26,
TextColor3 = Color3.new(1, 1, 1),
Text = APP_NAME,
}, center)
make("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(0, 110),
Size = UDim2.new(1, 0, 0, 16),
Font = Enum.Font.Gotham,
TextSize = 12,
TextColor3 = DIM,
Text = VERSION .. "  ·  Movement  ·  Target  ·  Visuals  ·  Tools",
}, center)
local rows = {}
for i, st in ipairs(STAGES) do
local row = make("Frame", {
Position = UDim2.fromOffset(24, 138 + (i - 1) * 19),
Size = UDim2.new(1, -24, 0, 18),
BackgroundTransparency = 1,
}, center)
local dot = make("Frame", { Position = UDim2.fromOffset(0, 5), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = DIM, BorderSizePixel = 0 }, row)
make("UICorner", { CornerRadius = UDim.new(0, 2) }, dot)
local label = make("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(18, 0),
Size = UDim2.new(1, -18, 1, 0),
Font = Enum.Font.Gotham,
TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Left,
TextColor3 = DIM,
Text = LL(st[1], st[2]),
}, row)
rows[i] = { row = row, dot = dot, label = label }
end
local function paint(i, state)
local r = rows[i]
if not r then
return
end
r.dot.BackgroundTransparency = 0
if state == "active" then
r.dot.BackgroundColor3 = ACCENT
r.label.TextColor3 = Color3.new(1, 1, 1)
r.label.Font = Enum.Font.GothamBold
elseif state == "done" then
r.dot.BackgroundColor3 = ACCENT
r.label.TextColor3 = SUB
r.label.Font = Enum.Font.Gotham
else
r.dot.BackgroundColor3 = DIM
r.label.TextColor3 = DIM
r.label.Font = Enum.Font.Gotham
end
end
local barBg = make("Frame", {
Position = UDim2.fromOffset(0, 264),
Size = UDim2.new(1, 0, 0, 6),
BackgroundColor3 = Color3.fromRGB(32, 37, 52),
BorderSizePixel = 0,
}, center)
make("UICorner", { CornerRadius = UDim.new(0, 2) }, barBg)
local barFill = make("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = ACCENT, BorderSizePixel = 0 }, barBg)
make("UICorner", { CornerRadius = UDim.new(0, 2) }, barFill)
make("UIGradient", { Color = ColorSequence.new(ACCENT, ACCENT2) }, barFill)
local detail = make("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(0, 276),
Size = UDim2.new(1, -50, 0, 14),
Font = Enum.Font.Gotham,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
TextColor3 = SUB,
Text = LL(STAGES[1][1], STAGES[1][2]) .. "...",
}, center)
local percent = make("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.new(1, -46, 0, 276),
Size = UDim2.fromOffset(46, 14),
Font = Enum.Font.GothamBold,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Right,
TextColor3 = ACCENT,
Text = "0%",
}, center)
local tip = make("TextLabel", {
BackgroundTransparency = 1,
Position = UDim2.fromOffset(0, 300),
Size = UDim2.new(1, 0, 0, 32),
Font = Enum.Font.Gotham,
TextSize = 11,
TextWrapped = true,
TextColor3 = DIM,
Text = LL(TIPS[1][1], TIPS[1][2]),
}, center)
local close = make("TextButton", {
Visible = false,
AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 252),
Size = UDim2.fromOffset(140, 30),
BackgroundColor3 = Color3.fromRGB(40, 45, 56),
Font = Enum.Font.GothamBold,
TextSize = 13,
TextColor3 = Color3.new(1, 1, 1),
Text = LL("Close", "Kapat"),
}, center)
make("UICorner", { CornerRadius = UDim.new(0, 2) }, close)
close.MouseButton1Click:Connect(function()
gui:Destroy()
end)
Loader.gui = gui
function Loader.step(n, text)
Loader.last = tostring(text or STAGES[n] and STAGES[n][1] or "")
Loader.reached = math.max(Loader.reached, math.clamp(n, 1, Loader.total))
end
local DWELL = 0.5
local shown, lastAdvance, fill, closing = 1, os.clock(), 0, false
paint(1, "active")
local function finish()
closing = true
for i = 1, Loader.total do
paint(i, "done")
end
detail.Text = LL("Ready", "Hazır")
percent.Text = "100%"
barFill.Size = UDim2.fromScale(1, 1)
task.delay(0.6, function()
if not gui.Parent then
return
end
TweenService:Create(bg, TweenInfo.new(0.5, Enum.EasingStyle.Quad), { GroupTransparency = 1 }):Play()
task.delay(0.55, function()
gui:Destroy()
end)
end)
end
task.spawn(function()
local tipIndex, tipAt = 1, os.clock()
while gui.Parent and not Loader.failed and not closing do
local now = os.clock()
local want = Loader.finished and Loader.total or math.min(Loader.reached, Loader.total)
if shown < want and now - lastAdvance >= DWELL then
paint(shown, "done")
shown = shown + 1
paint(shown, "active")
lastAdvance = now
detail.Text = LL(STAGES[shown][1], STAGES[shown][2]) .. "..."
end
if Loader.finished and shown >= Loader.total and now - lastAdvance >= DWELL and now - Loader.startedAt >= Loader.minTime then
finish()
break
end
local stageFrac = math.clamp((now - lastAdvance) / DWELL, 0, 0.85)
local goal = math.min(((shown - 1) + stageFrac) / Loader.total, 0.99)
fill = fill + (goal - fill) * 0.25
barFill.Size = UDim2.fromScale(fill, 1)
percent.Text = math.floor(fill * 100) .. "%"
local dot = rows[shown] and rows[shown].dot
if dot then
dot.BackgroundTransparency = 0.45 * (0.5 + 0.5 * math.sin(now * 8))
end
ring.Rotation = (now * 180) % 360
if now - tipAt > 3 then
tipAt = now
tipIndex = tipIndex % #TIPS + 1
tip.Text = LL(TIPS[tipIndex][1], TIPS[tipIndex][2])
end
task.wait(0.03)
end
end)
function Loader.done()
Loader.finished = true
end
function Loader.fail(msg, soft)
if soft then
detail.Text = tostring(msg)
return
end
Loader.failed = true
Loader.finished = true
for _, r in ipairs(rows) do
r.row.Visible = false
end
tip.Visible = false
percent.Visible = false
local text = string.sub(tostring(msg), 1, 180)
detail.Position = UDim2.fromOffset(0, 140)
detail.Size = UDim2.new(1, 0, 0, 90)
detail.TextWrapped = true
detail.TextYAlignment = Enum.TextYAlignment.Top
detail.TextXAlignment = Enum.TextXAlignment.Center
detail.TextSize = 13
detail.TextColor3 = Color3.fromRGB(255, 110, 120)
detail.Text = LL("Failed to load", "Yüklenemedi") .. "\n" .. text .. "\n" .. LL("Last step: ", "Son adım: ") .. tostring(Loader.last)
barFill.BackgroundColor3 = Color3.fromRGB(255, 110, 120)
barFill.Size = UDim2.fromScale(1, 1)
barBg.Position = UDim2.fromOffset(0, 236)
close.Position = UDim2.new(0.5, 0, 0, 252)
close.Visible = true
end
task.delay(25, function()
if not Loader.finished and not Loader.failed then
Loader.fail(LL("Start-up took too long", "Yükleme çok uzun sürdü"), true)
end
end)
end
local novaOk, novaErr = xpcall(function()
Loader.step(1, Loader.text("Reading saved data...", "Kayıtlı veriler okunuyor..."))
local function shutdownPrevious()
local previous = _G.NovaHubCleanup
if type(previous) == "function" then
pcall(previous)
end
_G.NovaHubCleanup = nil
for _, oldName in ipairs({ "NovaHub", "NovaHubV5" }) do
local old = pGui:FindFirstChild(oldName)
if old then
old:Destroy()
end
end
end
shutdownPrevious()
-- ─── CORE: connection tracking, safe calls, loops ───
local App = {}
App.isMobile = false
App.history = {}
local Janitor = { conns = {}, fns = {} }
local function track(conn)
Janitor.conns[#Janitor.conns + 1] = conn
return conn
end
local function onCleanup(fn)
Janitor.fns[#Janitor.fns + 1] = fn
end
local function newBag()
local bag = { list = {} }
function bag.add(conn)
bag.list[#bag.list + 1] = conn
return conn
end
function bag.clear()
for _, c in ipairs(bag.list) do
pcall(function()
c:Disconnect()
end)
end
table.clear(bag.list)
end
onCleanup(bag.clear)
return bag
end
local function logWarn(message)
warn("[" .. APP_NAME .. "] " .. tostring(message))
end
local function guard(label, fn, ...)
if type(fn) ~= "function" then
return false, "not a function"
end
local ok, res = pcall(fn, ...)
if not ok then
logWarn(tostring(label) .. ": " .. tostring(res))
if App.notify then
App.notify(tostring(label) .. ": " .. tostring(res), "err")
end
return false, res
end
return true, res
end
local function newLoop(label)
local loop = { token = 0, running = false }
function loop.stop()
loop.token = loop.token + 1
loop.running = false
end
function loop.start(delay, fn)
loop.token = loop.token + 1
local mine = loop.token
loop.running = true
task.spawn(function()
local fails = 0
while loop.token == mine do
local ok, err = pcall(fn)
if ok then
fails = 0
else
fails = fails + 1
if fails >= 5 then
logWarn(label .. " stopped: " .. tostring(err))
if App.notify then
App.notify(label .. " failed repeatedly, stopped", "err")
end
loop.token = loop.token + 1
loop.running = false
if loop.onFail then
task.spawn(loop.onFail)
end
return
end
end
local base = type(delay) == "function" and delay() or delay
local gap = tonumber(base) or 0.1
if fails > 0 then
gap = math.min(gap * 2 ^ fails, 5)
end
task.wait(gap)
end
if loop.token == mine then
loop.running = false
end
end)
end
onCleanup(loop.stop)
return loop
end
-- ─── HELPER FUNCTIONS ───
local function trim(s)
return (string.gsub(string.gsub(tostring(s or ""), "^%s+", ""), "%s+$", ""))
end
-- ─── Turkish letters ───
local TR_UPPER = {
["i"] = "İ",
["ı"] = "I",
["ğ"] = "Ğ",
["ş"] = "Ş",
["ö"] = "Ö",
["ü"] = "Ü",
["ç"] = "Ç",
}
local TR_FOLD = {
["İ"] = "i", ["ı"] = "i",
["Ğ"] = "g", ["ğ"] = "g",
["Ş"] = "s", ["ş"] = "s",
["Ö"] = "o", ["ö"] = "o",
["Ü"] = "u", ["ü"] = "u",
["Ç"] = "c", ["ç"] = "c",
}
local function upperText(s, turkish)
s = tostring(s or "")
if turkish then
s = string.gsub(s, utf8.charpattern, TR_UPPER)
end
return (string.upper(s))
end
local function fold(s)
s = string.lower(tostring(s or ""))
return (string.gsub(s, utf8.charpattern, TR_FOLD))
end
local function contains(hay, needle)
return string.find(hay, needle, 1, true) ~= nil
end
local function clamp(v, lo, hi)
if lo ~= nil and v < lo then
v = lo
end
if hi ~= nil and v > hi then
v = hi
end
return v
end
local function round(n, places)
local m = 10 ^ (places or 0)
return math.floor(n * m + 0.5) / m
end
local function isFiniteNumber(n)
return type(n) == "number" and n == n and n ~= math.huge and n ~= -math.huge
end
local function fmtNum(n)
if not isFiniteNumber(n) then
return "0"
end
if n == math.floor(n) then
return tostring(math.floor(n))
end
local s = string.format("%.2f", n)
s = string.gsub(s, "0+$", "")
s = string.gsub(s, "%.$", "")
return s
end
local function parseNumber(text, lo, hi)
local s = string.gsub(trim(text), ",", ".")
local n = tonumber(s)
if not isFiniteNumber(n) then
return nil
end
return clamp(n, lo, hi)
end
-- ─── LANGUAGES (defined before storage, so saved values can be validated) ───
local LANGUAGES = {
{ code = "en", name = "English" },
{ code = "tr", name = "Türkçe" },
}
local LANG_ORDER = {}
local LANG_NAMES = {}
for i, entry in ipairs(LANGUAGES) do
LANG_ORDER[i] = entry.code
LANG_NAMES[entry.code] = entry.name
end
local EXTRA = {}
local function isLangCode(code)
return type(code) == "string" and LANG_NAMES[code] ~= nil
end
-- ─── EXECUTOR CAPABILITIES AND NETWORK ───
local Caps = {
files = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function",
prompt = type(fireproximityprompt) == "function",
fpsCap = type(setfpscap) == "function",
clipboard = type(setclipboard) == "function" or type(toclipboard) == "function",
executor = "unknown",
}
local httpRequest = nil
if type(request) == "function" then
httpRequest = request
elseif type(http_request) == "function" then
httpRequest = http_request
elseif type(syn) == "table" and type(syn.request) == "function" then
httpRequest = syn.request
elseif type(http) == "table" and type(http.request) == "function" then
httpRequest = http.request
end
Caps.request = httpRequest ~= nil
do
local function hasService(name)
local ok, service = pcall(function()
return game:GetService(name)
end)
return ok and service ~= nil
end
Caps.virtualInput = hasService("VirtualInputManager")
Caps.virtualUser = hasService("VirtualUser")
Caps.clickDetector = type(fireclickdetector) == "function"
Caps.signals = type(firesignal) == "function"
Caps.gethui = type(gethui) == "function"
local okTouch, touch = pcall(function()
return UserInputService.TouchEnabled
end)
local okKeys, keys = pcall(function()
return UserInputService.KeyboardEnabled
end)
Caps.platform = (okTouch and okKeys and touch and not keys) and "Mobil" or "PC"
end
App.isMobile = Caps.platform == "Mobil"
if type(identifyexecutor) == "function" then
local okName, execName = pcall(identifyexecutor)
if okName and execName then
Caps.executor = tostring(execName)
end
end
local function httpGet(url)
if httpRequest then
local ok, res = pcall(httpRequest, { Url = url, Method = "GET" })
if ok and type(res) == "table" and type(res.Body) == "string" and #res.Body > 0 then
if res.StatusCode == nil or (res.StatusCode >= 200 and res.StatusCode < 300) then
return res.Body
end
end
end
local ok2, body = pcall(function()
return game:HttpGet(url, true)
end)
if ok2 and type(body) == "string" and #body > 0 then
return body
end
return nil
end
local function copyText(text)
if type(setclipboard) == "function" then
return pcall(setclipboard, text)
elseif type(toclipboard) == "function" then
return pcall(toclipboard, text)
end
return false
end
-- ─── PERSISTENT STORAGE (versioned, migrating, debounced) ───
local Store = {
file = SAVE_FILE,
pending = false,
data = {
version = DATA_VERSION,
fav = {},
state = {},
values = {},
theme = "teal",
alpha = 0.05,
scale = 1,
keyWindow = "RightShift",
winW = 332,
winH = 472,
launcher = {},
autoload = false,
whitelist = {},
favTargets = {},
autosave = true,
hotkeys = false,
lang = "en",
guideSeen = false,
setupDone = false,
soundOn = true,
soundVolume = 0.5,
soundLevel = "all",
soundClicks = true,
clicker = { interval = 0.1, button = "left", count = 0, jitter = 0, mode = "cursor", fab = false, points = {} },
servers = { sort = "players_asc", pages = 3, hideFull = true, autoRefresh = "off", favs = {}, recent = {} },
pins = {},
pinPos = {},
neon = true,
cornerStyle = "soft",
cornerChosen = false, -- true once the player picks a corner style themselves
animations = true,
targetAlertDist = 0,
tp = { smooth = false, method = "walk", speed = 60 },
custom = { rainbow = true, rainbowSpeed = 100, neonLevel = 100, accent = { 170, 122, 255 }, bg = { 14, 10, 24 }, anchorMode = "auto", freecamStill = true, alertDeath = true, clickerMoveFirst = true, tpKind = {}, tpKeepFacing = false, tpLift = 0, tpStopMomentum = true, tpNotify = false, alertLeave = true, alertRespawn = false, confirmUnload = true },
},
}
local function cloneDeep(t)
local out = {}
for k, v in pairs(t) do
out[k] = type(v) == "table" and cloneDeep(v) or v
end
return out
end
local function fillMissing(dst, src)
for k, v in pairs(src) do
if dst[k] == nil then
dst[k] = type(v) == "table" and cloneDeep(v) or v
elseif type(v) == "table" and type(dst[k]) == "table" then
fillMissing(dst[k], v)
end
end
end
function App.isWhitelisted(plr)
if not plr or type(Store.data.whitelist) ~= "table" then
return false
end
local name = string.lower(plr.Name)
for _, n in ipairs(Store.data.whitelist) do
if string.lower(tostring(n)) == name then
return true
end
end
return false
end
local DEFAULT_DATA = cloneDeep(Store.data)
local function readJson(name)
if not Caps.files then
return nil
end
local ok, raw = pcall(function()
if isfile(name) then
return readfile(name)
end
return nil
end)
if not ok or type(raw) ~= "string" or raw == "" then
return nil
end
local ok2, decoded = pcall(function()
return HttpService:JSONDecode(raw)
end)
if ok2 and type(decoded) == "table" then
return decoded
end
return nil
end
local function mergeSaved(decoded)
for key, default in pairs(Store.data) do
if key ~= "version" and type(decoded[key]) == type(default) then
Store.data[key] = decoded[key]
end
end
end
local migrations = {
[5] = function(decoded)
return decoded
end,
}
local function backupUnreadableSave()
if not Caps.files then
return
end
local okExists, exists = pcall(isfile, Store.file)
if not okExists or not exists then
return
end
local backup = Store.file .. ".bak"
local okBak, hasBak = pcall(isfile, backup)
if okBak and hasBak then
return
end
local okRead, raw = pcall(readfile, Store.file)
if okRead and type(raw) == "string" and raw ~= "" then
pcall(writefile, backup, raw)
end
end
function Store.read()
local decoded = readJson(Store.file)
if not decoded then
backupUnreadableSave()
decoded = readJson(Store.file .. ".bak")
if decoded then
logWarn("Settings were read from the backup file")
end
end
if not decoded then
return false
end
local fromVersion = tonumber(decoded.version) or 5
for v = fromVersion, DATA_VERSION - 1 do
if migrations[v] then
local ok, migrated = pcall(migrations[v], decoded)
if ok and type(migrated) == "table" then
decoded = migrated
end
end
end
mergeSaved(decoded)
fillMissing(Store.data, DEFAULT_DATA)
-- Soft corners are the default. A saved "square" that came from the old default (never chosen) is switched too.
if Store.data.cornerChosen ~= true then
	Store.data.cornerStyle = "soft"
end
Store.data.alpha = clamp(Store.data.alpha, 0, 0.6)
Store.data.scale = clamp(Store.data.scale, 0.7, 1.4)
if not isLangCode(Store.data.lang) then
Store.data.lang = "en"
end
if type(Store.data.fav) ~= "table" then
Store.data.fav = {}
end
return true
end
function Store.write()
if not Caps.files then
return false
end
if Store.beforeWrite then
pcall(Store.beforeWrite)
end
Store.data.version = DATA_VERSION
local okEncode, encoded = pcall(function()
return HttpService:JSONEncode(Store.data)
end)
if not okEncode or type(encoded) ~= "string" then
logWarn("Save failed: could not encode data")
return false
end
local ok = pcall(function()
writefile(Store.file, encoded)
end)
if not ok then
logWarn("Save failed: could not write " .. Store.file)
end
return ok
end
function Store.queue()
if not Caps.files then
return
end
local now = os.clock()
Store.lastChange = now
Store.firstChange = Store.firstChange or now
if Store.pending then
return
end
Store.pending = true
local function check()
local t = os.clock()
local quiet = t - Store.lastChange
if quiet < 0.8 and t - Store.firstChange < 4 then
task.delay(0.8 - quiet, check)
return
end
Store.pending = false
Store.firstChange = nil
Store.write()
end
task.delay(1, check)
end
Store.read()
-- ─── TRANSLATION ───
local function T(en, tr)
local lang = Store.data.lang
local out
if lang == "tr" then
out = tr or en
else
local extra = EXTRA[lang]
out = (extra and extra[en]) or en
end
return out
end
-- ─── EVENT LOG: joins, feature toggles, named teleports and server changes (newest kept, bounded) ───
App.events = {
items = {},
max = 300,
opt = { features = true, teleports = true, servers = true, players = true },
flags = { feat = "features", tp = "teleports", server = "servers", player = "players" },
tpNames = {
target = { "target", "hedef" },
tool = { "tool", "araç" },
checkpoint = { "checkpoint", "checkpoint" },
death = { "death point", "ölüm noktası" },
coord = { "coordinate", "koordinat" },
spawn = { "spawn", "doğma noktası" },
part = { "part", "parça" },
},
}
App.wipeHooks = {}
function App.onWipe(name, fn)
App.wipeHooks[#App.wipeHooks + 1] = { name = name, fn = fn }
end
App.onWipe("events", function()
App.events.items = {}
end)
function App.logEvent(kind, text)
local ev = App.events
local flag = ev.flags[kind]
if flag and not ev.opt[flag] then
return
end
local items = ev.items
items[#items + 1] = { at = os.date("%H:%M:%S"), text = tostring(text) }
while #items > ev.max do
table.remove(items, 1)
end
end
-- ─── THEME ───
local COLOR_DEFAULTS = { accent = { 170, 122, 255 }, bg = { 14, 10, 24 } }
local function readRgb(list, fallback)
local out = {}
for i = 1, 3 do
out[i] = clamp(math.floor(tonumber(list and list[i]) or fallback[i]), 0, 255)
end
return out
end
local function blendColor(a, b, t)
t = clamp(t, 0, 1)
return Color3.new(
a.R + (b.R - a.R) * t,
a.G + (b.G - a.G) * t,
a.B + (b.B - a.B) * t
)
end
-- ─── SESSION STATE (shared between the UI and features) ───
local Session = {
startedAt = os.clock(),
features = 0,
activeToggles = 0,
lastSaveOk = true,
}
local function formatUptime(seconds)
seconds = math.max(0, math.floor(seconds or 0))
local h = math.floor(seconds / 3600)
local m = math.floor((seconds % 3600) / 60)
local s = seconds % 60
if h > 0 then
return string.format("%d:%02d:%02d", h, m, s)
end
return string.format("%02d:%02d", m, s)
end
function Session.uptime()
return formatUptime(os.clock() - Session.startedAt)
end
function Session.refresh(features, toggles)
Session.features = features or Session.features
Session.activeToggles = toggles or Session.activeToggles
end
function Store.reset()
for key, default in pairs(DEFAULT_DATA) do
Store.data[key] = type(default) == "table" and cloneDeep(default) or default
end
Store.data.version = DATA_VERSION
Store.data.theme = "teal"
Store.data.alpha = 0.05
Store.data.scale = 1
Store.data.autoload = false
Store.data.autosave = true
Store.data.hotkeys = false
Store.data.lang = "en"
if Caps.files then
Store.write()
end
return true
end
function App.diagnostics()
return table.concat({
APP_NAME .. " " .. VERSION,
"Executor: " .. tostring(Caps.executor),
"Files: " .. tostring(Caps.files),
"HTTP: " .. tostring(Caps.request),
"Clipboard: " .. tostring(Caps.clipboard),
"Uptime: " .. Session.uptime(),
"Features: " .. tostring(Session.features),
}, "\n")
end
function App.copyDiagnostics()
local ok = copyText(App.diagnostics())
if App.notify then
App.notify(
ok and T("Diagnostics copied", "Tanılama bilgisi kopyalandı")
or T("Clipboard is not supported here", "Bu ortamda pano desteklenmiyor"),
ok and "ok" or "warn"
)
end
return ok
end
if not isLangCode(Store.data.lang) then
Store.data.lang = "en"
Store.queue()
end
-- ─── THEME PALETTE (every bound object follows these colors) ───
local Theme = {
Bg = Color3.fromRGB(9, 11, 18),
Header = Color3.fromRGB(17, 20, 32),
Card = Color3.fromRGB(24, 28, 46),
Field = Color3.fromRGB(15, 18, 29),
Stroke = Color3.fromRGB(52, 60, 96),
Text = Color3.fromRGB(238, 242, 255),
Sub = Color3.fromRGB(139, 149, 184),
Dim = Color3.fromRGB(100, 109, 142),
Danger = Color3.fromRGB(235, 87, 105),
Ok = Color3.fromRGB(74, 222, 128),
Warn = Color3.fromRGB(250, 190, 70),
Star = Color3.fromRGB(255, 205, 70),
Accent = Color3.fromRGB(170, 122, 255),
Accent2 = Color3.fromRGB(230, 190, 255),
}
local themeBinds = {}
local themeListeners = {}
function Theme.bind(obj, prop, key)
if Theme[key] == nil then
logWarn("unknown theme key: " .. tostring(key))
return obj
end
themeBinds[#themeBinds + 1] = { obj = obj, prop = prop, key = key }
obj[prop] = Theme[key]
return obj
end
-- obj (optional): while the rainbow is running, the listener is skipped when obj is not on screen
local themeListenObj = setmetatable({}, { __mode = "k" })
function Theme.listen(fn, obj)
themeListeners[#themeListeners + 1] = fn
themeListenObj[fn] = obj
return fn
end
-- ─── UI TOOLBOX (factories, layout, effects, drag manager) ───
App.sound = {}
-- Every sound is built from one clean ping, pitched up or down and played as one to two short notes.
-- Each note is { pitch, loudness, delay in seconds }: click = a tiny soft tick, ok = rising chime,
-- warn = two even mid notes, err = a falling pair. The old snap, bass and groan files are gone.
App.sound.ping = "rbxasset://sounds/electronicpingshort.wav"
App.sound.ids = { ok = App.sound.ping, warn = App.sound.ping, err = App.sound.ping, click = App.sound.ping }
App.sound.notes = {
click = { { 2.6, 0.3, 0 } },
ok = { { 1.0, 0.7, 0 }, { 1.5, 0.75, 0.09 } },
warn = { { 0.9, 0.7, 0 }, { 0.9, 0.6, 0.15 } },
err = { { 0.85, 0.8, 0 }, { 0.6, 0.85, 0.11 } },
}
function App.sound.play(kind, force)
local id = App.sound.ids[kind]
if not id then
return
end
if kind == "click" then
local now = os.clock()
if now - (App.sound.lastClick or 0) < 0.07 then
return
end
App.sound.lastClick = now
end
if not force then
if not Store.data.soundOn then
return
end
if kind == "click" and not Store.data.soundClicks then
return
end
if Store.data.soundLevel == "errors" and kind ~= "err" and kind ~= "click" then
return
end
end
pcall(function()
local folder = App.sound.folder
if not folder or not folder.Parent then
folder = Instance.new("Folder")
folder.Name = "NovaHubSounds"
folder.Parent = game:GetService("SoundService")
App.sound.folder = folder
end
App.sound.pool = App.sound.pool or {}
local master = clamp(tonumber(Store.data.soundVolume) or 0.5, 0, 1)
for i, note in ipairs(App.sound.notes[kind] or { { 1, 0.7, 0 } }) do
local key = kind .. i
local function playNote()
local s = App.sound.pool[key]
if not s or not s.Parent then
s = Instance.new("Sound")
s.SoundId = id
s.Parent = folder
App.sound.pool[key] = s
end
s.PlaybackSpeed = note[1]
s.Volume = clamp(master * note[2], 0, 1)
s.TimePosition = 0
s:Play()
end
if note[3] > 0 then
task.delay(note[3], function()
pcall(playNote)
end)
else
playNote()
end
end
end)
end
onCleanup(function()
if App.sound.folder then
pcall(function()
App.sound.folder:Destroy()
end)
end
end)
local function alive(obj)
return obj ~= nil and obj:IsDescendantOf(game)
end
-- GuiObjects have no "AbsoluteVisible" property, so visibility is worked out by walking up the parents:
-- every GuiObject must be Visible and the ScreenGui must be Enabled (a UIStroke counts as its parent).
function App.isShown(obj)
	local node = obj
	while node do
		if node:IsA("GuiObject") then
			if not node.Visible then
				return false
			end
		elseif node:IsA("LayerCollector") then
			return node.Enabled
		end
		node = node.Parent
	end
	return true
end
local function New(class, props, parent)
local inst = Instance.new(class)
if props then
for k, v in pairs(props) do
local ok, err = pcall(function()
inst[k] = v
end)
if not ok then
logWarn(class .. "." .. tostring(k) .. ": " .. tostring(err))
end
end
end
if parent then
inst.Parent = parent
end
-- Text that starts with an icon marker ("{i:name}Label") gets its drawn icon
if App.glyph and (class == "TextButton" or class == "TextLabel" or class == "TextBox") then
App.glyph.hook(inst)
end
return inst
end
local function merge(base, extra)
local t = {}
for k, v in pairs(base) do
t[k] = v
end
if extra then
for k, v in pairs(extra) do
t[k] = v
end
end
return t
end
local MOTION_SPEED = Store.data.animations == false and 0.001 or 0.55
local function tween(obj, time, props, style, dir)
local ok, tw = pcall(function()
local info = TweenInfo.new((time or 0.15) * MOTION_SPEED, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out)
local t = TweenService:Create(obj, info, props)
t:Play()
return t
end)
if ok then
return tw
end
return nil
end
local CORNER_RADIUS = 2
Theme.corners = { refs = {}, soft = Store.data.cornerStyle == "soft" }
local function Corner(obj, radius)
local want = tonumber(radius) or 8
local c = New("UICorner", { CornerRadius = UDim.new(0, Theme.corners.soft and want or CORNER_RADIUS) }, obj)
local refs = Theme.corners.refs
refs[#refs + 1] = { c = c, r = want }
if #refs % 300 == 0 then
for i = #refs, 1, -1 do
if not alive(refs[i].c) then
table.remove(refs, i)
end
end
end
return c
end
function Theme.corners.set(soft)
Theme.corners.soft = soft == true
for i = #Theme.corners.refs, 1, -1 do
local ref = Theme.corners.refs[i]
if alive(ref.c) then
ref.c.CornerRadius = UDim.new(0, Theme.corners.soft and ref.r or CORNER_RADIUS)
else
table.remove(Theme.corners.refs, i)
end
end
end
local function Stroke(obj, color, thickness, transparency)
return New("UIStroke", {
Color = color or Theme.Stroke,
Thickness = thickness or 1,
Transparency = transparency or 0,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, obj)
end
local function Pad(obj, left, top, right, bottom)
if top == nil then
top, right, bottom = left, left, left
end
return New("UIPadding", {
PaddingLeft = UDim.new(0, left or 0),
PaddingTop = UDim.new(0, top or 0),
PaddingRight = UDim.new(0, right or 0),
PaddingBottom = UDim.new(0, bottom or 0),
}, obj)
end
local function List(obj, padding, horizontal, hAlign, vAlign)
return New("UIListLayout", {
FillDirection = horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical,
HorizontalAlignment = hAlign or Enum.HorizontalAlignment.Left,
VerticalAlignment = vAlign or Enum.VerticalAlignment.Top,
SortOrder = Enum.SortOrder.LayoutOrder,
Padding = UDim.new(0, padding or 0),
}, obj)
end
local function bindIf(obj, props, prop, key)
if props == nil or props[prop] == nil then
Theme.bind(obj, prop, key)
end
return obj
end
-- ─── DRAWN ICONS ───
-- Every icon is built from plain Frames on a 100 x 100 grid: round-ended lines, rings, discs and filled
-- polygons. They take the interface colour, stay sharp at any size and need neither images nor emoji.
-- Text can carry an icon too: "{i:refresh}Refresh" draws the icon before the words, and
-- "{i:check|Ok}Done" picks the colour key (Accent when it is left out).
do
	local G = {}
	App.glyph = G

	-- Every coloured part, so a theme change can repaint it
	G.refs = {}
	-- Text objects that carry an icon (weak keys: they vanish with the object)
	G.marks = setmetatable({}, { __mode = "k" })
	-- Icons that have a colour of their own
	G.keys = { star_on = "Star" }

	-- Drawings: { kind, ...numbers, options }. Kinds: l line, p polyline, o/f outlined/filled rounded
	-- rectangle (x, y, w, h, radius), O/F outlined/filled circle (cx, cy, r), T filled polygon.
	-- Options: t thickness, a opacity, k colour key, rot rotation in degrees, closed for polylines.
	G.lib = {
		afk = {
			{ "F", 48, 50, 34 },
			{ "F", 64, 40, 28, k = "Field" },
		},
		alerts = {
			{ "p", { 20, 74, 28, 58, 28, 40, 36, 24, 50, 18, 64, 24, 72, 40, 72, 58, 80, 74 }, t = 7, closed = true },
			{ "F", 50, 86, 6 },
		},
		bhop = {
			{ "p", { 28, 46, 50, 24, 72, 46 } },
			{ "p", { 28, 74, 50, 52, 72, 74 } },
		},
		book = {
			{ "o", 14, 16, 72, 68, 6 },
			{ "l", 50, 16, 50, 84, t = 6 },
			{ "l", 24, 34, 42, 34, t = 5 },
			{ "l", 58, 34, 76, 34, t = 5 },
		},
		box = {
			{ "o", 14, 34, 54, 54, 6 },
			{ "p", { 14, 34, 34, 14, 88, 14, 88, 66, 68, 88 }, t = 6 },
			{ "l", 68, 34, 88, 14, t = 6 },
		},
		btools = {
			{ "f", 14, 16, 50, 22, 5, rot = 34 },
			{ "l", 54, 44, 82, 86, t = 13 },
		},
		chams = {
			{ "O", 37, 50, 27 },
			{ "O", 63, 50, 27, a = 0.75 },
		},
		check = {
			{ "p", { 20, 54, 42, 74, 82, 28 }, t = 12 },
		},
		clicker = {
			{ "o", 28, 10, 44, 80, 22 },
			{ "l", 50, 10, 50, 42, t = 6 },
			{ "l", 28, 42, 72, 42, t = 6 },
		},
		clock = {
			{ "O", 50, 50, 38 },
			{ "l", 50, 50, 50, 26, t = 7 },
			{ "l", 50, 50, 68, 60, t = 7 },
		},
		close = {
			{ "l", 24, 24, 76, 76, t = 11 },
			{ "l", 76, 24, 24, 76, t = 11 },
		},
		copy = {
			{ "o", 34, 34, 50, 50, 9 },
			{ "o", 16, 16, 50, 50, 9, a = 0.65 },
		},
		cp = {
			{ "l", 24, 10, 24, 90 },
			{ "T", { 26, 16, 82, 34, 26, 54 } },
		},
		cplast = {
			{ "l", 22, 22, 22, 78, t = 9 },
			{ "T", { 84, 22, 84, 78, 34, 50 } },
		},
		cpmark = {
			{ "l", 24, 10, 24, 90 },
			{ "p", { 26, 16, 80, 34, 26, 54 }, t = 6, closed = true },
		},
		cpresp = {
			{ "l", 18, 36, 72, 36 },
			{ "p", { 58, 22, 74, 36, 58, 50 } },
			{ "l", 82, 64, 28, 64 },
			{ "p", { 42, 50, 26, 64, 42, 78 } },
		},
		cpsave = {
			{ "O", 44, 40, 22 },
			{ "F", 44, 40, 7 },
			{ "p", { 32, 56, 44, 84, 56, 56 } },
			{ "l", 76, 12, 76, 34, t = 7 },
			{ "l", 65, 23, 87, 23, t = 7 },
		},
		cut = {
			{ "O", 28, 26, 14 },
			{ "O", 28, 74, 14 },
			{ "l", 38, 34, 86, 70, t = 7 },
			{ "l", 38, 66, 86, 30, t = 7 },
		},
		deathpt = {
			{ "O", 50, 40, 29 },
			{ "o", 34, 62, 32, 24, 7 },
			{ "F", 39, 40, 7 },
			{ "F", 61, 40, 7 },
			{ "l", 46, 68, 46, 82, t = 5 },
			{ "l", 54, 68, 54, 82, t = 5 },
		},
		dice = {
			{ "o", 16, 16, 68, 68, 14 },
			{ "F", 34, 34, 6 },
			{ "F", 50, 50, 6 },
			{ "F", 66, 66, 6 },
		},
		dmg = {
			{ "p", { 50, 10, 92, 84, 8, 84 }, t = 7, closed = true },
			{ "l", 50, 38, 50, 60, t = 8 },
			{ "F", 50, 73, 4 },
		},
down = {
{ "p", { 22, 36, 50, 66, 78, 36 }, t = 10 },
},
up = {
{ "p", { 22, 66, 50, 36, 78, 66 }, t = 10 },
},
dot = {
			{ "F", 50, 50, 22 },
		},
		equip = {
			{ "o", 22, 30, 56, 58, 16 },
			{ "o", 36, 12, 28, 24, 10 },
			{ "o", 36, 56, 28, 22, 5 },
		},
		esp = {
			{ "p", { 14, 36, 14, 14, 36, 14 } },
			{ "p", { 64, 14, 86, 14, 86, 36 } },
			{ "p", { 86, 64, 86, 86, 64, 86 } },
			{ "p", { 36, 86, 14, 86, 14, 64 } },
			{ "F", 50, 50, 9 },
		},
		espcfg = {
			{ "l", 12, 26, 88, 26, t = 6 },
			{ "F", 34, 26, 10 },
			{ "l", 12, 50, 88, 50, t = 6 },
			{ "F", 68, 50, 10 },
			{ "l", 12, 74, 88, 74, t = 6 },
			{ "F", 46, 74, 10 },
		},
		eye = {
			{ "p", { 8, 50, 26, 30, 50, 22, 74, 30, 92, 50, 74, 70, 50, 78, 26, 70 }, t = 7, closed = true },
			{ "F", 50, 50, 13 },
		},
		fling = {
			{ "l", 14, 22, 86, 22, t = 8 },
			{ "l", 24, 40, 76, 40, t = 8 },
			{ "l", 34, 58, 66, 58, t = 8 },
			{ "l", 44, 76, 56, 76, t = 8 },
		},
		fly = {
			{ "p", { 10, 46, 90, 16, 62, 86, 46, 58 }, t = 6, closed = true },
			{ "l", 46, 58, 90, 16, t = 6 },
		},
		fov = {
			{ "p", { 50, 82, 10, 22, 90, 22 }, t = 7, closed = true },
			{ "F", 50, 62, 6 },
		},
		fpsboost = {
			{ "O", 50, 56, 36 },
			{ "l", 50, 56, 70, 34, t = 8 },
			{ "F", 50, 56, 7 },
			{ "l", 20, 56, 28, 56, t = 6 },
			{ "l", 72, 56, 80, 56, t = 6 },
			{ "l", 50, 26, 50, 34, t = 6 },
		},
		fpscap = {
			{ "O", 50, 58, 32 },
			{ "l", 50, 58, 50, 38, t = 8 },
			{ "f", 40, 12, 20, 8, 3 },
			{ "l", 76, 26, 84, 18, t = 7 },
		},
		freecam = {
			{ "o", 10, 30, 54, 40, 9 },
			{ "T", { 66, 42, 90, 28, 90, 72, 66, 58 } },
		},
		gear = {
			{ "l", 50, 8, 50, 92, t = 14 },
			{ "l", 8, 50, 92, 50, t = 14 },
			{ "l", 20, 20, 80, 80, t = 14 },
			{ "l", 80, 20, 20, 80, t = 14 },
			{ "F", 50, 50, 29 },
			{ "F", 50, 50, 12, k = "Field" },
		},
		gotoxyz = {
			{ "O", 50, 50, 26 },
			{ "l", 50, 8, 50, 24 },
			{ "l", 50, 76, 50, 92 },
			{ "l", 8, 50, 24, 50 },
			{ "l", 76, 50, 92, 50 },
			{ "F", 50, 50, 7 },
		},
		gravity = {
			{ "F", 50, 50, 21 },
			{ "o", 6, 40, 88, 20, 10, a = 0.75, rot = -24 },
		},
		hourglass = {
			{ "p", { 24, 12, 76, 12, 50, 50, 76, 88, 24, 88, 50, 50 }, t = 6, closed = true },
		},
		hud = {
			{ "f", 14, 56, 18, 30, 3 },
			{ "f", 41, 36, 18, 50, 3 },
			{ "f", 68, 14, 18, 72, 3 },
		},
		infjump = {
			{ "O", 32, 50, 19 },
			{ "O", 68, 50, 19 },
		},
		info = {
			{ "F", 50, 22, 7 },
			{ "l", 50, 40, 50, 80, t = 12 },
		},
		instant = {
			{ "p", { 58, 8, 26, 54, 48, 54, 42, 92, 76, 40, 54, 40, 58, 8 }, t = 7 },
		},
		invis = {
			{ "p", { 8, 50, 26, 30, 50, 22, 74, 30, 92, 50, 74, 70, 50, 78, 26, 70 }, t = 7, closed = true },
			{ "F", 50, 50, 11 },
			{ "l", 16, 88, 84, 12, t = 9, k = "Field" },
			{ "l", 16, 88, 84, 12, t = 6 },
		},
		jump = {
			{ "p", { 28, 48, 50, 24, 72, 48 } },
			{ "l", 50, 26, 50, 70 },
			{ "l", 26, 86, 74, 86 },
		},
		leave = {
			{ "p", { 44, 16, 16, 16, 16, 84, 44, 84 } },
			{ "l", 36, 50, 86, 50 },
			{ "p", { 70, 34, 86, 50, 70, 66 } },
		},
		lght = {
			{ "O", 50, 38, 26 },
			{ "o", 40, 66, 20, 14, 5 },
			{ "l", 42, 88, 58, 88, t = 7 },
			{ "l", 50, 4, 50, 8, t = 6 },
		},
		link = {
			{ "o", 8, 36, 50, 28, 14 },
			{ "o", 42, 36, 50, 28, 14 },
		},
		load = {
			{ "o", 10, 30, 80, 52, 7 },
			{ "f", 10, 18, 36, 16, 5 },
		},
		lock = {
			{ "o", 30, 12, 40, 48, 20 },
			{ "f", 20, 44, 60, 44, 9 },
			{ "F", 50, 64, 6, k = "Field" },
			{ "l", 50, 66, 50, 76, t = 6, k = "Field" },
		},
		map = {
			{ "o", 10, 22, 80, 56, 7 },
			{ "l", 37, 22, 37, 78, t = 6 },
			{ "l", 63, 22, 63, 78, t = 6 },
		},
		mapcfg = {
			{ "O", 50, 50, 38 },
			{ "T", { 50, 16, 38, 50, 62, 50 } },
			{ "T", { 50, 84, 38, 50, 62, 50 }, a = 0.45 },
		},
		measure = {
			{ "o", 10, 34, 80, 32, 6 },
			{ "l", 26, 34, 26, 50, t = 5 },
			{ "l", 42, 34, 42, 58, t = 5 },
			{ "l", 58, 34, 58, 50, t = 5 },
			{ "l", 74, 34, 74, 58, t = 5 },
		},
		minimize = {
			{ "l", 22, 72, 78, 72, t = 10 },
		},
		move = {
			{ "l", 50, 14, 50, 86 },
			{ "l", 14, 50, 86, 50 },
			{ "p", { 40, 24, 50, 14, 60, 24 } },
			{ "p", { 40, 76, 50, 86, 60, 76 } },
			{ "p", { 24, 40, 14, 50, 24, 60 } },
			{ "p", { 76, 40, 86, 50, 76, 60 } },
		},
		next = {
			{ "p", { 36, 18, 68, 50, 36, 82 }, t = 10 },
		},
		noclip = {
			{ "o", 34, 22, 32, 56, 4 },
			{ "l", 10, 50, 90, 50 },
			{ "p", { 76, 36, 90, 50, 76, 64 } },
		},
		nocol = {
			{ "o", 14, 34, 54, 54, 6 },
			{ "p", { 14, 34, 34, 14, 88, 14, 88, 66, 68, 88 }, t = 6 },
			{ "l", 16, 88, 84, 12, t = 8, k = "Field" },
			{ "l", 16, 88, 84, 12, t = 6 },
		},
		partauto = {
			{ "l", 18, 36, 72, 36 },
			{ "p", { 58, 22, 74, 36, 58, 50 } },
			{ "l", 82, 64, 28, 64 },
			{ "p", { 42, 50, 26, 64, 42, 78 } },
		},
		partline = {
			{ "l", 18, 80, 82, 20, t = 6 },
			{ "F", 18, 80, 11 },
			{ "F", 82, 20, 11 },
		},
		parttp = {
			{ "O", 50, 60, 28 },
			{ "l", 50, 6, 50, 30 },
			{ "p", { 38, 20, 50, 32, 62, 20 } },
		},
		pin = {
			{ "O", 50, 40, 24 },
			{ "F", 50, 40, 8 },
			{ "p", { 36, 58, 50, 88, 64, 58 } },
		},
		play = {
			{ "T", { 26, 14, 26, 86, 86, 50 } },
		},
		plus = {
			{ "l", 50, 20, 50, 80, t = 11 },
			{ "l", 20, 50, 80, 50, t = 11 },
		},
		power = {
			{ "O", 50, 56, 32 },
			{ "f", 42, 14, 16, 40, 0, k = "Field" },
			{ "l", 50, 12, 50, 50, t = 10 },
		},
		prev = {
			{ "p", { 64, 18, 32, 50, 64, 82 }, t = 10 },
		},
		prompt = {
			{ "T", { 26, 10, 26, 74, 44, 58, 72, 58 } },
			{ "l", 50, 62, 66, 90, t = 10 },
		},
		rec = {
			{ "F", 50, 50, 24 },
			{ "O", 50, 50, 38 },
		},
		resetchar = {
			{ "F", 50, 28, 14 },
			{ "o", 24, 50, 52, 40, 20 },
		},
		restore = {
			{ "o", 18, 30, 52, 52, 8 },
			{ "p", { 34, 30, 34, 18, 82, 18, 82, 66, 70, 66 } },
		},
		save = {
			{ "o", 14, 14, 72, 72, 8 },
			{ "f", 30, 14, 40, 26, 3 },
			{ "o", 28, 52, 44, 34, 4 },
		},
		search = {
			{ "O", 43, 43, 27 },
			{ "l", 64, 64, 88, 88, t = 11 },
		},
		seat = {
			{ "p", { 30, 14, 30, 58, 76, 58 } },
			{ "l", 76, 58, 76, 88 },
			{ "l", 30, 58, 30, 88 },
		},
		servers = {
			{ "O", 50, 50, 38 },
			{ "o", 30, 12, 40, 76, 50 },
			{ "l", 12, 50, 88, 50, t = 6 },
		},
		sort = {
			{ "l", 30, 16, 30, 84, t = 8 },
			{ "p", { 16, 30, 30, 16, 44, 30 }, t = 8 },
			{ "l", 70, 16, 70, 84, t = 8 },
			{ "p", { 56, 70, 70, 84, 84, 70 }, t = 8 },
		},
		sound = {
			{ "T", { 16, 38, 34, 38, 56, 18, 56, 82, 34, 62, 16, 62 } },
			{ "p", { 68, 38, 76, 50, 68, 62 } },
			{ "p", { 76, 28, 90, 50, 76, 72 } },
		},
		spawntp = {
			{ "p", { 10, 50, 50, 14, 90, 50 } },
			{ "o", 24, 46, 52, 40, 5 },
			{ "o", 42, 62, 16, 24, 3 },
		},
		star = {
			{ "p", { 50, 12, 61, 39, 90, 41, 67, 60, 75, 88, 50, 72, 25, 88, 33, 60, 10, 41, 39, 39 }, t = 7, closed = true },
		},
		star_on = {
			{ "T", { 50, 12, 61, 39, 90, 41, 67, 60, 75, 88, 50, 72, 25, 88, 33, 60, 10, 41, 39, 39 } },
		},
		stop = {
			{ "f", 22, 22, 56, 56, 8 },
		},
		super = {
			{ "p", { 50, 10, 84, 22, 84, 50, 50, 90, 16, 50, 16, 22 }, t = 7, closed = true },
			{ "p", { 36, 50, 46, 60, 64, 40 }, t = 7 },
		},
		target = {
			{ "O", 50, 50, 38 },
			{ "O", 50, 50, 21 },
			{ "F", 50, 50, 7 },
		},
		tool = {
			{ "o", 12, 36, 76, 48, 9 },
			{ "p", { 36, 36, 36, 22, 64, 22, 64, 36 } },
			{ "l", 12, 58, 88, 58, t = 6 },
			{ "f", 44, 52, 12, 12, 3 },
		},
		trash = {
			{ "l", 20, 30, 80, 30, t = 8 },
			{ "l", 40, 18, 60, 18, t = 8 },
			{ "o", 27, 38, 46, 46, 8 },
			{ "l", 42, 48, 42, 74, t = 6 },
			{ "l", 58, 48, 58, 74, t = 6 },
		},
		undo = {
			{ "p", { 34, 24, 14, 44, 34, 64 } },
			{ "p", { 14, 44, 62, 44, 84, 58, 84, 80 } },
		},
		users = {
			{ "F", 36, 32, 13 },
			{ "o", 14, 52, 44, 30, 14 },
			{ "F", 68, 38, 10, a = 0.7 },
			{ "o", 54, 56, 32, 24, 12, a = 0.7 },
		},
		void = {
			{ "O", 50, 50, 38 },
			{ "O", 50, 50, 23, a = 0.7 },
			{ "F", 50, 50, 9 },
		},
		walk = {
			{ "F", 56, 16, 10 },
			{ "l", 56, 30, 48, 58 },
			{ "l", 48, 58, 34, 86 },
			{ "l", 48, 58, 66, 68 },
			{ "l", 66, 68, 64, 88 },
			{ "l", 54, 38, 34, 50 },
			{ "l", 54, 38, 74, 52 },
		},
		warn = {
			{ "l", 50, 14, 50, 58, t = 12 },
			{ "F", 50, 82, 7 },
		},
		zoom = {
			{ "O", 43, 43, 27 },
			{ "l", 64, 64, 88, 88, t = 11 },
			{ "l", 32, 43, 54, 43, t = 7 },
			{ "l", 43, 32, 43, 54, t = 7 },
		},
	}

	-- Icons that reuse another drawing
	G.alias = {
		history = "clock",
		locate = "gotoxyz",
		ok = "check",
		part = "box",
		partesp = "esp",
		partfire = "instant",
		partpick = "gotoxyz",
		refresh = "partauto",
		rejoin = "partauto",
		srvhop = "servers",
		srvinfo = "link",
		tptool = "parttp",
		visual = "eye",
		x = "close",
	}

	local ROUND = UDim.new(0.5, 0)

	-- Colours a part from the theme and remembers it so a theme change repaints it
	local function paint(obj, prop, key)
		local ref = { obj = obj, prop = prop, key = key }
		obj[prop] = Theme[key] or Theme.Accent
		G.refs[#G.refs + 1] = ref
		-- Now and then drop the parts of destroyed icons
		if #G.refs % 500 == 0 then
			for i = #G.refs, 1, -1 do
				if not alive(G.refs[i].obj) then
					table.remove(G.refs, i)
				end
			end
		end
		return ref
	end

	Theme.listen(function(changed)
		for i = #G.refs, 1, -1 do
			local ref = G.refs[i]
			if alive(ref.obj) then
				if changed[ref.key] and not (Theme.rainbowTick and not App.isShown(ref.obj)) then
					ref.obj[ref.prop] = Theme[ref.key]
				end
			else
				table.remove(G.refs, i)
			end
		end
	end)

	-- A line with round ends: a thin pill laid between the two points
	local function addLine(holder, z, made, x1, y1, x2, y2, thick, key, alpha)
		local dx, dy = x2 - x1, y2 - y1
		local length = math.sqrt(dx * dx + dy * dy)
		local part = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale((x1 + x2) / 200, (y1 + y2) / 200),
			Size = UDim2.fromScale((length + thick) / 100, thick / 100),
			Rotation = math.deg(math.atan2(dy, dx)),
			BackgroundTransparency = 1 - alpha,
			BorderSizePixel = 0,
			ZIndex = z,
		}, holder)
		New("UICorner", { CornerRadius = ROUND }, part)
		made[#made + 1] = paint(part, "BackgroundColor3", key)
	end

	-- Rectangles and circles, filled or outlined. Outlines are UIStrokes drawn outside the frame,
	-- so the frame is shrunk by the stroke width to keep the shape on its grid.
	local function addShape(holder, z, made, round, filled, x, y, w, h, radius, key, alpha, rot, inset, strokePx)
		if not filled then
			x, y, w, h = x + inset, y + inset, w - inset * 2, h - inset * 2
			radius = math.max(0, radius - inset)
			if w <= 0 or h <= 0 then
				return
			end
		end
		local part = New("Frame", {
			Position = UDim2.fromScale(x / 100, y / 100),
			Size = UDim2.fromScale(w / 100, h / 100),
			Rotation = rot or 0,
			BackgroundTransparency = filled and (1 - alpha) or 1,
			BorderSizePixel = 0,
			ZIndex = z,
		}, holder)
		if round then
			New("UICorner", { CornerRadius = ROUND }, part)
		elseif radius > 0 then
			New("UICorner", { CornerRadius = UDim.new(math.min(0.5, radius / math.min(w, h)), 0) }, part)
		end
		if filled then
			made[#made + 1] = paint(part, "BackgroundColor3", key)
		else
			local stroke = New("UIStroke", {
				Thickness = strokePx,
				Transparency = 1 - alpha,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			}, part)
			made[#made + 1] = paint(stroke, "Color", key)
		end
	end

	-- A filled convex polygon: narrow vertical slices between its top and bottom edges
	local function addPolygon(holder, z, made, pts, key, alpha)
		local minX, maxX = math.huge, -math.huge
		for i = 1, #pts, 2 do
			minX = math.min(minX, pts[i])
			maxX = math.max(maxX, pts[i])
		end
		local count = math.clamp(math.ceil((maxX - minX) / 5), 6, 14)
		local step = (maxX - minX) / count
		local corners = #pts / 2
		for s = 0, count - 1 do
			local cx = minX + (s + 0.5) * step
			local top, bottom = math.huge, -math.huge
			for i = 1, corners do
				local ax, ay = pts[i * 2 - 1], pts[i * 2]
				local j = i % corners + 1
				local bx, by = pts[j * 2 - 1], pts[j * 2]
				if ax ~= bx and ((ax <= cx and bx >= cx) or (bx <= cx and ax >= cx)) then
					local y = ay + (by - ay) * (cx - ax) / (bx - ax)
					top = math.min(top, y)
					bottom = math.max(bottom, y)
				end
			end
			if bottom > top then
				local slice = New("Frame", {
					Position = UDim2.fromScale((cx - step / 2 - 0.25) / 100, top / 100),
					Size = UDim2.fromScale((step + 0.5) / 100, (bottom - top) / 100),
					BackgroundTransparency = 1 - alpha,
					BorderSizePixel = 0,
					ZIndex = z,
				}, holder)
				made[#made + 1] = paint(slice, "BackgroundColor3", key)
			end
		end
	end

	-- Draws the named icon into `holder` (a square Frame of `dim` pixels). Returns the coloured parts,
	-- or nil when the name has no drawing.
	function G.draw(holder, name, dim, key)
		local prims = G.lib[G.alias[name] or name]
		if not prims then
			return nil
		end
		key = key or G.keys[name] or "Accent"
		local z = holder.ZIndex
		local made = {}
		-- Outline width in pixels (at least one), and the same width on the 100 grid
		local strokePx = math.max(1, math.floor(dim * 0.075 * 2 + 0.5) / 2)
		local inset = strokePx / dim * 100
		-- Thin lines would vanish on tiny icons: keep them at least 1.4 px wide
		local minThick = 140 / dim
		for _, p in ipairs(prims) do
			local kind = p[1]
			local color = p.k or key
			local alpha = p.a or 1
			local before = #made
			if kind == "l" then
				addLine(holder, z, made, p[2], p[3], p[4], p[5], math.max(p.t or 8, minThick), color, alpha)
			elseif kind == "p" then
				local pts = p[2]
				local thick = math.max(p.t or 8, minThick)
				local last = #pts / 2
				for i = 1, last - 1 do
					addLine(holder, z, made, pts[i * 2 - 1], pts[i * 2], pts[i * 2 + 1], pts[i * 2 + 2], thick, color, alpha)
				end
				if p.closed then
					addLine(holder, z, made, pts[last * 2 - 1], pts[last * 2], pts[1], pts[2], thick, color, alpha)
				end
			elseif kind == "o" or kind == "f" then
				addShape(holder, z, made, false, kind == "f", p[2], p[3], p[4], p[5], p[6] or 0, color, alpha, p.rot, inset, strokePx)
			elseif kind == "O" or kind == "F" then
				local r = p[4]
				addShape(holder, z, made, true, kind == "F", p[2] - r, p[3] - r, r * 2, r * 2, r, color, alpha, p.rot, inset, strokePx)
			elseif kind == "T" then
				addPolygon(holder, z, made, p[2], color, alpha)
			end
			-- Parts with a colour of their own (cut-outs) keep it when the icon is tinted
			if p.k then
				for i = before + 1, #made do
					made[i].own = true
				end
			end
		end
		return made
	end

	-- ─── Icons inside text ───

	-- "{i:name}rest" or "{i:name|Key}rest" -> name, key, rest
	function G.parse(text)
		local name, key, rest = string.match(text, "^{i:([%w_]+)|?(%a*)}%s*(.*)$")
		if not name then
			return nil, nil, text
		end
		return name, key ~= "" and key or nil, rest
	end

	-- The text without any icon marker (for toasts, logs and messages)
	function G.strip(text)
		return (string.gsub(text, "{i:[%w_|]+}%s*", ""))
	end

	local textService = game:GetService("TextService")
	local function textWidth(obj, text)
		local ok, size = pcall(function()
			return textService:GetTextSize(text, obj.TextSize, obj.Font, Vector2.new(10000, 1000))
		end)
		return ok and size.X or #text * obj.TextSize * 0.55
	end

	-- Puts the icon of a text object in place after its text (or placeholder) changed
	local function sync(obj)
		local mark = G.marks[obj]
		if not mark or mark.busy or not alive(obj) then
			return
		end
		local current = obj[mark.prop]
		local name, key, rest = G.parse(current)
		if not name then
			if mark.name and current == mark.shown then
				-- The text we wrote ourselves is back (a button restored after "tap again")
				if mark.holder then
					return
				end
				name, key, rest = mark.name, mark.key, mark.rest
			else
				-- Some other plain text: the icon goes away (the drawing is remembered for a restore)
				if mark.holder then
					mark.holder:Destroy()
					mark.holder, mark.refs = nil, nil
				end
				return
			end
		end

		local dim = math.max(10, math.floor(obj.TextSize + 3))
		local words = rest ~= ""
		-- Leading spaces keep the words clear of the icon
		local pad = ""
		if words then
			pad = string.rep(" ", math.ceil((dim + 6) / math.max(2, textWidth(obj, " "))))
		end
		mark.busy = true
		obj[mark.prop] = pad .. rest
		mark.busy = false
		mark.shown, mark.rest, mark.name, mark.key = pad .. rest, rest, name, key

		if mark.holder then
			mark.holder:Destroy()
		end
		local holder = New("Frame", {
			Name = "Icon",
			Size = UDim2.fromOffset(dim, dim),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = obj.ZIndex,
		}, obj)
		if not words then
			holder.AnchorPoint = Vector2.new(0.5, 0.5)
			holder.Position = UDim2.new(0.5, 0, 0.5, 0)
		else
			holder.AnchorPoint = Vector2.new(0, 0.5)
			local left = obj:IsA("TextBox") and 8 or 2
			local inner = obj:FindFirstChildOfClass("UIPadding")
			if inner then
				left = left + inner.PaddingLeft.Offset
			end
			if obj.TextXAlignment == Enum.TextXAlignment.Center then
				holder.Position = UDim2.new(0.5, -textWidth(obj, pad .. rest) / 2 + 1, 0.5, 0)
			else
				holder.Position = UDim2.new(0, left, 0.5, 0)
			end
		end
		mark.holder = holder
		mark.refs = G.draw(holder, name, dim, key or mark.tint)
	end

	-- Called by New for every text object: only those whose text starts with an icon marker get a mark
	function G.hook(inst)
		local prop = inst:IsA("TextBox") and "PlaceholderText" or "Text"
		if not string.find(inst[prop], "{i:", 1, true) then
			return
		end
		G.marks[inst] = { prop = prop }
		inst:GetPropertyChangedSignal(prop):Connect(function()
			sync(inst)
		end)
		sync(inst)
	end

	-- Gives the icon of a text object another colour key (buttons whose text colour comes from a tone)
	function G.tint(obj, key)
		local mark = G.marks[obj]
		if not mark then
			return
		end
		mark.tint = key
		if mark.refs and not mark.key then
			for _, ref in ipairs(mark.refs) do
				if not ref.own then
					ref.key = key
					if alive(ref.obj) then
						ref.obj[ref.prop] = Theme[key]
					end
				end
			end
		end
	end
end
-- ─── Effects ───
local Fx = {}
function Fx.ripple(btn)
btn.ClipsDescendants = true
btn.MouseButton1Down:Connect(function(x, y)
if not alive(btn) then
return
end
local dot = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromOffset(x - btn.AbsolutePosition.X, y - btn.AbsolutePosition.Y),
Size = UDim2.fromOffset(0, 0),
BackgroundColor3 = Color3.new(1, 1, 1),
BackgroundTransparency = 0.8,
BorderSizePixel = 0,
ZIndex = btn.ZIndex + 1,
}, btn)
New("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)
local span = math.max(btn.AbsoluteSize.X, btn.AbsoluteSize.Y) * 2
tween(dot, 0.55, { Size = UDim2.fromOffset(span, span), BackgroundTransparency = 1 }, Enum.EasingStyle.Quint)
task.delay(0.55, function()
if dot.Parent then
dot:Destroy()
end
end)
end)
return btn
end
function Fx.press(btn, depth)
local scale = New("UIScale", { Scale = 1 }, btn)
local shrunk = depth or 0.955
btn.MouseButton1Down:Connect(function()
App.sound.play("click")
tween(scale, 0.09, { Scale = shrunk }, Enum.EasingStyle.Quad)
end)
btn.MouseButton1Up:Connect(function()
tween(scale, 0.36, { Scale = 1 }, Enum.EasingStyle.Back)
end)
btn.MouseLeave:Connect(function()
tween(scale, 0.22, { Scale = 1 }, Enum.EasingStyle.Quad)
end)
return scale
end
function Fx.gradient(obj, rotation)
local g = New("UIGradient", { Rotation = rotation or 0 }, obj)
local function paint()
g.Color = ColorSequence.new(Theme.Accent, Theme.Accent2)
end
paint()
Theme.listen(function(changed)
if not alive(g) then
return false
end
if changed and not (changed.Accent or changed.Accent2) then
return true
end
paint()
return true
end, g)
return g
end
-- ─── Factories ───
local Make = {}
function Make.frame(props, parent)
return New("Frame", merge({ BackgroundTransparency = 1, BorderSizePixel = 0 }, props), parent)
end
function Make.label(props, parent)
local lbl = New("TextLabel", merge({
BackgroundTransparency = 1,
BorderSizePixel = 0,
Font = Enum.Font.Gotham,
TextSize = 12,
TextColor3 = Theme.Text,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
Text = "",
}, props), parent)
return bindIf(lbl, props, "TextColor3", "Text")
end
function Make.text(props, parent)
return Make.label(merge({
TextWrapped = true,
TextTruncate = Enum.TextTruncate.None,
TextYAlignment = Enum.TextYAlignment.Top,
AutomaticSize = Enum.AutomaticSize.Y,
Size = UDim2.new(1, 0, 0, 0),
}, props), parent)
end
function Make.fit(label, maxSize, minSize)
label.TextScaled = true
New("UITextSizeConstraint", {
MaxTextSize = maxSize or 12,
MinTextSize = minSize or 6,
}, label)
return label
end
function Make.button(props, parent)
local wantRipple = not (props and props.ripple == false)
local cfg = merge(props or {}, nil)
cfg.ripple = nil
local btn = New("TextButton", merge({
BackgroundColor3 = Theme.Card,
BorderSizePixel = 0,
AutoButtonColor = true,
ClipsDescendants = true,
Font = Enum.Font.GothamBold,
TextSize = 12,
TextColor3 = Theme.Text,
TextTruncate = Enum.TextTruncate.AtEnd,
Text = "",
}, cfg), parent)
bindIf(btn, props, "BackgroundColor3", "Card")
bindIf(btn, props, "TextColor3", "Text")
if wantRipple then
Fx.ripple(btn)
end
Fx.press(btn)
if Fx.hover then
Fx.hover(btn)
end
return btn
end
function Make.input(props, parent)
local box = New("TextBox", merge({
BackgroundColor3 = Theme.Field,
BorderSizePixel = 0,
ClearTextOnFocus = false,
Font = Enum.Font.Gotham,
TextSize = 12,
TextColor3 = Theme.Text,
PlaceholderColor3 = Theme.Dim,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
Text = "",
}, props), parent)
bindIf(box, props, "BackgroundColor3", "Field")
bindIf(box, props, "TextColor3", "Text")
bindIf(box, props, "PlaceholderColor3", "Dim")
local edge = Stroke(box, Theme.Stroke, 1, 0.45)
Theme.bind(edge, "Color", "Stroke")
track(box.Focused:Connect(function()
edge.Color = Theme.Accent
edge.Transparency = 0.05
end))
track(box.FocusLost:Connect(function()
edge.Color = Theme.Stroke
edge.Transparency = 0.45
end))
return box
end
function Make.hit(parent, zindex)
return New("TextButton", {
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Text = "",
AutoButtonColor = false,
ZIndex = zindex or 1,
}, parent)
end
function Make.scroll(props, parent)
local sf = New("ScrollingFrame", merge({
BackgroundTransparency = 1,
BorderSizePixel = 0,
ScrollBarThickness = 3,
ScrollBarImageColor3 = Theme.Accent,
ScrollingDirection = Enum.ScrollingDirection.Y,
ElasticBehavior = Enum.ElasticBehavior.Never,
VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
ClipsDescendants = true,
}, props), parent)
bindIf(sf, props, "ScrollBarImageColor3", "Accent")
return sf
end
-- ─── Drag manager: one InputChanged / InputEnded pair serves every drag ───
local Drag = { input = nil, move = nil, done = nil }
function Drag.begin(input, onMove, onDone)
Drag.input, Drag.move, Drag.done = input, onMove, onDone
end
function Drag.cancel()
Drag.input, Drag.move, Drag.done = nil, nil, nil
end
local function isPress(input)
local t = input.UserInputType
return t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch
end
track(UserInputService.InputChanged:Connect(function(input)
local cur = Drag.input
if not cur then
return
end
local isMouse = input.UserInputType == Enum.UserInputType.MouseMovement
and cur.UserInputType == Enum.UserInputType.MouseButton1
if (input == cur or isMouse) and Drag.move then
Drag.move(input)
end
end))
track(UserInputService.InputEnded:Connect(function(input)
local cur = Drag.input
if not cur then
return
end
if input == cur or input.UserInputType == cur.UserInputType then
local done = Drag.done
Drag.cancel()
if done then
done(input)
end
end
end))
-- ─── NEON: glowing edges, with a light band that slides along each edge ───
local Neon = { items = {}, phase = 0, tick = 0 }
local neonLoop = newLoop("Neon")
-- Strength 0 to 1: the resting brightness of every neon edge (the sliding band is always full bright)
Neon.level = clamp((tonumber(Store.data.custom and Store.data.custom.neonLevel) or 100) / 100, 0, 1)
local function neonSequence()
local floor = 0.85 - 0.75 * Neon.level
return NumberSequence.new({
NumberSequenceKeypoint.new(0, floor),
NumberSequenceKeypoint.new(0.3, floor),
NumberSequenceKeypoint.new(0.5, 0),
NumberSequenceKeypoint.new(0.7, floor),
NumberSequenceKeypoint.new(1, floor),
})
end
function Neon.setLevel(level)
Neon.level = clamp(tonumber(level) or 1, 0, 1)
local seq = neonSequence()
for _, it in ipairs(Neon.items) do
it.grad.Transparency = seq
end
end
-- halo = a wide soft edge that only exists while neon is on
function Neon.add(stroke, halo)
if not stroke or not stroke:IsA("UIStroke") then
return stroke
end
local grad = New("UIGradient", { Transparency = neonSequence() }, stroke)
Neon.items[#Neon.items + 1] = { stroke = stroke, grad = grad, halo = halo == true }
return stroke
end
function Fx.hover(btn)
local edge = Stroke(btn, Theme.Accent, 1.5, 1)
Theme.bind(edge, "Color", "Accent")
track(btn.MouseEnter:Connect(function()
tween(edge, 0.2, { Transparency = 0.3 }, Enum.EasingStyle.Quad)
end))
track(btn.MouseLeave:Connect(function()
tween(edge, 0.3, { Transparency = 1 }, Enum.EasingStyle.Quad)
end))
return edge
end
function Neon.shown(obj)
local p = obj.Parent
while p and p ~= game do
if p:IsA("GuiObject") then
if not p.Visible then
return false
end
elseif p:IsA("ScreenGui") then
if not p.Enabled then
return false
end
end
p = p.Parent
end
if p == game then
return true
end
return nil
end
neonLoop.start(0.08, function()
Neon.phase = Neon.phase + 0.08
Neon.tick = Neon.tick + 1
local on = Store.data.neon ~= false
local band = (Neon.phase * 0.4) % 1.6 - 0.8
local recheck = Neon.tick % 4 == 1
for i = #Neon.items, 1, -1 do
local it = Neon.items[i]
if recheck or it.vis == nil then
it.vis = Neon.shown(it.stroke)
if it.vis == nil then
table.remove(Neon.items, i)
end
end
if it.vis then
if it.halo and it.stroke.Enabled ~= on then
it.stroke.Enabled = on
end
local live = on and it.stroke.Transparency < 0.95
if it.grad.Enabled ~= live then
it.grad.Enabled = live
end
if live then
it.grad.Offset = Vector2.new(band, 0)
end
end
end
end)
function Fx.pulse(obj, thickness)
if not obj or not obj.Parent then
return
end
local ring = New("UIStroke", {
Color = Theme.Accent,
Thickness = 2,
Transparency = 0.1,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, obj)
Neon.add(ring)
tween(ring, 0.5, { Thickness = thickness or 9, Transparency = 1 }, Enum.EasingStyle.Quint)
task.delay(0.6, function()
if ring.Parent then
ring:Destroy()
end
end)
return ring
end
-- ─── THEME SWITCHING AND SURFACE TRANSPARENCY ───
Theme.hue = 0.76 -- current rainbow position (0 to 1)
function Theme.apply(animate, rainbow, full)
Theme.rainbowTick = rainbow == true
local c = Store.data.custom or {}
local a = readRgb(c.accent, COLOR_DEFAULTS.accent)
local b = readRgb(c.bg, COLOR_DEFAULTS.bg)
local accent = c.rainbow ~= false and Color3.fromHSV(Theme.hue, 0.7, 1) or Color3.fromRGB(a[1], a[2], a[3])
local bg = Color3.fromRGB(b[1], b[2], b[3])
local white, black = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
local prev = {
Accent = Theme.Accent, Accent2 = Theme.Accent2, Bg = Theme.Bg, Header = Theme.Header,
Card = Theme.Card, Field = Theme.Field, Stroke = Theme.Stroke,
}
Theme.Accent = accent
Theme.Accent2 = blendColor(accent, white, 0.35)
Theme.Bg = bg
Theme.Header = blendColor(bg, white, 0.04)
Theme.Card = blendColor(bg, white, 0.09)
Theme.Field = blendColor(bg, black, 0.3)
Theme.Stroke = blendColor(bg, accent, 0.4)
local changed, any = {}, false
for key, old in pairs(prev) do
if Theme[key] ~= old then
changed[key] = true
any = true
end
end
if full then
for key in pairs(prev) do
changed[key] = true
end
any = true
end
if animate then
Store.queue()
end
if not any then
return
end
for i = #themeBinds, 1, -1 do
local bind = themeBinds[i]
if alive(bind.obj) then
if changed[bind.key] and not (rainbow and not App.isShown(bind.obj)) then
if animate then
tween(bind.obj, 0.12, { [bind.prop] = Theme[bind.key] })
else
bind.obj[bind.prop] = Theme[bind.key]
end
end
else
table.remove(themeBinds, i)
end
end
for i = #themeListeners, 1, -1 do
local fn = themeListeners[i]
local anchor = themeListenObj[fn]
if rainbow and anchor and alive(anchor) and not App.isShown(anchor) then
continue
end
local ok, keep = pcall(fn, changed)
if not ok then
logWarn("theme listener: " .. tostring(keep))
table.remove(themeListeners, i)
elseif keep == false then
table.remove(themeListeners, i)
end
end
end
Theme.apply(false)
local Alpha = { refs = {} }
function Alpha.bind(obj, factor)
local f = factor or 1
if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
return obj
end
Alpha.refs[#Alpha.refs + 1] = { obj = obj, f = f }
obj.BackgroundTransparency = clamp(Store.data.alpha * f, 0, 1)
return obj
end
function Alpha.apply()
for i = #Alpha.refs, 1, -1 do
local r = Alpha.refs[i]
if alive(r.obj) then
r.obj.BackgroundTransparency = clamp(Store.data.alpha * r.f, 0, 1)
else
table.remove(Alpha.refs, i)
end
end
end
function Alpha.set(value)
Store.data.alpha = clamp(tonumber(value) or 0.05, 0, 0.6)
Alpha.apply()
Store.queue()
end
-- ─── ICON TABLE (names, fallback badges) and the unused sprite-sheet settings ───
local ICON_SHEET = { cols = 4, rows = 4, cell = 128, fps = 12 }
ICON_SHEET.frames = ICON_SHEET.cols * ICON_SHEET.rows
local ICON_DEFS = {
move   = { badge = "MOV" },
target = { badge = "TGT" },
visual = { badge = "VIS" },
tool   = { badge = "TLS" },
map    = { badge = "MAP" },
pin    = { badge = "PIN" },
lock   = { badge = "LCK" },
save   = { badge = "SAV" },
load   = { badge = "LOD" },
trash  = { badge = "DEL" },
search = { badge = "FND" },
users  = { badge = "USR" },
dice   = { badge = "RND" },
locate = { badge = "LOC" },
copy   = { badge = "CPY" },
star   = { badge = "FAV" },
gear   = { badge = "SET" },
eye    = { badge = "EYE" },
minimize = { badge = "MIN" },
restore  = { badge = "RST" },
close    = { badge = "CLS" },
power    = { badge = "PWR" },
freecam = { badge = "FCM" },
history = { badge = "LOG" },
fly       = { badge = "FLY" },
walk      = { badge = "WLK" },
jump      = { badge = "JMP" },
noclip    = { badge = "NCL" },
super     = { badge = "SCL" },
infjump   = { badge = "INF" },
bhop      = { badge = "BHP" },
fling     = { badge = "FLG" },
seat      = { badge = "SIT" },
gravity   = { badge = "GRV" },
void      = { badge = "VOD" },
esp       = { badge = "ESP" },
espcfg    = { badge = "ECF" },
chams     = { badge = "CHM" },
box       = { badge = "BOX" },
lght      = { badge = "LGT" },
fpsboost  = { badge = "BST" },
fov       = { badge = "FOV" },
zoom      = { badge = "ZOM" },
instant   = { badge = "INS" },
prompt    = { badge = "PRM" },
btools    = { badge = "BTL" },
undo      = { badge = "UND" },
tptool    = { badge = "TPT" },
equip     = { badge = "EQP" },
clicker   = { badge = "CLK" },
afk       = { badge = "AFK" },
cp        = { badge = "CPT" },
cpsave    = { badge = "CPS" },
cplast    = { badge = "CPL" },
cpmark    = { badge = "CPM" },
cpresp    = { badge = "CPR" },
mapcfg    = { badge = "MCF" },
invis     = { badge = "INV" },
nocol     = { badge = "NCO" },
dmg       = { badge = "DMG" },
rejoin    = { badge = "RJN" },
srvhop    = { badge = "HOP" },
srvinfo   = { badge = "INF" },
fpscap    = { badge = "CAP" },
resetchar = { badge = "RST" },
leave     = { badge = "EXT" },
hud       = { badge = "HUD" },
alerts    = { badge = "ALT" },
deathpt   = { badge = "DTH" },
gotoxyz   = { badge = "GTO" },
spawntp   = { badge = "SPN" },
}
local Icons = { live = {}, clock = 0, conn = nil }
function Icons.tick(dt)
Icons.clock = Icons.clock + (tonumber(dt) or 0)
local live = Icons.live
for i = #live, 1, -1 do
local e = live[i]
if alive(e.img) then
local f = math.floor(Icons.clock * e.fps) % e.frames
if f ~= e.frame then
e.frame = f
e.img.ImageRectOffset = Vector2.new((f % e.cols) * e.cell, math.floor(f / e.cols) * e.cell)
end
else
table.remove(live, i)
end
end
if #live == 0 and Icons.conn then
pcall(function()
Icons.conn:Disconnect()
end)
Icons.conn = nil
end
end
onCleanup(function()
Icons.live = {}
end)
function Make.icon(parent, name, size, key)
	local dim = size or 18
	local holder = New("Frame", {
		Size = UDim2.fromOffset(dim, dim),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = parent:IsA("GuiObject") and parent.ZIndex or 1,
	}, parent)
	-- The drawing follows the accent colour. A name without a drawing falls back to a lettered badge.
	if App.glyph.draw(holder, name, dim, key) then
		return holder
	end
	logWarn("unknown icon: " .. tostring(name))
	local def = ICON_DEFS[name] or { badge = "?" }
	local box = New("Frame", {
		Size = UDim2.fromScale(1, 1),
		BorderSizePixel = 0,
	}, holder)
	Theme.bind(box, "BackgroundColor3", "Field")
	Corner(box, 4)
	Theme.bind(Stroke(box, Theme.Stroke, 1, 0.2), "Color", "Stroke")
	local txt = Make.label({
		Size = UDim2.fromScale(1, 1),
		Text = def.badge,
		Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Center,
		TextColor3 = Theme.Accent,
	}, box)
	Theme.bind(txt, "TextColor3", "Accent")
	Make.fit(txt, math.max(8, math.floor(dim * 0.36)), 6)
	return holder
end
-- ─── FEATURE BADGES: one emoji per feature, nothing else ───
-- Only long-standing emoji are used (no variation selectors), so they show on every device.
local BADGE_EMOJI = {
target = "🎯", walk = "🚶", tool = "🔧", rejoin = "🔄", parttp = "📌", partline = "🔗", partfire = "🔥",
clicker = "👆", alerts = "🔔", zoom = "🔍", void = "🌀", visual = "🎨", undo = "🔙", tptool = "📡",
super = "🚧", srvinfo = "📊", srvhop = "🌐", spawntp = "🏠", servers = "💻", seat = "💺", search = "🔎",
restore = "🔁", resetchar = "💀", rec = "🔴", prompt = "💬", partpick = "👉", partauto = "🤖", nocol = "🚫",
noclip = "👻", move = "🏃", measure = "📏", mapcfg = "🔩", map = "🌍", lock = "🔒", locate = "📍",
lght = "💡", leave = "🚪", jump = "🐇", invis = "🎭", instant = "⚡", infjump = "🎈", hud = "📟",
gravity = "🍎", gotoxyz = "📐", gear = "🔩", freecam = "🎥", fpscap = "🚦", fpsboost = "🚀", fov = "🔭",
fly = "🚁", fling = "💫", eye = "👀", esp = "🔦", equip = "🎒", dmg = "💥", deathpt = "💣", cpsave = "💾",
cpresp = "🏁", cpmark = "🔖", cplast = "⏪", cp = "🚩", copy = "📋", chams = "✨", btools = "🔨",
box = "📦", bhop = "🐰", afk = "💤",
}
function Make.badge(parent, name, size)
local dim = size or 22
return New("TextLabel", {
Name = "Badge",
Size = UDim2.fromOffset(dim, dim),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Font = Enum.Font.Gotham,
TextSize = math.floor(dim * 0.82),
TextColor3 = Color3.new(1, 1, 1),
Text = BADGE_EMOJI[name] or "🔹",
ZIndex = parent:IsA("GuiObject") and parent.ZIndex or 1,
}, parent)
end
-- ─── CONTROLS (switch and slider) ───
local Controls = {}
function Controls.switch(parent, props)
local w, h = props.w or 40, props.h or 22
local knobSize = h - 6
local state = props.value == true
local track_ = New("Frame", {
Size = UDim2.fromOffset(w, h),
Position = props.position or UDim2.new(),
AnchorPoint = props.anchor or Vector2.new(0, 0),
BorderSizePixel = 0,
}, parent)
Corner(track_, h / 2)
local stroke = Stroke(track_, Theme.Stroke, 1, 0.1)
local halo = New("Frame", {
Size = UDim2.fromOffset(knobSize + 10, knobSize + 10),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, 3 + knobSize / 2, 0.5, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, track_)
Corner(halo, (knobSize + 10) / 2)
Theme.bind(halo, "BackgroundColor3", "Accent")
local knob = New("Frame", {
Size = UDim2.fromOffset(knobSize, knobSize),
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 3, 0.5, 0),
BorderSizePixel = 0,
}, track_)
Corner(knob, knobSize / 2)
local sw = { frame = track_ }
local function paint(animate)
local pos = UDim2.new(0, state and (w - knobSize - 3) or 3, 0.5, 0)
local trackColor = state and Theme.Accent or Theme.Field
local knobColor = state and Color3.new(1, 1, 1) or Theme.Sub
local strokeColor = state and Theme.Accent or Theme.Stroke
local haloPos = UDim2.new(0, (state and (w - knobSize - 3) or 3) + knobSize / 2, 0.5, 0)
local haloAlpha = state and 0.62 or 1
if animate then
tween(knob, 0.26, { Position = pos, BackgroundColor3 = knobColor }, Enum.EasingStyle.Back)
tween(track_, 0.18, { BackgroundColor3 = trackColor })
tween(stroke, 0.18, { Color = strokeColor })
tween(halo, 0.3, { Position = haloPos, BackgroundTransparency = haloAlpha }, Enum.EasingStyle.Quint)
else
knob.Position = pos
knob.BackgroundColor3 = knobColor
track_.BackgroundColor3 = trackColor
stroke.Color = strokeColor
halo.Position = haloPos
halo.BackgroundTransparency = haloAlpha
end
end
paint(false)
Theme.listen(function()
if not alive(track_) then
return false
end
paint(false)
return true
end, track_)
function sw.set(v, silent, animate)
local nv = v == true
if nv == state then
return
end
state = nv
paint(animate ~= false)
if not silent and animate ~= false then
Fx.pulse(track_)
end
if not silent and props.onChange then
guard("Switch", props.onChange, state)
end
end
function sw.get()
return state
end
if props.interactive ~= false then
local hit = Make.hit(track_, 3)
track(hit.MouseButton1Down:Connect(function()
tween(knob, 0.14, { Size = UDim2.fromOffset(knobSize + 5, knobSize) }, Enum.EasingStyle.Quad)
end))
track(hit.MouseButton1Up:Connect(function()
tween(knob, 0.3, { Size = UDim2.fromOffset(knobSize, knobSize) }, Enum.EasingStyle.Back)
end))
track(hit.MouseLeave:Connect(function()
tween(knob, 0.3, { Size = UDim2.fromOffset(knobSize, knobSize) }, Enum.EasingStyle.Back)
end))
track(hit.MouseButton1Click:Connect(function()
App.sound.play(state and "click" or "ok")
sw.set(not state, false, true)
end))
end
return sw
end
function Controls.slider(parent, props)
local lo = tonumber(props.min) or 0
local hi = tonumber(props.max) or 1
if hi <= lo then
hi = lo + 1
end
local step = tonumber(props.step) or 1
if step <= 0 then
step = 1
end
local format = props.format or fmtNum
local holder = New("Frame", {
Size = props.size or UDim2.new(1, 0, 0, 20),
Position = props.position or UDim2.new(),
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, parent)
local readout = Make.label({
Size = UDim2.new(0, 58, 1, 0),
Position = UDim2.new(1, -58, 0, 0),
TextXAlignment = Enum.TextXAlignment.Right,
TextSize = 11,
TextColor3 = Theme.Sub,
}, holder)
Theme.bind(readout, "TextColor3", "Sub")
local area = New("Frame", {
Size = UDim2.new(1, -70, 1, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, holder)
local rail = New("Frame", {
Size = UDim2.new(1, 0, 0, 4),
Position = UDim2.new(0, 0, 0.5, -2),
BorderSizePixel = 0,
}, area)
Corner(rail, 2)
Theme.bind(rail, "BackgroundColor3", "Field")
local fill = New("Frame", {
Size = UDim2.new(0, 0, 1, 0),
BorderSizePixel = 0,
}, rail)
Corner(fill, 2)
Theme.bind(fill, "BackgroundColor3", "Accent")
Fx.gradient(fill, 0)
Theme.bind(Neon.add(Stroke(fill, Theme.Accent, 1, 0.35)), "Color", "Accent")
local glow = New("Frame", {
Size = UDim2.fromOffset(12, 12),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, 0, 0.5, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 2,
}, area)
Corner(glow, 15)
Theme.bind(glow, "BackgroundColor3", "Accent")
local knob = New("Frame", {
Size = UDim2.fromOffset(12, 12),
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.new(0, 0, 0.5, 0),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = 3,
}, area)
Corner(knob, 6)
local readPop = New("UIScale", { Scale = 1 }, readout)
local function snap(v)
local n = lo + math.floor((v - lo) / step + 0.5) * step
return clamp(round(n, 6), lo, hi)
end
local value = snap(tonumber(props.value) or lo)
local function render(animate)
local frac = (value - lo) / (hi - lo)
local fillSize = UDim2.new(frac, 0, 1, 0)
local knobPos = UDim2.new(frac, 0, 0.5, 0)
if animate then
tween(fill, 0.22, { Size = fillSize }, Enum.EasingStyle.Quint)
tween(knob, 0.22, { Position = knobPos }, Enum.EasingStyle.Quint)
tween(glow, 0.22, { Position = knobPos }, Enum.EasingStyle.Quint)
readPop.Scale = 1.16
tween(readPop, 0.32, { Scale = 1 }, Enum.EasingStyle.Back)
else
fill.Size = fillSize
knob.Position = knobPos
glow.Position = knobPos
end
local okText, text = pcall(format, value)
readout.Text = okText and tostring(text) or fmtNum(value)
end
render(false)
local sl = { frame = holder }
local lastTick = -1
function sl.set(v, silent, animate)
local nv = snap(tonumber(v) or value)
if nv == value then
return
end
value = nv
render(animate == true)
if not silent then
local now = os.clock()
if now - lastTick >= 0.09 then
lastTick = now
App.sound.play("click")
end
end
if not silent and props.onChange then
guard("Slider", props.onChange, value)
end
end
function sl.get()
return value
end
local function setFromX(x)
local width = area.AbsoluteSize.X
if width <= 0 then
return
end
local frac = clamp((x - area.AbsolutePosition.X) / width, 0, 1)
sl.set(lo + frac * (hi - lo))
end
local hit = Make.hit(area, 4)
track(hit.InputBegan:Connect(function(input)
if not isPress(input) then
return
end
tween(knob, 0.18, { Size = UDim2.fromOffset(17, 17) }, Enum.EasingStyle.Back)
tween(glow, 0.22, { Size = UDim2.fromOffset(30, 30), BackgroundTransparency = 0.55 }, Enum.EasingStyle.Back)
setFromX(input.Position.X)
Drag.begin(input, function(moved)
setFromX(moved.Position.X)
end, function()
tween(knob, 0.24, { Size = UDim2.fromOffset(12, 12) }, Enum.EasingStyle.Back)
tween(glow, 0.4, { Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1 }, Enum.EasingStyle.Quint)
Fx.pulse(knob, 14)
if props.onRelease then
guard("Slider", props.onRelease, value)
end
end)
end))
return sl
end
-- ─── CONTROL ROWS (number, choice, switch, text, key, button, info) ───
local function caption(props, parent)
local lbl = Make.label(merge({ TextSize = 11, TextColor3 = Theme.Sub }, props), parent)
return Theme.bind(lbl, "TextColor3", "Sub")
end
local function validKey(name)
if type(name) ~= "string" then
return false
end
local ok, code = pcall(function()
return Enum.KeyCode[name]
end)
return ok and code ~= nil
end
local keyCapture = nil
track(UserInputService.InputBegan:Connect(function(input)
local cap = keyCapture
if not cap or input.UserInputType ~= Enum.UserInputType.Keyboard or UserInputService:GetFocusedTextBox() then
return
end
keyCapture = nil
Controls.lastBindAt = os.clock()
if input.KeyCode == Enum.KeyCode.Escape then
cap.cancel()
else
cap.commit(input.KeyCode.Name)
end
end))
function Controls.keyRow(parent, cfg)
local row = Make.frame({ Size = UDim2.new(1, 0, 0, 28) }, parent)
caption({ Text = cfg.name, Size = UDim2.new(0.5, -8, 1, 0), Position = UDim2.fromOffset(8, 0) }, row)
local btn = Make.button({
Size = UDim2.new(0.5, -10, 0, 24),
Position = UDim2.new(0.5, 2, 0.5, -12),
TextSize = 11,
}, row)
btn.Font = Enum.Font.GothamBold
Theme.bind(btn, "BackgroundColor3", "Field")
Corner(btn, 7)
Theme.bind(Stroke(btn, Theme.Accent, 1, 0.55), "Color", "Accent")
local ctl = { row = row, value = "Unknown" }
local waiting = false
local function paint()
if waiting then
btn.Text = T("Press a key...", "Bir tuşa bas...")
btn.TextColor3 = Theme.Accent
else
btn.Text = "[ " .. ctl.value .. " ]"
btn.TextColor3 = Theme.Text
end
end
Theme.listen(function()
if not alive(btn) then
return false
end
paint()
return true
end, btn)
function ctl.set(name, silent)
if not validKey(name) then
name = cfg.default or "Unknown"
end
local changed = name ~= ctl.value
ctl.value = name
waiting = false
paint()
if changed and not silent and cfg.onChange then
guard(cfg.name, cfg.onChange, name)
end
end
function ctl.get()
return ctl.value
end
track(btn.MouseButton1Click:Connect(function()
if keyCapture then
keyCapture.cancel()
end
keyCapture = {
cancel = function()
waiting = false
paint()
end,
commit = function(name)
ctl.set(name)
end,
}
waiting = true
paint()
end))
ctl.set(cfg.value or cfg.default, true)
return ctl
end
function Controls.numberRow(parent, cfg)
local lo, hi = tonumber(cfg.min) or 0, tonumber(cfg.max) or 1
local hasSlider = cfg.slider ~= false
local row = Make.frame({ Size = UDim2.new(1, 0, 0, hasSlider and 46 or 28) }, parent)
caption({ Text = cfg.name, Size = UDim2.new(1, -92, 0, 20), Position = UDim2.fromOffset(8, 4) }, row)
local box = Make.input({
Size = UDim2.fromOffset(72, 20),
Position = UDim2.new(1, -80, 0, 4),
Font = Enum.Font.GothamBold,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Center,
PlaceholderText = fmtNum(cfg.default or 0),
}, row)
Corner(box, 6)
local function normalize(v)
local n = tonumber(v)
if n == nil then
n = tonumber(cfg.default) or lo
end
return round(clamp(n, lo, hi), 2)
end
local ctl = { row = row, value = normalize(cfg.value or cfg.default) }
local slider = nil
local lastSent, sendQueued = 0, false
local function refresh()
box.Text = fmtNum(ctl.value)
if slider then
slider.set(ctl.value, true)
end
end
if hasSlider then
slider = Controls.slider(row, {
min = lo,
max = hi,
step = cfg.step or ((hi - lo) >= 20 and 1 or 0.05),
value = ctl.value,
position = UDim2.fromOffset(4, 24),
size = UDim2.new(1, -8, 0, 20),
format = fmtNum,
onChange = function(v)
ctl.set(v, false, true)
end,
onRelease = function(v)
if cfg.onChange and sendQueued then
sendQueued = false
lastSent = os.clock()
guard(cfg.name, cfg.onChange, ctl.value)
end
if cfg.onRelease then
guard(cfg.name, cfg.onRelease, v)
end
end,
})
end
local function send(force)
if not cfg.onChange then
return
end
local wait = 0.06 - (os.clock() - lastSent)
if force or wait <= 0 then
lastSent = os.clock()
guard(cfg.name, cfg.onChange, ctl.value)
elseif not sendQueued then
sendQueued = true
task.delay(wait, function()
sendQueued = false
lastSent = os.clock()
guard(cfg.name, cfg.onChange, ctl.value)
end)
end
end
function ctl.set(v, silent, dragging)
local n = normalize(v)
local changed = n ~= ctl.value
ctl.value = n
refresh()
if changed and not silent then
send(not dragging)
end
end
function ctl.get()
return ctl.value
end
track(box.FocusLost:Connect(function()
local n = parseNumber(box.Text, lo, hi)
if n == nil then
box.TextColor3 = Theme.Danger
task.delay(0.6, function()
if alive(box) then
box.TextColor3 = Theme.Text
end
end)
refresh()
else
ctl.set(n)
end
end))
ctl.refresh = refresh
refresh()
return ctl
end
function Controls.choiceRow(parent, cfg)
local choices = cfg.choices or {}
if #choices == 0 then
choices[1] = { "none", nil, "-" }
end
local row = Make.frame({ Size = UDim2.new(1, 0, 0, 28) }, parent)
caption({ Text = cfg.name, Size = UDim2.new(0.45, -8, 1, 0), Position = UDim2.fromOffset(8, 0) }, row)
local btn = Make.button({
Size = UDim2.new(0.55, -10, 0, 22),
Position = UDim2.new(0.45, 2, 0.5, -11),
TextSize = 11,
}, row)
Corner(btn, 6)
Stroke(btn, Theme.Stroke, 1, 0.4)
local ctl = { row = row, value = nil }
local function indexOf(id)
for i, c in ipairs(choices) do
if c[1] == id then
return i
end
end
return nil
end
local function paint()
local i = indexOf(ctl.value)
local entry = i and choices[i] or nil
btn.Text = "‹  " .. (entry and (entry[3] or tostring(entry[1])) or "-") .. "  ›"
local data = entry and entry[2] or nil
btn.TextColor3 = typeof(data) == "Color3" and data or Theme.Text
end
Theme.listen(function()
if not alive(btn) then
return false
end
paint()
return true
end, btn)
function ctl.data()
local i = indexOf(ctl.value)
return i and choices[i][2] or nil
end
function ctl.get()
return ctl.value
end
function ctl.set(id, silent)
if not indexOf(id) then
id = indexOf(cfg.default) and cfg.default or choices[1][1]
end
local changed = id ~= ctl.value
ctl.value = id
paint()
if changed and not silent and cfg.onChange then
guard(cfg.name, cfg.onChange, id)
end
end
track(btn.MouseButton1Click:Connect(function()
local i = indexOf(ctl.value) or 0
ctl.set(choices[i % #choices + 1][1])
end))
ctl.set(cfg.value, true)
return ctl
end
function Controls.boolRow(parent, cfg)
local row = Make.frame({ Size = UDim2.new(1, 0, 0, 28) }, parent)
caption({ Text = cfg.name, Size = UDim2.new(1, -60, 1, 0), Position = UDim2.fromOffset(8, 0) }, row)
local ctl = { row = row }
local sw = Controls.switch(row, {
w = 36,
h = 20,
value = cfg.value == true,
position = UDim2.new(1, -44, 0.5, -10),
onChange = function(v)
ctl.value = v
if cfg.onChange then
guard(cfg.name, cfg.onChange, v)
end
end,
})
ctl.value = sw.get()
function ctl.set(v, silent)
v = v == true
local changed = v ~= ctl.value
ctl.value = v
sw.set(v, true, false)
if changed and not silent and cfg.onChange then
guard(cfg.name, cfg.onChange, v)
end
end
function ctl.get()
return ctl.value
end
return ctl
end
function Controls.textRow(parent, cfg)
local row = Make.frame({ Size = UDim2.new(1, 0, 0, 28) }, parent)
caption({ Text = cfg.name, Size = UDim2.new(0.45, -8, 1, 0), Position = UDim2.fromOffset(8, 0) }, row)
local box = Make.input({
Size = UDim2.new(0.55, -10, 0, 22),
Position = UDim2.new(0.45, 2, 0.5, -11),
PlaceholderText = cfg.placeholder or "",
TextSize = 11,
}, row)
Corner(box, 6)
Pad(box, 6, 0, 6, 0)
local ctl = { row = row, value = "" }
function ctl.set(v, silent)
local text = trim(v)
local changed = text ~= ctl.value
ctl.value = text
box.Text = text
if changed and not silent and cfg.onChange then
guard(cfg.name, cfg.onChange, text)
end
end
function ctl.get()
return ctl.value
end
track(box.FocusLost:Connect(function()
ctl.set(box.Text)
end))
ctl.set(cfg.value or "", true)
return ctl
end
function Controls.buttonRow(parent, text, onClick, tone)
local row = Make.frame({ Size = UDim2.new(1, 0, 0, 30) }, parent)
local btn = Make.button({
Size = UDim2.new(1, -12, 0, 26),
Position = UDim2.fromOffset(6, 2),
Text = text,
TextSize = 11,
BackgroundColor3 = Theme.Card,
TextColor3 = Theme.Text,
}, row)
Corner(btn, 7)
Stroke(btn, Theme.Stroke, 1, 0.4)
Theme.bind(btn, "BackgroundColor3", tone == "accent" and "Accent" or "Card")
Theme.bind(btn, "TextColor3", tone == "accent" and "Header" or (tone == "danger" and "Danger" or "Text"))
App.glyph.tint(btn, tone == "accent" and "Header" or (tone == "danger" and "Danger" or "Accent"))
local busy = false
track(btn.MouseButton1Click:Connect(function()
if busy then
return
end
busy = true
guard(text, onClick, btn)
task.delay(0.25, function()
busy = false
end)
end))
return btn, row
end
do
local SPOKES = 72
local RADIUS = 56
local function toRgb(h, s, v)
local c = Color3.fromHSV(h, s, v)
return { math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5) }
end
local function toHex(rgb)
return string.format("#%02X%02X%02X", rgb[1], rgb[2], rgb[3])
end
local function parseColor(text)
text = tostring(text)
local hex = string.match(text, "^%s*#?(%x%x%x%x%x%x)%s*$")
if hex then
return {
tonumber(string.sub(hex, 1, 2), 16),
tonumber(string.sub(hex, 3, 4), 16),
tonumber(string.sub(hex, 5, 6), 16),
}
end
local r, g, b = string.match(text, "^%s*(%d+)[%s,;]+(%d+)[%s,;]+(%d+)%s*$")
if r then
return { clamp(tonumber(r), 0, 255), clamp(tonumber(g), 0, 255), clamp(tonumber(b), 0, 255) }
end
return nil
end
function Controls.colorWheel(parent, cfg)
local GuiService = game:GetService("GuiService")
local row = Make.frame({ Size = UDim2.new(1, 0, 0, 150) }, parent)
caption({ Text = cfg.name, Size = UDim2.new(1, -16, 0, 16), Position = UDim2.fromOffset(8, 4) }, row)
local size = RADIUS * 2
local wheel = Make.frame({ Size = UDim2.fromOffset(size, size), Position = UDim2.fromOffset(8, 26) }, row)
for i = 0, SPOKES - 1 do
local angle = i * 360 / SPOKES
local rad = math.rad(angle)
local spoke = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromOffset(RADIUS + math.sin(rad) * RADIUS / 2, RADIUS - math.cos(rad) * RADIUS / 2),
Size = UDim2.fromOffset(RADIUS, math.ceil(2 * math.pi * RADIUS / SPOKES) + 2),
Rotation = angle - 90,
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
}, wheel)
New("UIGradient", {
Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromHSV((1 - angle / 360) % 1, 1, 1)),
}, spoke)
end
local shade = New("Frame", {
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 2,
}, wheel)
New("UICorner", { CornerRadius = UDim.new(1, 0) }, shade)
Theme.bind(Stroke(shade, Theme.Stroke, 1, 0.1), "Color", "Stroke")
local marker = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.fromOffset(14, 14),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = 3,
}, wheel)
New("UICorner", { CornerRadius = UDim.new(1, 0) }, marker)
New("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, marker)
local barX = 8 + size + 10
local bar = Make.frame({
Size = UDim2.fromOffset(14, size),
Position = UDim2.fromOffset(barX, 26),
BackgroundTransparency = 0,
BackgroundColor3 = Color3.new(1, 1, 1),
}, row)
Corner(bar, 3)
local barGrad = New("UIGradient", {
Rotation = 90,
Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(0, 0, 0)),
}, bar)
Theme.bind(Stroke(bar, Theme.Stroke, 1, 0.1), "Color", "Stroke")
local barKnob = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.new(1, 8, 0, 4),
Position = UDim2.new(0.5, 0, 0, 0),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
ZIndex = 3,
}, bar)
New("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, Transparency = 0.3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, barKnob)
local sideX = barX + 14 + 10
local side = Make.frame({
Size = UDim2.new(1, -(sideX + 8), 0, size),
Position = UDim2.fromOffset(sideX, 26),
}, row)
local preview = New("Frame", { Size = UDim2.new(1, 0, 0, 34), BorderSizePixel = 0 }, side)
Corner(preview, 6)
Theme.bind(Stroke(preview, Theme.Stroke, 1, 0.1), "Color", "Stroke")
local hexBox = Make.input({
Size = UDim2.new(1, 0, 0, 24),
Position = UDim2.fromOffset(0, 42),
Font = Enum.Font.GothamBold,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Center,
PlaceholderText = "#RRGGBB",
}, side)
Corner(hexBox, 6)
local resetBtn = Make.button({
Size = UDim2.new(1, 0, 0, 24),
Position = UDim2.fromOffset(0, 72),
Text = T("Reset", "Sıfırla"),
TextSize = 11,
}, side)
Corner(resetBtn, 6)
Theme.bind(Stroke(resetBtn, Theme.Stroke, 1, 0.4), "Color", "Stroke")
local numbers = caption({
Text = "",
Size = UDim2.new(1, 0, 0, 12),
Position = UDim2.fromOffset(0, 100),
TextSize = 10,
TextXAlignment = Enum.TextXAlignment.Center,
}, side)
local initial = readRgb(cfg.value, cfg.default or { 255, 255, 255 })
local h, s, v = Color3.toHSV(Color3.fromRGB(initial[1], initial[2], initial[3]))
local ctl = { row = row }
local function current()
return toRgb(h, s, v)
end
local function render()
local color = Color3.fromHSV(h, s, v)
local theta = math.rad((1 - h) * 360)
marker.Position = UDim2.fromOffset(RADIUS + math.sin(theta) * s * RADIUS, RADIUS - math.cos(theta) * s * RADIUS)
marker.BackgroundColor3 = color
shade.BackgroundTransparency = v
barGrad.Color = ColorSequence.new(Color3.fromHSV(h, s, 1), Color3.new(0, 0, 0))
barKnob.Position = UDim2.new(0.5, 0, 1 - v, 0)
preview.BackgroundColor3 = color
local rgb = current()
if not hexBox:IsFocused() then
hexBox.Text = toHex(rgb)
end
numbers.Text = rgb[1] .. "  ·  " .. rgb[2] .. "  ·  " .. rgb[3]
end
local lastEmit = 0
local function emit(final)
local now = os.clock()
if not final and now - lastEmit < 0.1 then
return
end
lastEmit = now
if cfg.onChange then
guard(cfg.name, cfg.onChange, current(), final == true)
end
end
local function pointer(input, shift)
if input.UserInputType == Enum.UserInputType.Touch then
return Vector2.new(input.Position.X, input.Position.Y + shift)
end
return UserInputService:GetMouseLocation()
end
local function attach(hit, apply)
track(hit.InputBegan:Connect(function(input)
if not isPress(input) then
return
end
local shift = 0
if input.UserInputType == Enum.UserInputType.Touch then
-- Touch positions may leave out the top bar height. The real offset is read from the screen position
-- of the same touch, so the marker sits exactly under the finger on every device.
local ml = UserInputService:GetMouseLocation()
local d = ml.Y - input.Position.Y
if math.abs(ml.X - input.Position.X) <= 2 and d >= 0 and d <= 90 then
shift = d
else
local inset = GuiService:GetGuiInset().Y
local top = hit.AbsolutePosition.Y
local y = input.Position.Y + inset
if y >= top - 2 and y <= top + hit.AbsoluteSize.Y + 2 then
shift = inset
end
end
end
if not apply(pointer(input, shift), true) then
return
end
Drag.begin(input, function(moved)
apply(pointer(moved, shift), false)
end, function()
emit(true)
end)
end))
end
local wheelHit = Make.hit(wheel, 4)
attach(wheelHit, function(p, first)
local pos, box = wheelHit.AbsolutePosition, wheelHit.AbsoluteSize
local radius = box.X / 2
local dx, dy = p.X - (pos.X + radius), p.Y - (pos.Y + box.Y / 2)
local dist = math.sqrt(dx * dx + dy * dy)
if first and dist > radius * 1.12 then
return false
end
if dist > 0.5 then
h = (1 - (math.deg(math.atan2(dx, -dy)) % 360) / 360) % 1
end
s = math.min(dist / math.max(radius, 1), 1)
render()
emit(false)
return true
end)
local barHit = Make.hit(bar, 4)
attach(barHit, function(p)
local pos, box = barHit.AbsolutePosition, barHit.AbsoluteSize
v = clamp(1 - (p.Y - pos.Y) / math.max(box.Y, 1), 0, 1)
render()
emit(false)
return true
end)
function ctl.set(rgb, silent)
local c = readRgb(rgb, { 255, 255, 255 })
h, s, v = Color3.toHSV(Color3.fromRGB(c[1], c[2], c[3]))
render()
if not silent then
emit(true)
end
end
function ctl.get()
return current()
end
track(hexBox.FocusLost:Connect(function()
local rgb = parseColor(hexBox.Text)
if rgb then
ctl.set(rgb, false)
else
hexBox.TextColor3 = Theme.Danger
task.delay(0.6, function()
if alive(hexBox) then
hexBox.TextColor3 = Theme.Text
end
end)
render()
end
end))
track(resetBtn.MouseButton1Click:Connect(function()
ctl.set(cfg.default or { 255, 255, 255 }, false)
end))
render()
return ctl
end
end
function Controls.infoRow(parent, text)
local lbl = Make.text({
Text = text,
TextSize = 10,
TextColor3 = Theme.Sub,
Position = UDim2.fromOffset(6, 0),
Size = UDim2.new(1, -12, 0, 0),
}, parent)
return Theme.bind(lbl, "TextColor3", "Sub")
end
Loader.step(2, Loader.text("Building interface...", "Arayüz kuruluyor..."))
-- ─── INTERFACE SKELETON (screen gui, viewport math, drag helper) ───
local Gui = New("ScreenGui", {
Name = "NovaHub",
ResetOnSpawn = false,
IgnoreGuiInset = true,
DisplayOrder = 100,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, pGui)
local function viewport()
local s = Gui.AbsoluteSize
if s.X < 50 or s.Y < 50 then
local cam = workspace.CurrentCamera
if cam then
return cam.ViewportSize
end
return Vector2.new(1280, 720)
end
return s
end
local function clampPos(obj, x, y, margin)
local vp = viewport()
local size = obj.AbsoluteSize
margin = margin or 0
local nx = clamp(x, margin, math.max(margin, vp.X - size.X - margin))
local ny = clamp(y, margin, math.max(margin, vp.Y - size.Y - margin))
return nx, ny
end
local function makeDraggable(handle, target, opts)
opts = opts or {}
local threshold = opts.threshold or 6
handle.InputBegan:Connect(function(input)
if Drag.input or not isPress(input) then
return
end
if opts.canDrag and not opts.canDrag() then
return
end
local startX, startY = input.Position.X, input.Position.Y
local startPos = target.AbsolutePosition
local moved = false
if opts.onBegin then
opts.onBegin()
end
Drag.begin(input, function(inp)
local dx, dy = inp.Position.X - startX, inp.Position.Y - startY
if not moved and dx * dx + dy * dy < threshold * threshold then
return
end
moved = true
local nx, ny = clampPos(target, startPos.X + dx, startPos.Y + dy, opts.margin or 0)
target.Position = UDim2.fromOffset(nx, ny)
end, function()
if moved then
if opts.onDrop then
opts.onDrop()
end
elseif opts.onTap then
opts.onTap()
end
end)
end)
end
-- ─── NOTIFICATIONS (merged duplicates, progress bar, click to dismiss) ───
local ToastHost = Make.frame({
Name = "Toasts",
AnchorPoint = Vector2.new(0.5, 1),
Position = UDim2.new(0.5, 0, 1, -16),
Size = UDim2.new(1, -24, 0, 160),
ZIndex = 200,
}, Gui)
New("UISizeConstraint", { MaxSize = Vector2.new(330, 1000) }, ToastHost)
List(ToastHost, 5, false, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Bottom)
local TOAST_MAX = 4
local TOAST_LIFE = 2.6
-- Toast and log icons: drawn names (see App.glyph)
local TOAST_ICON = { ok = "check", info = "info", warn = "warn", err = "close" }
local TOAST_KEY = { ok = "Ok", info = "Accent", warn = "Warn", err = "Danger" }
local toasts = {}
local toastSeq = 0
local function dismissToast(rec)
if rec.gone then
return
end
rec.gone = true
for i = #toasts, 1, -1 do
if toasts[i] == rec then
table.remove(toasts, i)
end
end
tween(rec.frame, 0.2, { BackgroundTransparency = 1 })
tween(rec.label, 0.2, { TextTransparency = 1 })
tween(rec.stroke, 0.2, { Transparency = 1 })
tween(rec.accent, 0.2, { BackgroundTransparency = 1 })
tween(rec.bar, 0.2, { BackgroundTransparency = 1 })
task.delay(0.22, function()
for i = #themeBinds, 1, -1 do
local obj = themeBinds[i].obj
if obj == rec.frame or obj:IsDescendantOf(rec.frame) then
table.remove(themeBinds, i)
end
end
rec.frame:Destroy()
end)
end
local function startLife(rec)
rec.token = (rec.token or 0) + 1
local mine = rec.token
if rec.tw then
pcall(function()
rec.tw:Cancel()
end)
end
rec.bar.Size = UDim2.new(1, 0, 0, 2)
rec.tw = tween(rec.bar, TOAST_LIFE / MOTION_SPEED, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)
task.delay(TOAST_LIFE, function()
if rec.token == mine then
dismissToast(rec)
end
end)
end
function App.notify(text, kind)
text = App.glyph.strip(tostring(text or ""))
if not TOAST_ICON[kind] then
kind = "info"
end
table.insert(App.history, 1, { text = text, kind = kind, at = os.date("%H:%M:%S") })
while #App.history > 100 do
table.remove(App.history)
end
if App.onHistory then
App.onHistory()
end
if Store.data.notifyLevel == "errors" and kind ~= "err" then
return
end
App.sound.play(kind)
for _, rec in ipairs(toasts) do
if not rec.gone and rec.text == text and rec.kind == kind then
rec.count = rec.count + 1
rec.label.Text = text .. (rec.count > 1 and ("  ×" .. rec.count) or "")
startLife(rec)
return
end
end
toastSeq = toastSeq + 1
local frame = New("TextButton", {
Name = "Toast",
Size = UDim2.new(1, 0, 0, 30),
BackgroundTransparency = 0.04,
BorderSizePixel = 0,
Text = "",
AutoButtonColor = false,
ClipsDescendants = true,
ZIndex = 201,
LayoutOrder = toastSeq,
}, ToastHost)
Theme.bind(frame, "BackgroundColor3", "Header")
Corner(frame, 8)
local stroke = Theme.bind(Stroke(frame, Theme.Accent, 1, 0.45), "Color", TOAST_KEY[kind])
local accent = New("Frame", {
Size = UDim2.new(0, 3, 1, 0),
BorderSizePixel = 0,
ZIndex = 202,
}, frame)
Theme.bind(accent, "BackgroundColor3", TOAST_KEY[kind])
local bar = New("Frame", {
Size = UDim2.new(1, 0, 0, 2),
Position = UDim2.new(0, 0, 1, -2),
BorderSizePixel = 0,
ZIndex = 202,
}, frame)
Theme.bind(bar, "BackgroundColor3", TOAST_KEY[kind])
local label = Make.label({
Text = text,
Size = UDim2.new(1, -40, 1, 0),
Position = UDim2.fromOffset(32, 0),
TextSize = 11,
Font = Enum.Font.GothamMedium,
ZIndex = 202,
}, frame)
local toastIcon = Make.icon(frame, TOAST_ICON[kind], 14, TOAST_KEY[kind])
toastIcon.AnchorPoint = Vector2.new(0, 0.5)
toastIcon.Position = UDim2.new(0, 12, 0.5, 0)
toastIcon.ZIndex = 202
local pop = New("UIScale", { Scale = 0.86 }, frame)
frame.BackgroundTransparency = 1
label.TextTransparency = 1
stroke.Transparency = 1
accent.BackgroundTransparency = 1
bar.BackgroundTransparency = 1
tween(pop, 0.36, { Scale = 1 }, Enum.EasingStyle.Back)
tween(frame, 0.2, { BackgroundTransparency = 0.04 })
tween(label, 0.2, { TextTransparency = 0 })
tween(stroke, 0.25, { Transparency = 0.45 })
tween(accent, 0.2, { BackgroundTransparency = 0 })
tween(bar, 0.2, { BackgroundTransparency = 0 })
local rec = {
frame = frame,
accent = accent,
label = label,
stroke = stroke,
bar = bar,
text = text,
kind = kind,
count = 1,
}
toasts[#toasts + 1] = rec
frame.MouseButton1Click:Connect(function()
dismissToast(rec)
end)
while #toasts > TOAST_MAX do
dismissToast(toasts[1])
end
startLife(rec)
end
-- ─── LAUNCHER BUTTON (open / close, remembers where it was dropped) ───
if not validKey(Store.data.keyWindow) then
Store.data.keyWindow = "RightShift"
end
local BASE_W, BASE_H = 332, 472
local HEAD_H, FOOT_H = 46, 30
local MIN_W, MAX_W = 260, 560
local MIN_H, MAX_H = HEAD_H + FOOT_H + 140, 760
local LAUNCHER_SIZE = 52
local Launcher = New("TextButton", {
Name = "Launcher",
Size = UDim2.fromOffset(LAUNCHER_SIZE, LAUNCHER_SIZE),
Text = "N",
TextSize = 24,
Font = Enum.Font.GothamBlack,
AutoButtonColor = false,
BorderSizePixel = 0,
ZIndex = 150,
BackgroundColor3 = Theme.Header,
TextColor3 = Theme.Accent,
}, Gui)
Theme.bind(Launcher, "BackgroundColor3", "Header")
Theme.bind(Launcher, "TextColor3", "Accent")
Corner(Launcher, 26)
local launcherStroke = Theme.bind(Stroke(Launcher, Theme.Accent, 2, 0.1), "Color", "Accent")
local launcherGradient = New("UIGradient", { Rotation = 45 }, Launcher)
Fx.press(Launcher, 0.9)
local Badge = New("TextLabel", {
Size = UDim2.fromOffset(20, 20),
Position = UDim2.new(1, -14, 0, -6),
BorderSizePixel = 0,
Text = "0",
TextSize = 11,
Font = Enum.Font.GothamBold,
TextColor3 = Color3.new(1, 1, 1),
Visible = false,
ZIndex = 151,
}, Launcher)
Theme.bind(Badge, "BackgroundColor3", "Danger")
Corner(Badge, 10)
local function applyLauncherPosition()
local vp = viewport()
local saved = Store.data.launcher
local x, y = 10, vp.Y / 2 - LAUNCHER_SIZE / 2
if type(saved) == "table" and type(saved.fx) == "number" and type(saved.fy) == "number" then
x, y = saved.fx * vp.X, saved.fy * vp.Y
end
local nx = clamp(x, 6, math.max(6, vp.X - LAUNCHER_SIZE - 6))
local ny = clamp(y, 6, math.max(6, vp.Y - LAUNCHER_SIZE - 6))
Launcher.Position = UDim2.fromOffset(nx, ny)
end
applyLauncherPosition()
local function snapLauncher()
local vp = viewport()
local pos, size = Launcher.AbsolutePosition, Launcher.AbsoluteSize
local tx = (pos.X + size.X / 2 < vp.X / 2) and 8 or (vp.X - size.X - 8)
local _, ty = clampPos(Launcher, pos.X, pos.Y, 8)
tween(Launcher, 0.22, { Position = UDim2.fromOffset(tx, ty) }, Enum.EasingStyle.Back)
Launcher.BackgroundTransparency = 0
Store.data.launcher = { fx = tx / math.max(1, vp.X), fy = ty / math.max(1, vp.Y) }
Store.queue()
end
-- ─── MAIN WINDOW (header, pages host, footer, resize grip) ───
local Win = New("Frame", {
Name = "Window",
Size = UDim2.fromOffset(BASE_W, BASE_H),
Position = UDim2.fromOffset(84, 60),
Active = true,
Visible = false,
ClipsDescendants = true,
BorderSizePixel = 0,
ZIndex = 100,
}, Gui)
Theme.bind(Win, "BackgroundColor3", "Bg")
Corner(Win, 14)
Stroke(Win, Theme.Stroke, 1.5, 0)
Theme.bind(Neon.add(Stroke(Win, Theme.Accent, 2, 0.1)), "Color", "Accent")
Theme.bind(Neon.add(Stroke(Win, Theme.Accent, 7, 0.5), true), "Color", "Accent")
Theme.bind(Neon.add(Stroke(Win, Theme.Accent, 13, 0.8), true), "Color", "Accent")
Alpha.bind(Win, 0.75)
local winGlow = New("Frame", {
Name = "Glow",
Size = UDim2.new(1, 0, 1, 0),
BorderSizePixel = 0,
BackgroundTransparency = 0.84,
}, Win)
Theme.bind(winGlow, "BackgroundColor3", "Accent")
New("UIGradient", {
Rotation = 90,
Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }),
}, winGlow)
Corner(winGlow, 14)
local winScale = New("UIScale", { Scale = Store.data.scale }, Win)
local Header = New("Frame", {
Name = "Header",
Size = UDim2.new(1, 0, 0, HEAD_H),
BorderSizePixel = 0,
Active = true,
}, Win)
Theme.bind(Header, "BackgroundColor3", "Header")
local headerGradient = New("UIGradient", {}, Header)
local headerLine = New("Frame", {
Size = UDim2.new(1, 0, 0, 2),
Position = UDim2.new(0, 0, 1, -2),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
}, Header)
local headerLineGradient = New("UIGradient", {}, headerLine)
local Logo = New("Frame", {
Size = UDim2.fromOffset(30, 30),
Position = UDim2.fromOffset(10, 8),
BackgroundColor3 = Color3.new(1, 1, 1),
BorderSizePixel = 0,
}, Header)
Corner(Logo, 9)
local logoGradient = New("UIGradient", { Rotation = 45 }, Logo)
Make.label({
Text = "N",
Size = UDim2.new(1, 0, 1, 0),
TextXAlignment = Enum.TextXAlignment.Center,
Font = Enum.Font.GothamBlack,
TextSize = 17,
TextColor3 = Color3.fromRGB(10, 12, 20),
TextTruncate = Enum.TextTruncate.None,
}, Logo)
Make.label({
Text = APP_NAME .. '  <font color="#7A8CB4" size="11">' .. VERSION .. "</font>",
RichText = true,
Size = UDim2.new(1, -170, 0, 20),
Position = UDim2.fromOffset(48, 6),
Font = Enum.Font.GothamBold,
TextSize = 15,
}, Header)
App.idleSub = "@" .. lp.Name .. "  ·  " .. T("Ready", "Hazır")
local HeaderSub = caption({
Text = App.idleSub,
Size = UDim2.new(1, -170, 0, 14),
Position = UDim2.fromOffset(48, 25),
TextSize = 10,
}, Header)
local ProfileBtn = Make.button({
Name = "ProfileBtn",
Size = UDim2.fromOffset(34, 34),
Position = UDim2.fromOffset(8, 6),
Text = "",
ripple = false,
}, Header)
ProfileBtn.BackgroundTransparency = 1
track(ProfileBtn.MouseButton1Click:Connect(function()
if App.openProfile then
App.openProfile()
end
end))
local function centered(holder)
holder.AnchorPoint = Vector2.new(0.5, 0.5)
holder.Position = UDim2.new(0.5, 0, 0.5, 0)
return holder
end
local function swapIcon(btn, oldIcon, name, size)
if oldIcon then
oldIcon:Destroy()
end
return centered(Make.icon(btn, name, size or 16))
end
local function headerButton(iconName, fromRight)
local b = Make.button({
Size = UDim2.fromOffset(28, 28),
Position = UDim2.new(1, -fromRight, 0, 9),
Text = "",
}, Header)
Corner(b, 8)
return b, centered(Make.icon(b, iconName, 16))
end
local PinBtn = headerButton("pin", 100)
local MinBtn, MinIcon = headerButton("minimize", 68)
local CloseBtn = headerButton("close", 36)
local PageHost = Make.frame({
Name = "Pages",
Position = UDim2.fromOffset(0, HEAD_H),
Size = UDim2.new(1, 0, 1, -(HEAD_H + FOOT_H)),
ClipsDescendants = true,
}, Win)
local PagePlate = New("Frame", {
Name = "Plate",
Size = UDim2.new(1, -12, 1, -8),
Position = UDim2.fromOffset(6, 4),
BorderSizePixel = 0,
}, PageHost)
Theme.bind(PagePlate, "BackgroundColor3", "Field")
Alpha.bind(PagePlate, 0.25)
Corner(PagePlate, 10)
Theme.bind(Stroke(PagePlate, Theme.Stroke, 1, 0.5), "Color", "Stroke")
local Footer = New("Frame", {
Name = "Footer",
Size = UDim2.new(1, 0, 0, FOOT_H),
Position = UDim2.new(0, 0, 1, -FOOT_H),
BorderSizePixel = 0,
}, Win)
Theme.bind(Footer, "BackgroundColor3", "Header")
local footLine = New("Frame", {
Size = UDim2.new(1, 0, 0, 1),
BorderSizePixel = 0,
BackgroundTransparency = 0.5,
}, Footer)
Theme.bind(footLine, "BackgroundColor3", "Accent")
local StatsLabel = caption({
Text = "",
Size = UDim2.new(1, -150, 1, 0),
Position = UDim2.fromOffset(12, 0),
TextSize = 10,
}, Footer)
-- The unload button is as wide as its label (labels differ a lot between languages), the pin sits beside it
-- and the stats text takes the space that is left. 22 px at the right edge stay free for the resize grip.
local killText = T("UNLOAD", "KAPAT")
local killWidth = 64
do
local okSize, textSize = pcall(function()
return game:GetService("TextService"):GetTextSize(killText, 10, Enum.Font.GothamBold, Vector2.new(1000, 22))
end)
killWidth = clamp(math.ceil((okSize and textSize.X or #killText * 7) + 22), 60, 104)
end
local KillBtn = Make.button({
Size = UDim2.fromOffset(killWidth, 22),
Position = UDim2.new(1, -(22 + killWidth), 0.5, -11),
Text = killText,
TextSize = 10,
Font = Enum.Font.GothamBold,
TextColor3 = Theme.Danger,
}, Footer)
Corner(KillBtn, 7)
local SettingsBtn = Make.button({
Size = UDim2.fromOffset(28, 28),
Position = UDim2.new(1, -100, 0, 9),
Text = "",
}, Header)
Corner(SettingsBtn, 8)
centered(Make.icon(SettingsBtn, "gear", 16))
PinBtn.Parent = Footer
PinBtn.Size = UDim2.fromOffset(32, 22)
PinBtn.Position = UDim2.new(1, -(22 + killWidth + 6 + 32), 0.5, -11)
Corner(PinBtn, 7)
StatsLabel.Size = UDim2.new(1, -(12 + 22 + killWidth + 6 + 32 + 8), 1, 0)
local Grip = New("TextButton", {
Name = "Grip",
Size = UDim2.fromOffset(16, 16),
Position = UDim2.new(1, -18, 1, -18),
BackgroundTransparency = 1,
AutoButtonColor = false,
Text = "",
ZIndex = 110,
}, Win)
for i = 0, 2 do
local dot = New("Frame", {
Size = UDim2.fromOffset(2, 2),
Position = UDim2.fromOffset(12 - i * 4, 2 + i * 4),
BorderSizePixel = 0,
ZIndex = 111,
}, Grip)
Theme.bind(dot, "BackgroundColor3", "Dim")
end
-- ─── Window behavior ───
local winState = { pinned = false, collapsed = false, firstOpen = true, open = false }
-- ─── RAINBOW INTERFACE COLOR ───
-- Moves the accent hue a little every 0.25 s while the menu is open (nothing runs while it is closed).
local rainbowLoop = newLoop("Rainbow")
rainbowLoop.start(0.25, function()
local c = Store.data.custom
if not c or c.rainbow == false or not Gui.Enabled or not Win.Visible then
return
end
local speed = clamp(tonumber(c.rainbowSpeed) or 100, 10, 400)
Theme.hue = (Theme.hue + 0.25 / 12 * speed / 100) % 1
Theme.apply(false, true)
end)
local function fitWindow()
local vp = viewport()
local s = Store.data.scale
local maxW = math.min(MAX_W, math.max(MIN_W, (vp.X - 12) / s))
local maxH = math.min(MAX_H, math.max(MIN_H, (vp.Y - 12) / s))
local w = clamp(tonumber(Store.data.winW) or BASE_W, MIN_W, maxW)
local h = clamp(tonumber(Store.data.winH) or BASE_H, MIN_H, maxH)
if winState.collapsed then
h = HEAD_H
end
Win.Size = UDim2.fromOffset(w, h)
end
local function keepWindowOnScreen()
local vp = viewport()
local pos = Win.AbsolutePosition
local w = Win.Size.X.Offset * Store.data.scale
local h = Win.Size.Y.Offset * Store.data.scale
local x = clamp(pos.X, 4, math.max(4, vp.X - w - 4))
local y = clamp(pos.Y, 4, math.max(4, vp.Y - h - 4))
if math.abs(x - pos.X) > 1 or math.abs(y - pos.Y) > 1 then
Win.Position = UDim2.fromOffset(x, y)
end
end
local function placeNearLauncher()
local vp = viewport()
local lPos, lSize = Launcher.AbsolutePosition, Launcher.AbsoluteSize
local w = Win.Size.X.Offset * Store.data.scale
local h = Win.Size.Y.Offset * Store.data.scale
local x = lPos.X + lSize.X + 8
if x + w > vp.X - 4 then
x = lPos.X - w - 8
end
x = clamp(x, 4, math.max(4, vp.X - w - 4))
local y = clamp(lPos.Y + lSize.Y / 2 - h / 2, 4, math.max(4, vp.Y - h - 4))
Win.Position = UDim2.fromOffset(x, y)
end
local function setWindowVisible(state)
state = state == true
if state == winState.open then
return
end
winState.open = state
winState.token = (winState.token or 0) + 1
local mine = winState.token
if winState.tween then
pcall(function()
winState.tween:Cancel()
end)
end
if state then
fitWindow()
if winState.firstOpen then
winState.firstOpen = false
placeNearLauncher()
end
Win.Visible = true
keepWindowOnScreen()
winScale.Scale = Store.data.scale * 0.9
winState.tween = tween(winScale, 0.26, { Scale = Store.data.scale }, Enum.EasingStyle.Back)
else
winState.tween = tween(winScale, 0.18, { Scale = Store.data.scale * 0.9 }, Enum.EasingStyle.Quad)
local function hideIfStillClosing()
if winState.token == mine then
Win.Visible = false
end
end
if winState.tween then
winState.tween.Completed:Connect(hideIfStillClosing)
else
hideIfStillClosing()
end
end
launcherStroke.Transparency = state and 0 or 0.1
end
local function paintShell()
headerGradient.Color = ColorSequence.new(Theme.Header, blendColor(Theme.Header, Theme.Accent2, 0.22))
headerLineGradient.Color = ColorSequence.new(Theme.Accent, Theme.Accent2)
logoGradient.Color = ColorSequence.new(Theme.Accent, Theme.Accent2)
launcherGradient.Color = ColorSequence.new(blendColor(Theme.Header, Theme.Accent2, 0.4), Theme.Header)
end
paintShell()
Theme.listen(function()
paintShell()
return true
end)
local function paintPin()
PinBtn.BackgroundColor3 = winState.pinned and Theme.Accent or Theme.Card
end
paintPin()
Theme.listen(function()
if not alive(PinBtn) then
return false
end
paintPin()
return true
end)
makeDraggable(Launcher, Launcher, {
margin = 6,
onBegin = function()
Launcher.BackgroundTransparency = 0.25
end,
onTap = function()
Launcher.BackgroundTransparency = 0
setWindowVisible(not winState.open)
end,
onDrop = snapLauncher,
})
makeDraggable(Header, Win, {
margin = 4,
canDrag = function()
return not winState.pinned
end,
})
track(PinBtn.MouseButton1Click:Connect(function()
winState.pinned = not winState.pinned
paintPin()
App.notify(
winState.pinned and T("Window pinned", "Pencere sabitlendi") or T("Window unpinned", "Pencere serbest"),
"info"
)
end))
track(MinBtn.MouseButton1Click:Connect(function()
winState.collapsed = not winState.collapsed
PageHost.Visible = not winState.collapsed
Footer.Visible = not winState.collapsed
Grip.Visible = not winState.collapsed
MinIcon = swapIcon(MinBtn, MinIcon, winState.collapsed and "restore" or "minimize")
fitWindow()
keepWindowOnScreen()
end))
track(CloseBtn.MouseButton1Click:Connect(function()
setWindowVisible(false)
end))
track(UserInputService.InputBegan:Connect(function(input, processed)
if processed or keyCapture or not input.KeyCode then
return
end
if os.clock() - (Controls.lastBindAt or -1) < 0.25 then
return
end
if input.KeyCode.Name == Store.data.keyWindow and not UserInputService:GetFocusedTextBox() then
setWindowVisible(not winState.open)
end
end))
local resizeFrom = nil
track(Grip.InputBegan:Connect(function(input)
if Drag.input or not isPress(input) then
return
end
resizeFrom = {
x = input.Position.X,
y = input.Position.Y,
w = Win.Size.X.Offset,
h = Win.Size.Y.Offset,
}
Drag.begin(input, function(inp)
local s = Store.data.scale
local w = clamp(resizeFrom.w + (inp.Position.X - resizeFrom.x) / s, MIN_W, math.min(MAX_W, math.max(MIN_W, (viewport().X - 12) / s)))
local h = clamp(resizeFrom.h + (inp.Position.Y - resizeFrom.y) / s, MIN_H, MAX_H)
Win.Size = UDim2.fromOffset(w, h)
end, function()
Store.data.winW = Win.Size.X.Offset
Store.data.winH = Win.Size.Y.Offset
keepWindowOnScreen()
Store.queue()
end)
end))
-- ─── Live stats: FPS, ping and session uptime (updated twice a second while the window is open) ───
local statsAcc, statsFrames, fps, ping = 0, 0, 0, nil
local function readPing()
local ok, v = pcall(function()
return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
end)
if ok and type(v) == "number" then
return math.floor(v + 0.5)
end
return nil
end
track(RunService.Heartbeat:Connect(function(dt)
if not Win.Visible then
statsAcc, statsFrames = 0, 0
return
end
statsFrames = statsFrames + 1
statsAcc = statsAcc + (tonumber(dt) or 0)
if statsAcc < 0.5 then
return
end
fps = math.floor(statsFrames / statsAcc + 0.5)
statsFrames, statsAcc = 0, 0
ping = readPing()
StatsLabel.Text = App.statsLine(fps, ping, Session.uptime())
end))
local killArmedAt = nil
track(KillBtn.MouseButton1Click:Connect(function()
local now = os.clock()
if (killArmedAt and now - killArmedAt < 2.5) or (Store.data.custom or {}).confirmUnload == false then
killArmedAt = nil
KillBtn.BackgroundColor3 = Theme.Card
guard("Unload", function()
if App.unload then
App.unload()
end
end)
else
killArmedAt = now
KillBtn.BackgroundColor3 = Theme.Danger
App.notify(
T("Tap the power button again within 2.5 s to unload", "Kapatmak için 2.5 sn içinde güç düğmesine tekrar dokun"),
"warn"
)
task.delay(2.5, function()
if killArmedAt and os.clock() - killArmedAt >= 2.5 then
killArmedAt = nil
KillBtn.BackgroundColor3 = Theme.Card
end
end)
end
end))
track(SettingsBtn.MouseButton1Click:Connect(function()
guard("Settings", function()
if App.openPage then
App.openPage("settings")
end
end)
end))
local function onViewportChanged()
fitWindow()
if Win.Visible then
keepWindowOnScreen()
end
applyLauncherPosition()
end
track(Gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(onViewportChanged))
fitWindow()
function App.setWindow(state)
setWindowVisible(state)
end
function App.overWindow()
if not winState.open then
return false
end
local m = UserInputService:GetMouseLocation()
local p, s = Win.AbsolutePosition, Win.AbsoluteSize
return m.X >= p.X and m.X <= p.X + s.X and m.Y >= p.Y and m.Y <= p.Y + s.Y
end
function App.setActiveCount(n)
n = math.max(0, math.floor(tonumber(n) or 0))
Session.refresh(nil, n)
local changed = Badge.Text ~= tostring(n)
Badge.Text = tostring(n)
Badge.Visible = n > 0
if changed and n > 0 then
local pop = Badge:FindFirstChildOfClass("UIScale") or New("UIScale", { Scale = 1 }, Badge)
pop.Scale = 0.55
tween(pop, 0.4, { Scale = 1 }, Enum.EasingStyle.Back)
end
end
local EXT_DEFAULTS = { recent = {}, keys = {}, profiles = { {}, {}, {} }, notifyLevel = "all" }
for key, default in pairs(EXT_DEFAULTS) do
if Store.data[key] == nil then
Store.data[key] = default
end
end
Store.read()
if Store.data.notifyLevel ~= "all" and Store.data.notifyLevel ~= "errors" then
Store.data.notifyLevel = "all"
end
for i = 1, 3 do
if type(Store.data.profiles[i]) ~= "table" then
Store.data.profiles[i] = {}
end
end
-- ─── PAGE SYSTEM (in-window pages with slide transitions and history) ───
local Pages = { map = {}, stack = {}, current = "home" }
local PAGE_BAR_H = 40
function Pages.create(id, title, noBar)
local page = { id = id, title = title, actionsW = 0 }
page.frame = New("CanvasGroup", {
Name = "Page_" .. id,
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Visible = false,
ClipsDescendants = true,
}, PageHost)
local top = 0
if not noBar then
top = PAGE_BAR_H
local bar = New("Frame", { Name = "Bar", Size = UDim2.new(1, 0, 0, top), BorderSizePixel = 0 }, page.frame)
Theme.bind(bar, "BackgroundColor3", "Header")
local barLine = New("Frame", {
Size = UDim2.new(1, 0, 0, 1),
Position = UDim2.new(0, 0, 1, -1),
BorderSizePixel = 0,
BackgroundTransparency = 0.35,
}, bar)
Theme.bind(barLine, "BackgroundColor3", "Accent")
local back = Make.button({
Name = "Back",
Size = UDim2.fromOffset(34, 28),
Position = UDim2.fromOffset(8, 6),
Text = "‹",
TextSize = 20,
ripple = false,
}, bar)
Corner(back, 8)
Stroke(back, Theme.Stroke, 1, 0.4)
track(back.MouseButton1Click:Connect(function()
Pages.back()
end))
page.titleLabel = Make.label({
Name = "Title",
Text = title or "",
Size = UDim2.new(1, -60, 1, 0),
Position = UDim2.fromOffset(52, 0),
Font = Enum.Font.GothamBold,
TextSize = 13,
TextColor3 = Theme.Accent,
}, bar)
Theme.bind(page.titleLabel, "TextColor3", "Accent")
function page.addAction(text, onClick, tone, width)
width = width or 30
local btn = Make.button({
Size = UDim2.fromOffset(width, 28),
Position = UDim2.new(1, -(page.actionsW + width + 8), 0, 6),
Text = text,
TextSize = 13,
BackgroundColor3 = Theme.Card,
TextColor3 = Theme.Text,
}, bar)
Corner(btn, 8)
Stroke(btn, Theme.Stroke, 1, 0.4)
Theme.bind(btn, "BackgroundColor3", tone == "accent" and "Accent" or "Card")
Theme.bind(btn, "TextColor3", tone == "accent" and "Header" or (tone == "danger" and "Danger" or "Text"))
App.glyph.tint(btn, tone == "accent" and "Header" or (tone == "danger" and "Danger" or "Accent"))
page.actionsW = page.actionsW + width + 4
page.titleLabel.Size = UDim2.new(1, -(52 + page.actionsW + 10), 1, 0)
track(btn.MouseButton1Click:Connect(function()
guard(text, onClick, btn)
end))
return btn
end
end
page.body = Make.frame({
Name = "Body",
Position = UDim2.fromOffset(0, top),
Size = UDim2.new(1, 0, 1, -top),
ClipsDescendants = true,
}, page.frame)
Pages.map[id] = page
return page
end
function Pages.cancelTween(p)
if p.tw then
pcall(function()
p.tw:Cancel()
end)
p.tw = nil
end
end
function Pages.tweenPage(p, goal, time, style)
Pages.cancelTween(p)
p.tw = tween(p.frame, time, goal, style or Enum.EasingStyle.Quint)
return p.tw
end
function Pages.show(id, instant, dir)
if App.closeSide then
App.closeSide()
end
local target = Pages.map[id]
if not target then
return false
end
if target.floating and App.docMini then
App.docMini()
end
if keyCapture then
local cap = keyCapture
keyCapture = nil
cap.cancel()
end
local step = dir == -1 and -1 or 1
for pid, p in pairs(Pages.map) do
if p.floating then
continue
end
p.token = (p.token or 0) + 1
local mine = p.token
if pid == id then
Pages.cancelTween(p)
if instant or p.frame.Visible then
p.frame.Visible = true
p.frame.Position = UDim2.fromOffset(0, 0)
p.frame.GroupTransparency = 0
else
p.frame.Position = UDim2.fromOffset(step * 36, 0)
p.frame.GroupTransparency = 1
p.frame.Visible = true
Pages.tweenPage(p, { Position = UDim2.fromOffset(0, 0), GroupTransparency = 0 }, 0.32)
end
elseif p.frame.Visible then
if instant then
Pages.cancelTween(p)
p.frame.Visible = false
else
local t = Pages.tweenPage(p, { Position = UDim2.fromOffset(-step * 24, 0), GroupTransparency = 1 }, 0.2, Enum.EasingStyle.Quad)
local function hideIfStillCurrent()
if p.token == mine then
p.frame.Visible = false
end
end
if t then
t.Completed:Connect(hideIfStillCurrent)
else
hideIfStillCurrent()
end
end
end
end
Pages.current = id
HeaderSub.Text = target.title or App.idleSub
if target.onShow then
guard("page " .. id, target.onShow, target)
end
return true
end
function Pages.open(id)
if Pages.current == id or not Pages.map[id] then
return false
end
Pages.stack[#Pages.stack + 1] = Pages.current
if #Pages.stack > 16 then
table.remove(Pages.stack, 1)
end
return Pages.show(id, false, 1)
end
function Pages.back()
local prev = table.remove(Pages.stack)
Pages.show(prev or "home", false, -1)
end
App.openPage = function(id)
return Pages.open(id)
end
App.backPage = function()
Pages.back()
end
function Pages.scroll(parent, props)
local sf = New("ScrollingFrame", merge({
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Active = true,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
ScrollBarThickness = 3,
ScrollingDirection = Enum.ScrollingDirection.Y,
ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
VerticalScrollBarInset = Enum.ScrollBarInset.None,
}, props), parent)
Theme.bind(sf, "ScrollBarImageColor3", "Accent")
List(sf, 6)
Pad(sf, 8, 4, 10, 10)
return sf
end
function Pages.group(parent, order)
local g = New("Frame", {
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BorderSizePixel = 0,
LayoutOrder = order or 0,
}, parent)
Theme.bind(g, "BackgroundColor3", "Card")
Alpha.bind(g, 0.5)
Corner(g, 10)
Stroke(g, Theme.Stroke, 1, 0.3)
List(g, 2)
Pad(g, 4, 6, 4, 6)
return g
end
function Pages.title(parent, text, order)
local lbl = Make.label({
Text = text,
Size = UDim2.new(1, 0, 0, 16),
Font = Enum.Font.GothamBold,
TextSize = 10,
TextColor3 = Theme.Sub,
LayoutOrder = order or 0,
}, parent)
New("UIPadding", { PaddingLeft = UDim.new(0, 10) }, lbl)
local tick = New("Frame", {
Size = UDim2.fromOffset(3, 10),
Position = UDim2.new(0, -8, 0.5, -5),
BorderSizePixel = 0,
}, lbl)
Theme.bind(tick, "BackgroundColor3", "Accent")
return Theme.bind(lbl, "TextColor3", "Sub")
end
function Pages.armed(btn, hint, action)
local armed = false
local token = 0
local normalText = btn.Text
local bar = nil
local function disarm()
armed = false
if bar then
bar:Destroy()
bar = nil
end
tween(btn, 0.2, { BackgroundColor3 = Theme.Card })
btn.Text = normalText
end
track(btn.MouseButton1Click:Connect(function()
if not armed then
armed = true
token = token + 1
local mine = token
btn.Text = "! " .. hint .. "  -  " .. T("tap again", "tekrar dokun")
tween(btn, 0.2, { BackgroundColor3 = Theme.Danger })
bar = New("Frame", {
Size = UDim2.new(1, 0, 1, 0),
BackgroundColor3 = Color3.new(1, 1, 1),
BackgroundTransparency = 0.8,
BorderSizePixel = 0,
ZIndex = btn.ZIndex + 1,
}, btn)
tween(bar, 3 / MOTION_SPEED, { Size = UDim2.new(0, 0, 1, 0) }, Enum.EasingStyle.Linear)
task.delay(3, function()
if armed and token == mine then
disarm()
end
end)
return
end
disarm()
guard(hint, action, btn)
end))
return btn
end
local Home = Pages.create("home", nil, true)
Pages.show("home", true)
-- ─── FEATURE REGISTRY CORE (cards, hotkeys, undo, recent list) ───
local Reg = {
list = {},
byId = {},
opts = {},
headers = {},
view = "all",
query = "",
active = 0,
history = {},
muted = false,
CARD_HEAD_H = 48,
cats = {
{ id = "move", name = T("Movement", "Hareket"), icon = "move" },
{ id = "target", name = T("Target", "Hedef"), icon = "target" },
{ id = "vis", name = T("Visuals", "Görsel"), icon = "visual" },
{ id = "tool", name = T("Tools", "Araçlar"), icon = "tool" },
{ id = "map", name = T("Map", "Harita"), icon = "map" },
{ id = "sys", name = T("System", "Sistem"), icon = "gear" },
},
catIndex = {},
}
for i, c in ipairs(Reg.cats) do
Reg.catIndex[c.id] = i
end
local Core = {}
function App.statsLine(fps, ping, uptime)
return string.format(
T("%d active   |   %d FPS   |   %s ms   |   %s", "%d aktif   |   %d FPS   |   %s ms   |   %s"),
Reg.active,
fps or 0,
ping and tostring(ping) or "-",
uptime or ""
)
end
local function updateActive()
local n = 0
for _, f in ipairs(Reg.list) do
if f.kind == "toggle" and f.state then
n = n + 1
end
end
Reg.active = n
App.setActiveCount(n)
end
function Core.snapshot()
local st, vals = {}, {}
for _, f in ipairs(Reg.list) do
if f.kind == "toggle" and f.state then
st[f.id] = true
end
end
for _, o in ipairs(Reg.opts) do
if o.value ~= o.default then
vals[o.id] = o.value
end
end
Store.data.state, Store.data.values = st, vals
end
Core.dirty, Core.flushScheduled = false, false
function Core.flush()
Core.dirty = false
updateActive()
if Store.data.autosave then
Core.snapshot()
Store.queue()
end
end
Store.beforeWrite = function()
if Core.dirty then
Core.dirty = false
if Store.data.autosave then
Core.snapshot()
end
end
end
function Core.changed(silent, now)
if silent then
updateActive()
return
end
if now then
Core.flush()
return
end
Core.dirty = true
if Core.flushScheduled then
return
end
Core.flushScheduled = true
task.delay(0.3, function()
Core.flushScheduled = false
if Core.dirty then
Core.flush()
end
end)
end
function Core.record(label, undo)
if Reg.muted then
return
end
local h = Reg.history
local entry = { label = label, undo = undo }
h[#h + 1] = entry
while #h > 20 do
table.remove(h, 1)
end
return entry
end
function Core.undo()
local entry = table.remove(Reg.history)
if not entry then
App.notify(T("Nothing to undo", "Geri alınacak bir şey yok"), "info")
return false
end
Reg.muted = true
local ok, err = pcall(entry.undo)
Reg.muted = false
if not ok then
logWarn("undo: " .. tostring(err))
App.notify(T("Undo failed", "Geri alma başarısız oldu"), "err")
return false
end
App.notify(T("Undone: ", "Geri alındı: ") .. entry.label, "ok")
return true
end
function Core.touch(f)
local rec = Store.data.recent
for i = #rec, 1, -1 do
if rec[i] == f.id then
table.remove(rec, i)
end
end
table.insert(rec, 1, f.id)
while #rec > 8 do
table.remove(rec)
end
Store.queue()
end
local function paintFeature(f)
local on = f.kind == "toggle" and f.state
tween(f.stroke, 0.25, { Color = on and Theme.Accent or Theme.Stroke, Transparency = on and 0.1 or 0.3 })
if f.glow then
tween(f.glow, 0.3, { Color = Theme.Accent, Transparency = on and 0.4 or 1 })
end
tween(f.iconBox, 0.25, { BackgroundColor3 = on and blendColor(Theme.Accent, Theme.Field, 0.78) or Theme.Field })
tween(f.title, 0.25, { TextColor3 = on and Theme.Accent or Theme.Text })
f.star.Text = f.fav and "{i:star_on|Star}" or "{i:star|Dim}"
f.star.TextColor3 = f.fav and Theme.Star or Theme.Dim
if f.expandBtn then
f.expandBtn.Text = f.expanded and "{i:down|Accent}" or "{i:down|Sub}"
tween(f.expandBtn, 0.3, { Rotation = f.expanded and 180 or 0 }, Enum.EasingStyle.Back)
end
if f.kind == "group" and f.ctrlLabel then
f.ctrlLabel.Text = "{i:down|Sub}"
tween(f.ctrlLabel, 0.3, { Rotation = f.expanded and 180 or 0 }, Enum.EasingStyle.Back)
end
if f.switch then
f.switch.set(on, true, true)
end
f.optHolder.Visible = f.expanded and f.rowCount > 0
if App.refreshPins then
App.refreshPins()
end
if App.refreshCounts then
App.refreshCounts()
end
end
Reg.paint = paintFeature
local function ensureExpand(f)
if f.kind == "group" or f.expandBtn then
return
end
f.expandBtn = Make.button({
Name = "Expand",
Size = UDim2.fromOffset(26, 26),
BackgroundTransparency = 1,
Text = "{i:down|Sub}",
TextSize = 14,
TextColor3 = Theme.Sub,
AutoButtonColor = false,
ZIndex = 3,
ripple = false,
}, f.head)
track(f.expandBtn.MouseButton1Click:Connect(function()
f.toggleExpand()
end))
f.layoutHead()
end
function Reg.addHotkeyRow(f)
ensureExpand(f)
f.keyCtl = Controls.keyRow(f.optHolder, {
name = T("Hotkey", "Kısayol"),
value = f.key or "Unknown",
default = "Unknown",
onChange = function(name)
f.key = name ~= "Unknown" and name or nil
Store.data.keys[f.id] = f.key or ""
Store.queue()
App.notify(T("Hotkey: ", "Kısayol: ") .. (f.key or "-") .. "  ·  " .. f.name, "info")
end,
})
f.keyCtl.row.LayoutOrder = 10000
f.rowCount = f.rowCount + 1
paintFeature(f)
end
function Reg.run(id)
local f = Reg.byId[id]
if not f then
return
end
if f.kind == "toggle" then
f.set(not f.state)
else
Core.touch(f)
guard(f.name, f.run, nil, f)
end
end
function Reg.addFeature(def)
if Reg.byId[def.id] then
logWarn("duplicate feature id: " .. tostring(def.id))
return Reg.byId[def.id]
end
if def.moves and App.wrapMove then
App.wrapMove(def)
end
local f = {
id = def.id,
name = def.name,
cat = def.cat or "tool",
kind = def.kind or "toggle",
icon = ICON_DEFS[def.icon] and def.icon or "tool",
desc = def.desc or "",
keywords = def.keywords or "",
run = def.run,
state = false,
expanded = false,
options = {},
rowCount = 0,
fav = Store.data.fav[def.id] == true,
hidden = def.hidden == true,
index = #Reg.list + 1,
}
local saved = Store.data.keys[def.id]
if saved ~= nil then
f.key = saved ~= "" and saved or nil
else
f.key = def.key
end
f.defaultKey = def.key
f.search = fold(f.name .. " " .. f.desc .. " " .. (def.keywords or ""))
Reg.list[f.index] = f
Reg.byId[f.id] = f
Session.refresh(#Reg.list, nil)
local card = New("Frame", {
Name = f.id,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BorderSizePixel = 0,
ClipsDescendants = true,
}, Home.list)
Theme.bind(card, "BackgroundColor3", "Card")
Alpha.bind(card, 0.5)
Corner(card, 14)
f.stroke = Stroke(card, Theme.Stroke, 1, 0.3)
f.glow = Neon.add(Stroke(card, Theme.Accent, 4, 1))
List(card, 0)
f.card = card
local head = Make.frame({ Name = "Head", Size = UDim2.new(1, 0, 0, Reg.CARD_HEAD_H), LayoutOrder = 1 }, card)
f.head = head
local hit = Make.hit(head, 1)
local cardScale = New("UIScale", { Scale = 1 }, card)
hit.MouseButton1Down:Connect(function()
tween(cardScale, 0.1, { Scale = 0.982 }, Enum.EasingStyle.Quad)
end)
hit.MouseButton1Up:Connect(function()
tween(cardScale, 0.34, { Scale = 1 }, Enum.EasingStyle.Back)
end)
f.iconBox = New("Frame", {
Name = "IconBox",
Size = UDim2.fromOffset(32, 32),
Position = UDim2.fromOffset(8, 8),
BorderSizePixel = 0,
}, head)
Theme.bind(f.iconBox, "BackgroundColor3", "Field")
Corner(f.iconBox, 9)
local glyph = Make.badge(f.iconBox, f.icon, 22)
glyph.AnchorPoint = Vector2.new(0.5, 0.5)
glyph.Position = UDim2.fromScale(0.5, 0.5)
f.title = Make.label({
Name = "Title",
Text = f.name,
Position = UDim2.fromOffset(48, 8),
Size = UDim2.new(1, -150, 0, 16),
Font = Enum.Font.GothamBold,
TextSize = 13,
TextColor3 = Theme.Text,
}, head)
f.descLabel = Make.label({
Name = "Desc",
Text = f.desc,
Position = UDim2.fromOffset(48, 27),
Size = UDim2.new(1, -150, 0, 14),
TextSize = 11,
TextColor3 = Theme.Sub,
}, head)
Theme.bind(f.descLabel, "TextColor3", "Sub")
f.star = Make.button({
Name = "Favorite",
Size = UDim2.fromOffset(26, 26),
BackgroundTransparency = 1,
Text = "{i:star|Dim}",
TextSize = 16,
TextColor3 = Theme.Dim,
AutoButtonColor = false,
ZIndex = 3,
ripple = false,
}, head)
f.ctrlW, f.ctrlH = 38, 22
if f.kind == "toggle" then
f.switch = Controls.switch(head, { w = 38, h = 22, value = false, interactive = false })
f.ctrlFrame = f.switch.frame
else
f.ctrlW, f.ctrlH = 26, 26
local glyphText = "{i:next}"
if f.kind == "button" then
glyphText = "{i:play}"
elseif f.kind == "group" then
glyphText = "{i:down|Sub}"
end
f.ctrlLabel = Make.label({
Name = "Arrow",
Text = glyphText,
Size = UDim2.fromOffset(26, 26),
TextXAlignment = Enum.TextXAlignment.Center,
TextSize = f.kind == "menu" and 20 or 13,
Font = Enum.Font.GothamBold,
TextColor3 = f.kind == "group" and Theme.Sub or Theme.Accent,
TextTruncate = Enum.TextTruncate.None,
}, head)
Theme.bind(f.ctrlLabel, "TextColor3", f.kind == "group" and "Sub" or "Accent")
f.ctrlFrame = f.ctrlLabel
end
function f.layoutHead()
local x = 8
f.ctrlFrame.Position = UDim2.new(1, -(x + f.ctrlW), 0.5, -f.ctrlH / 2)
x = x + f.ctrlW + 4
if f.expandBtn then
f.expandBtn.Position = UDim2.new(1, -(x + 26), 0.5, -13)
x = x + 28
end
f.star.Position = UDim2.new(1, -(x + 26), 0.5, -13)
x = x + 32
f.title.Size = UDim2.new(1, -(48 + x), 0, 16)
f.descLabel.Size = UDim2.new(1, -(48 + x), 0, 14)
end
f.optHolder = New("Frame", {
Name = "Options",
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BorderSizePixel = 0,
Visible = false,
LayoutOrder = 2,
}, card)
Theme.bind(f.optHolder, "BackgroundColor3", "Field")
List(f.optHolder, 2)
Pad(f.optHolder, 4, 4, 4, 6)
function f.toggleExpand()
if f.rowCount == 0 then
return
end
f.expanded = not f.expanded
paintFeature(f)
end
function f.set(state, silent)
if f.kind ~= "toggle" then
return
end
state = state and true or false
if f.state == state then
return
end
local prev = f.state
f.state = state
paintFeature(f)
if not silent then
if state and f.card then
Fx.pulse(f.card, 10)
end
App.logEvent("feat", f.name .. ": " .. (state and T("on", "açık") or T("off", "kapalı")))
Core.record(f.name .. ": " .. (state and T("on", "açık") or T("off", "kapalı")), function()
f.set(prev)
end)
if state then
Core.touch(f)
end
end
Core.changed(silent, true)
if f.run then
local ok, err = pcall(f.run, state, f)
if not ok then
logWarn(f.name .. ": " .. tostring(err))
App.notify(f.name .. ": " .. tostring(err), "err")
if state then
f.state = false
paintFeature(f)
Core.changed(true)
if not silent and not Reg.muted then
table.remove(Reg.history)
end
end
end
end
end
track(hit.MouseButton1Click:Connect(function()
if f.kind == "toggle" then
f.set(not f.state)
elseif f.kind == "group" then
f.toggleExpand()
else
Core.touch(f)
guard(f.name, f.run, nil, f)
end
end))
track(hit.MouseEnter:Connect(function()
tween(card, 0.12, { BackgroundColor3 = blendColor(Theme.Card, Color3.new(1, 1, 1), 0.05) })
end))
track(hit.MouseLeave:Connect(function()
tween(card, 0.12, { BackgroundColor3 = Theme.Card })
tween(cardScale, 0.3, { Scale = 1 }, Enum.EasingStyle.Back)
end))
track(f.star.MouseButton1Click:Connect(function()
f.fav = not f.fav
Store.data.fav[f.id] = f.fav or nil
Store.queue()
paintFeature(f)
Reg.relayout(false)
App.notify(
(f.fav and T("Added to favorites: ", "Favoriye eklendi: ") or T("Removed from favorites: ", "Favoriden çıkarıldı: "))
.. f.name,
"info"
)
end))
f.layoutHead()
if (f.kind == "toggle" or f.kind == "button" or f.kind == "menu") and not App.isMobile then
Reg.addHotkeyRow(f)
end
paintFeature(f)
return f
end
track(UserInputService.InputBegan:Connect(function(input, processed)
if processed or keyCapture or not input.KeyCode or not Store.data.hotkeys then
return
end
if os.clock() - (Controls.lastBindAt or -1) < 0.25 then
return
end
local name = input.KeyCode.Name
if name == Store.data.keyWindow or UserInputService:GetFocusedTextBox() then
return
end
for _, f in ipairs(Reg.list) do
if f.key == name then
if f.kind == "toggle" then
f.set(not f.state)
else
Core.touch(f)
guard(f.name, f.run, nil, f)
end
return
end
end
end))
Loader.step(3, Loader.text("Preparing pages...", "Sayfalar hazırlanıyor..."))
-- ─── SETTING ROWS AND HOME PAGE ───
-- Options marked adv = true go behind one "Advanced (n)" row at the bottom of the card, closed by default.
-- The settings still work and are still saved; they are only folded away so the card stays short.
function Reg.advRow(f, row, isOption)
ensureExpand(f)
if not f.advBtn then
f.advRows, f.advN, f.advOpen = {}, 0, false
local btn, brow = Controls.buttonRow(f.optHolder, "{i:down}" .. T("Advanced", "Gelişmiş"), function()
f.advOpen = not f.advOpen
f.advPaint()
end)
brow.LayoutOrder = 5000
f.advBtn = btn
f.rowCount = f.rowCount + 1
function f.advPaint()
btn.Text = (f.advOpen and "{i:up}" or "{i:down}") .. T("Advanced", "Gelişmiş") .. "  (" .. f.advN .. ")"
for _, r in ipairs(f.advRows) do
r.Visible = f.advOpen
end
end
end
f.advRows[#f.advRows + 1] = row
row.LayoutOrder = 5000 + #f.advRows
if isOption then
f.advN = f.advN + 1
end
f.advPaint()
end
function Reg.addOption(f, def)
ensureExpand(f)
local o = {
id = def.id,
name = def.name,
kind = def.kind or "number",
parent = f,
onChange = def.onChange,
}
local function commit(v, silent)
local prev = o.value
o.value = v
if not silent and v ~= prev then
local h = Reg.history
local last = h[#h]
local now = os.clock()
if not Reg.muted and last and last.opt == o and now - last.at < 1.2 then
last.at = now
else
local entry = Core.record(f.name .. " · " .. o.name, function()
o.set(prev)
end)
if entry then
entry.opt = o
entry.at = now
end
end
end
if o.onChange then
guard(f.name .. " ▸ " .. o.name, o.onChange, v, o)
end
if not silent then
Core.changed()
end
end
local function fromUi(v)
commit(v, false)
end
local holder = f.optHolder
if o.kind == "number" then
o.default = def.default or def.min or 0
o.ctl = Controls.numberRow(holder, {
name = def.name,
min = def.min,
max = def.max,
step = def.step,
slider = def.slider,
default = o.default,
value = o.default,
onChange = fromUi,
})
elseif o.kind == "bool" then
o.default = def.default == true
o.ctl = Controls.boolRow(holder, { name = def.name, value = o.default, onChange = fromUi })
elseif o.kind == "choice" then
local choices = def.choices or { { "none", nil, "-" } }
o.default = def.default or choices[1][1]
o.ctl = Controls.choiceRow(holder, {
name = def.name,
choices = choices,
default = o.default,
value = o.default,
onChange = fromUi,
})
else
o.kind = "text"
o.default = def.default or ""
o.ctl = Controls.textRow(holder, {
name = def.name,
value = o.default,
placeholder = def.placeholder,
onChange = fromUi,
})
end
if def.adv then
Reg.advRow(f, o.ctl.row, true)
else
o.ctl.row.LayoutOrder = f.rowCount + 1
f.rowCount = f.rowCount + 1
end
f.options[#f.options + 1] = o
Reg.opts[#Reg.opts + 1] = o
function o.set(v, silent)
o.ctl.set(v, true)
commit(o.ctl.get(), silent == true)
end
function o.get()
return o.value
end
function o.data()
if o.ctl.data then
return o.ctl.data()
end
return o.value
end
commit(o.default, true)
paintFeature(f)
return o
end
-- ─── Home page: search, filter chips, feature list ───
do
local searchBar = New("Frame", {
Name = "SearchBar",
Size = UDim2.new(1, -16, 0, 32),
Position = UDim2.fromOffset(8, 6),
BorderSizePixel = 0,
}, Home.frame)
Theme.bind(searchBar, "BackgroundColor3", "Field")
Corner(searchBar, 9)
local searchStroke = Stroke(searchBar, Theme.Stroke, 1, 0.2)
local searchIcon = Make.icon(searchBar, "search", 14)
searchIcon.Position = UDim2.fromOffset(9, 9)
local SearchBox = Make.input({
Name = "Search",
Size = UDim2.new(1, -66, 1, 0),
Position = UDim2.fromOffset(32, 0),
BackgroundTransparency = 1,
PlaceholderText = T("Search features...", "Özellik ara..."),
TextSize = 12,
}, searchBar)
local SearchClear = Make.button({
Name = "Clear",
Size = UDim2.fromOffset(26, 26),
Position = UDim2.new(1, -30, 0.5, -13),
BackgroundTransparency = 1,
Text = "{i:close}",
TextSize = 12,
TextColor3 = Theme.Sub,
AutoButtonColor = false,
Visible = false,
ripple = false,
}, searchBar)
Theme.bind(SearchClear, "TextColor3", "Sub")
local function paintSearch(focused)
searchStroke.Color = focused and Theme.Accent or Theme.Stroke
end
track(SearchBox.Focused:Connect(function()
paintSearch(true)
end))
track(SearchBox.FocusLost:Connect(function()
paintSearch(false)
end))
Theme.listen(function()
if not alive(searchBar) then
return false
end
paintSearch(SearchBox:IsFocused())
return true
end)
local RAIL_W = 78
-- The category rail is a framed panel of its own: icon, name and a count on every chip
local chipBar = New("ScrollingFrame", {
Name = "Chips",
Size = UDim2.new(0, RAIL_W - 4, 1, -50),
Position = UDim2.fromOffset(4, 46),
BorderSizePixel = 0,
ScrollBarThickness = 0,
ScrollingDirection = Enum.ScrollingDirection.Y,
CanvasSize = UDim2.new(0, 0, 0, 0),
AutomaticCanvasSize = Enum.AutomaticSize.Y,
Active = true,
}, Home.frame)
Theme.bind(chipBar, "BackgroundColor3", "Field")
Alpha.bind(chipBar, 0.3)
Corner(chipBar, 12)
Theme.bind(Stroke(chipBar, Theme.Stroke, 1, 0.35), "Color", "Stroke")
List(chipBar, 4, false, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Top)
Pad(chipBar, 6, 6, 6, 6)
Home.list = Pages.scroll(Home.frame, {
Name = "FeatureList",
Position = UDim2.fromOffset(RAIL_W + 6, 44),
Size = UDim2.new(1, -(RAIL_W + 6), 1, -44),
})
Home.emptyLabel = Make.label({
Name = "Empty",
Size = UDim2.new(1, 0, 0, 56),
Text = "",
TextSize = 12,
TextColor3 = Theme.Sub,
TextXAlignment = Enum.TextXAlignment.Center,
TextWrapped = true,
TextTruncate = Enum.TextTruncate.None,
LayoutOrder = 900000,
Visible = false,
}, Home.list)
Theme.bind(Home.emptyLabel, "TextColor3", "Sub")
local function makeHeader(group, text, iconName)
local lbl = Make.label({
Name = "Header",
Text = text,
Size = UDim2.new(1, 0, 0, 18),
Font = Enum.Font.GothamBold,
TextSize = 10,
TextColor3 = Theme.Sub,
LayoutOrder = group * 1000,
Visible = false,
}, Home.list)
local hIcon = Make.icon(lbl, iconName or "tool", 14)
hIcon.Position = UDim2.fromOffset(2, 2)
return Theme.bind(lbl, "TextColor3", "Accent")
end
Reg.headers[0] = makeHeader(0, "      " .. T("FAVORITES", "FAVORİLER"), "star")
for i, c in ipairs(Reg.cats) do
Reg.headers[i] = makeHeader(i, "      " .. upperText(c.name, Store.data.lang == "tr"), c.icon)
end
Home.chips = {}
local views = {
{ id = "fav", name = T("Favorites", "Favori") },
{ id = "recent", name = T("Recent", "Son kullanılan") },
{ id = "active", name = T("Active", "Aktif") },
{ id = "all", name = T("All", "Tümü") },
}
for _, c in ipairs(Reg.cats) do
views[#views + 1] = { id = c.id, name = c.name, icon = c.icon }
end
local chipPops = {}
local chipNames, chipParts = {}, {}
local CHIP_ICON = { fav = "star", recent = "clock", active = "power", all = "sort", profiles = "save" }
local function makeChip(id, text, order, iconName)
-- The slot holds the chip and the selection bar side by side, so the bar can never sit on the text
local slot = New("Frame", {
Name = "Slot_" .. id,
LayoutOrder = order,
Size = UDim2.new(1, 0, 0, 46),
BackgroundTransparency = 1,
}, chipBar)
local chip = New("TextButton", {
Name = "Chip_" .. id,
Size = UDim2.fromScale(1, 1),
AutoButtonColor = false,
BorderSizePixel = 0,
Text = "",
BackgroundTransparency = 1,
BackgroundColor3 = Theme.Card,
}, slot)
Corner(chip, 10)
local edge = Stroke(chip, Theme.Accent, 1, 1)
Theme.bind(edge, "Color", "Accent")
local iconSub = Make.icon(chip, iconName or "dot", 16, "Sub")
local iconAcc = Make.icon(chip, iconName or "dot", 16, "Accent")
for _, ic in ipairs({ iconSub, iconAcc }) do
ic.AnchorPoint = Vector2.new(0.5, 0)
ic.Position = UDim2.new(0.5, 0, 0, 6)
end
iconAcc.Visible = false
local nameLbl = Make.label({
Size = UDim2.new(1, -6, 0, 12),
Position = UDim2.fromOffset(3, 26),
Text = text,
Font = Enum.Font.GothamBold,
TextSize = 9,
TextXAlignment = Enum.TextXAlignment.Center,
TextTruncate = Enum.TextTruncate.AtEnd,
TextColor3 = Theme.Sub,
}, chip)
local countLbl = Make.label({
Size = UDim2.fromOffset(24, 10),
Position = UDim2.new(1, -26, 0, 3),
Text = "",
Font = Enum.Font.GothamBold,
TextSize = 8,
TextXAlignment = Enum.TextXAlignment.Right,
TextColor3 = Theme.Dim,
}, chip)
local bar = New("Frame", {
Name = "Bar",
Size = UDim2.fromOffset(3, 22),
Position = UDim2.new(0, -5, 0.5, -11),
BorderSizePixel = 0,
BackgroundTransparency = 1,
ZIndex = 3,
}, slot)
Corner(bar, 2)
Theme.bind(bar, "BackgroundColor3", "Accent")
Home.chips[id] = chip
Home.bars = Home.bars or {}
Home.bars[id] = bar
chipNames[id] = text
chipParts[id] = { chip = chip, edge = edge, bar = bar, iconSub = iconSub, iconAcc = iconAcc, name = nameLbl, count = countLbl }
chipPops[id] = New("UIScale", { Scale = 1 }, chip)
track(chip.MouseEnter:Connect(function()
if Reg.view ~= id then
tween(chip, 0.15, { BackgroundTransparency = 0.7 })
end
end))
track(chip.MouseLeave:Connect(function()
if Reg.view ~= id then
tween(chip, 0.2, { BackgroundTransparency = 1 })
end
end))
return chip
end
local function countFor(id)
local n = 0
for _, f in ipairs(Reg.list) do
local hit
if id == "fav" then
hit = f.fav == true
elseif id == "recent" then
hit = table.find(Store.data.recent or {}, f.id) ~= nil
elseif id == "active" then
hit = f.kind == "toggle" and f.state == true
elseif id == "all" then
hit = true
else
hit = f.cat == id
end
if hit and not f.hidden then
n = n + 1
end
end
return n
end
local function countChips()
for id, parts in pairs(chipParts) do
if id ~= "profiles" then
parts.count.Text = tostring(countFor(id))
end
end
end
App.refreshCounts = countChips
local function paintChips()
countChips()
for id, parts in pairs(chipParts) do
local selected = Reg.view == id
tween(parts.chip, 0.18, {
BackgroundTransparency = selected and 0 or 1,
BackgroundColor3 = selected and blendColor(Theme.Accent, Theme.Field, 0.8) or Theme.Card,
})
tween(parts.edge, 0.18, { Transparency = selected and 0.4 or 1 })
tween(parts.bar, 0.18, { BackgroundTransparency = selected and 0 or 1 })
tween(parts.name, 0.18, { TextColor3 = selected and Theme.Accent or Theme.Sub })
tween(parts.count, 0.18, { TextColor3 = selected and Theme.Accent or Theme.Dim })
parts.iconAcc.Visible = selected
parts.iconSub.Visible = not selected
end
end
for i, v in ipairs(views) do
local chip = makeChip(v.id, v.name, i, v.icon or CHIP_ICON[v.id])
track(chip.MouseButton1Click:Connect(function()
Reg.view = v.id
paintChips()
Reg.relayout(true)
local pop = chipPops[v.id]
if pop then
pop.Scale = 0.9
tween(pop, 0.34, { Scale = 1 }, Enum.EasingStyle.Back)
end
Home.list.Position = UDim2.fromOffset(RAIL_W + 6, 52)
tween(Home.list, 0.26, { Position = UDim2.fromOffset(RAIL_W + 6, 44) }, Enum.EasingStyle.Quint)
end))
end
local profilesChip = makeChip("profiles", T("Profiles", "Profiller"), 100, CHIP_ICON.profiles)
track(profilesChip.MouseButton1Click:Connect(function()
Pages.open("profiles")
end))
local function matchesAll(hay, query)
for word in string.gmatch(query, "%S+") do
if not contains(hay, word) then
return false
end
end
return true
end
Home.rows = {}
Home.layoutSig = nil
local WIDE_MIN = 460
local layoutRetry = nil
local function focusedBoxInList()
local box = UserInputService:GetFocusedTextBox()
if box and box:IsDescendantOf(Home.list) then
return box
end
return nil
end
local function layoutColumns()
local wide = Home.list.AbsoluteSize.X >= WIDE_MIN
local visible = {}
for _, f in ipairs(Reg.list) do
if f.card.Visible then
visible[#visible + 1] = f.card
end
end
table.sort(visible, function(a, b)
return a.LayoutOrder < b.LayoutOrder
end)
local names = {}
for i, c in ipairs(visible) do
names[i] = c.Name .. "@" .. c.LayoutOrder
end
local sig = (wide and "wide" or "narrow") .. "|" .. table.concat(names, ",")
if sig == Home.layoutSig then
return
end
local box = focusedBoxInList()
if box then
if not layoutRetry then
layoutRetry = box.FocusLost:Connect(function()
if layoutRetry then
layoutRetry:Disconnect()
layoutRetry = nil
end
task.defer(layoutColumns)
end)
end
return
end
Home.layoutSig = sig
for _, f in ipairs(Reg.list) do
f.card.Parent = Home.list
f.card.Size = UDim2.new(1, 0, 0, 0)
end
for _, row in ipairs(Home.rows) do
pcall(function()
row:Destroy()
end)
end
Home.rows = {}
if not wide then
return
end
local pending = nil
local function flush()
if not pending then
return
end
local row = New("Frame", {
Name = "Row",
BackgroundTransparency = 1,
BorderSizePixel = 0,
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
LayoutOrder = pending.order,
}, Home.list)
List(row, 8, true)
for _, c in ipairs(pending.cards) do
c.Parent = row
c.Size = UDim2.new(0.5, -4, 0, 0)
end
Home.rows[#Home.rows + 1] = row
pending = nil
end
for _, c in ipairs(visible) do
local group = math.floor(c.LayoutOrder / 1000)
if pending and pending.group ~= group then
flush()
end
if not pending then
pending = { group = group, order = c.LayoutOrder, cards = {} }
end
pending.cards[#pending.cards + 1] = c
if #pending.cards == 2 then
flush()
end
end
flush()
end
local relayoutToken = 0
track(Home.list:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
relayoutToken = relayoutToken + 1
local mine = relayoutToken
task.delay(0.15, function()
if mine == relayoutToken then
Reg.relayout(false)
end
end)
end))
function Reg.relayout(resetScroll)
local q, view = Reg.query, Reg.view
local searching = q ~= ""
local grouped = searching or view == "all"
local recentRank = {}
for i, id in ipairs(Store.data.recent) do
recentRank[id] = i
end
local used, shown = {}, 0
for _, f in ipairs(Reg.list) do
local inView
if grouped then
inView = true
elseif view == "fav" then
inView = f.fav
elseif view == "active" then
inView = f.kind == "toggle" and f.state
elseif view == "recent" then
inView = recentRank[f.id] ~= nil
else
inView = f.cat == view
end
local show = inView and not f.hidden and (not searching or matchesAll(f.search, q))
local group = 1
local order = f.index
if grouped then
group = f.fav and 0 or (Reg.catIndex[f.cat] or #Reg.cats)
elseif view == "recent" then
order = recentRank[f.id] or f.index
end
f.card.Visible = show and true or false
f.card.LayoutOrder = group * 1000 + order
if show then
used[group] = true
shown = shown + 1
end
end
for g, hdr in pairs(Reg.headers) do
hdr.Visible = grouped and used[g] == true
end
Home.emptyLabel.Visible = shown == 0
if searching then
Home.emptyLabel.Text = T("No results found.", "Sonuç bulunamadı.")
elseif view == "fav" then
Home.emptyLabel.Text = T("No favorites yet.\nTap the star on a feature.", "Henüz favori yok.\nBir özelliğin yanındaki yıldıza dokun.")
elseif view == "recent" then
Home.emptyLabel.Text = T("Nothing used recently.", "Son zamanlarda kullanılan yok.")
elseif view == "active" then
Home.emptyLabel.Text = T("No active features.", "Açık özellik yok.")
else
Home.emptyLabel.Text = T("No results found.", "Sonuç bulunamadı.")
end
layoutColumns()
if resetScroll then
Home.list.CanvasPosition = Vector2.new(0, 0)
end
end
track(SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
Reg.query = fold(trim(SearchBox.Text))
SearchClear.Visible = SearchBox.Text ~= ""
Reg.relayout(true)
end))
track(SearchClear.MouseButton1Click:Connect(function()
SearchBox.Text = ""
end))
Theme.listen(function()
if Theme.rainbowTick then
-- Rainbow tick: only recolor what is on screen, without the full repaint (tweens, counts, pins)
for id, parts in pairs(chipParts) do
if Reg.view == id then
parts.chip.BackgroundColor3 = blendColor(Theme.Accent, Theme.Field, 0.8)
parts.name.TextColor3 = Theme.Accent
parts.count.TextColor3 = Theme.Accent
end
end
for _, f in ipairs(Reg.list) do
if f.kind == "toggle" and f.state and f.stroke and App.isShown(f.stroke) then
f.stroke.Color = Theme.Accent
if f.glow then
f.glow.Color = Theme.Accent
end
f.iconBox.BackgroundColor3 = blendColor(Theme.Accent, Theme.Field, 0.78)
f.title.TextColor3 = Theme.Accent
elseif f.stroke and App.isShown(f.stroke) then
f.stroke.Color = Theme.Stroke
end
end
return true
end
paintChips()
for _, f in ipairs(Reg.list) do
Reg.paint(f)
end
return true
end)
paintChips()
Reg.relayout(false)
end
-- ─── PROFILES (slots, share codes, undo, disable all) ───
-- ─── PROFILE PAGE (opened from the N logo): who is running the script, where, and for how long ───
do
local page = Pages.create("about", T("Profile", "Profil"))
local sc = Pages.scroll(page.body)
local card = New("Frame", { Name = "Identity", Size = UDim2.new(1, 0, 0, 88), BorderSizePixel = 0, LayoutOrder = 1 }, sc)
Theme.bind(card, "BackgroundColor3", "Card")
Corner(card, 12)
Theme.bind(Stroke(card, Theme.Accent, 1, 0.5), "Color", "Accent")
local avatar = New("ImageLabel", {
Position = UDim2.fromOffset(12, 12),
Size = UDim2.fromOffset(64, 64),
BackgroundColor3 = Theme.Field,
BorderSizePixel = 0,
Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", lp.UserId),
}, card)
Theme.bind(avatar, "BackgroundColor3", "Field")
New("UICorner", { CornerRadius = UDim.new(1, 0) }, avatar)
Theme.bind(Stroke(avatar, Theme.Accent, 2, 0), "Color", "Accent")
local nameLabel = Make.label({
Text = lp.DisplayName,
Position = UDim2.fromOffset(88, 14),
Size = UDim2.new(1, -100, 0, 22),
Font = Enum.Font.GothamBold,
TextSize = 16,
}, card)
caption({ Text = "@" .. lp.Name, Position = UDim2.fromOffset(88, 38), Size = UDim2.new(1, -100, 0, 16), TextSize = 11 }, card)
caption({ Text = "ID  " .. tostring(lp.UserId), Position = UDim2.fromOffset(88, 56), Size = UDim2.new(1, -100, 0, 16), TextSize = 10 }, card)
Pages.title(sc, T("  SCRIPT AND SESSION", "  SCRIPT VE OTURUM"), 2)
local gInfo = Pages.group(sc, 3)
local function infoRow(label)
local r = Make.frame({ Size = UDim2.new(1, 0, 0, 20) }, gInfo)
caption({ Text = label, Size = UDim2.new(0.42, 0, 1, 0), Position = UDim2.fromOffset(6, 0) }, r)
local v = Make.label({
Size = UDim2.new(0.58, -12, 1, 0),
Position = UDim2.new(0.42, 6, 0, 0),
Font = Enum.Font.GothamBold,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Right,
Text = "",
}, r)
Theme.bind(v, "TextColor3", "Text")
return v
end
local vVersion = infoRow(T("Version", "Sürüm"))
local vExec = infoRow(T("Executor", "Çalıştırıcı"))
local vPlat = infoRow(T("Platform", "Platform"))
local vAge = infoRow(T("Account age", "Hesap yaşı"))
local vGame = infoRow(T("Game", "Oyun"))
local vPlace = infoRow("Place ID")
local vPlayers = infoRow(T("Players", "Oyuncular"))
local vPing = infoRow("Ping")
local vActive = infoRow(T("Active features", "Açık özellik"))
local vUptime = infoRow(T("Session time", "Oturum süresi"))
vVersion.Text = VERSION
vExec.Text = tostring(Caps.executor or "unknown")
vPlat.Text = tostring(Caps.platform)
vAge.Text = string.format(T("%d days", "%d gün"), lp.AccountAge)
vPlace.Text = tostring(game.PlaceId)
vGame.Text = "..."
task.spawn(function()
local ok, info = pcall(function()
return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId)
end)
if alive(vGame) then
vGame.Text = ok and info and info.Name or tostring(game.PlaceId)
end
end)
local function refresh()
vPlayers.Text = string.format("%d / %d", #Players:GetPlayers(), Players.MaxPlayers)
local pingMs = nil
pcall(function()
pingMs = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)
end)
vPing.Text = pingMs and (pingMs .. " ms") or "-"
vActive.Text = tostring(Session.activeToggles or 0)
vUptime.Text = Session.uptime()
end
local loop = newLoop(T("Profile page", "Profil sayfası"))
loop.start(1, function()
if alive(card) and page.frame.Visible then
refresh()
end
end)
page.onShow = refresh
Pages.title(sc, T("  COPY", "  KOPYALA"), 4)
local gCopy = Pages.group(sc, 5)
local function copied(ok)
App.notify(ok and T("Copied", "Kopyalandı") or T("Clipboard is not supported here", "Bu ortamda pano desteklenmiyor"), ok and "ok" or "warn")
end
Controls.buttonRow(gCopy, T("Copy username", "Kullanıcı adını kopyala"), function()
copied(copyText(lp.Name))
end)
Controls.buttonRow(gCopy, T("Copy user ID", "Kullanıcı ID'sini kopyala"), function()
copied(copyText(tostring(lp.UserId)))
end)
Controls.buttonRow(gCopy, T("Copy server ID", "Sunucu ID'sini kopyala"), function()
copied(copyText(tostring(game.JobId)))
end)
Controls.buttonRow(gCopy, T("Copy diagnostics", "Tanılama bilgisini kopyala"), function()
App.copyDiagnostics()
end, "accent")
function App.openProfile()
Pages.open("about")
end
end
local Profile = { slotLabels = {} }
local function copyMap(t)
local out = {}
for k, v in pairs(t) do
out[k] = v
end
return out
end
local function payload()
Core.snapshot()
return {
v = DATA_VERSION,
state = copyMap(Store.data.state),
values = copyMap(Store.data.values),
fav = copyMap(Store.data.fav),
}
end
local function countOn()
local n = 0
for _, f in ipairs(Reg.list) do
if f.kind == "toggle" and f.state then
n = n + 1
end
end
return n
end
function Core.applyPayload(p)
if type(p) ~= "table" or type(p.state) ~= "table" or type(p.values) ~= "table" then
App.notify(T("This profile is not valid", "Bu profil geçerli değil"), "err")
return false
end
local before = payload()
local fav = {}
if type(p.fav) == "table" then
for k, v in pairs(p.fav) do
if v == true then
fav[k] = true
end
end
end
Store.data.fav = fav
for _, f in ipairs(Reg.list) do
f.fav = fav[f.id] == true
Reg.paint(f)
end
for _, o in ipairs(Reg.opts) do
local v = p.values[o.id]
if v == nil then
v = o.default
end
o.set(v, true)
end
for _, f in ipairs(Reg.list) do
if f.kind == "toggle" then
f.set(p.state[f.id] == true, true)
end
end
Reg.relayout(false)
Core.record(T("profile", "profil"), function()
Core.applyPayload(before)
end)
Core.changed()
return true
end
function Core.saveProfile()
Core.snapshot()
if not Caps.files then
App.notify(T("This environment does not support saving files (session only)", "Bu ortam dosya kaydını desteklemiyor (sadece bu oturum)"), "err")
return
end
if Store.write() then
App.notify(T("Settings saved permanently", "Ayarlar kalıcı olarak kaydedildi"), "ok")
else
App.notify(T("Saving failed", "Kayıt başarısız oldu"), "err")
end
end
function Core.disableAll(silent)
local n = 0
for _, f in ipairs(Reg.list) do
if f.kind == "toggle" and f.state then
f.set(false, silent == true)
n = n + 1
end
end
if App.stopRecorder then
App.stopRecorder()
end
if App.stopClicker then
App.stopClicker()
end
if n > 0 then
App.notify(string.format(T("%d features turned off", "%d özellik kapatıldı"), n), "ok")
else
App.notify(T("No features are active", "Açık özellik yok"), "info")
end
end
function Profile.paintSlots()
for i = 1, 3 do
local slot = Store.data.profiles[i]
local label = Profile.slotLabels[i]
if label then
if type(slot) == "table" and slot.used == true then
local on = math.floor(tonumber(slot.on) or 0)
label.Text = string.format(T("Slot %d  ·  %d features on", "Slot %d  ·  %d özellik açık"), i, on)
else
label.Text = string.format(T("Slot %d  ·  empty", "Slot %d  ·  boş"), i)
end
end
end
end
function Profile.save(i)
local p = payload()
p.used = true
p.on = countOn()
Store.data.profiles[i] = p
Store.queue()
Profile.paintSlots()
App.notify(string.format(T("Slot %d saved", "%d. slot kaydedildi"), i), "ok")
end
function Profile.load(i)
local slot = Store.data.profiles[i]
if type(slot) ~= "table" or slot.used ~= true then
App.notify(T("This slot is empty", "Bu slot boş"), "warn")
return
end
if Core.applyPayload(slot) then
App.notify(string.format(T("Slot %d loaded", "%d. slot yüklendi"), i), "ok")
end
end
function Profile.clear(i)
Store.data.profiles[i] = {}
Store.queue()
Profile.paintSlots()
App.notify(string.format(T("Slot %d cleared", "%d. slot temizlendi"), i), "ok")
end
function Profile.exportCode()
local p = payload()
local ok, json = pcall(function()
return HttpService:JSONEncode({ v = p.v, state = p.state, values = p.values, fav = p.fav })
end)
if not ok then
App.notify(T("Could not build the code", "Kod oluşturulamadı"), "err")
return
end
if copyText(json) then
App.notify(T("Profile code copied", "Profil kodu kopyalandı"), "ok")
else
App.notify(T("Clipboard is not supported here", "Bu ortamda pano desteklenmiyor"), "warn")
end
end
function Profile.importCode(text)
local raw = trim(text)
if raw == "" then
App.notify(T("Paste a profile code first", "Önce bir profil kodu yapıştır"), "warn")
return
end
local ok, data = pcall(function()
return HttpService:JSONDecode(raw)
end)
if not ok or type(data) ~= "table" then
App.notify(T("This code is not valid", "Bu kod geçerli değil"), "err")
return
end
if Core.applyPayload(data) then
App.notify(T("Profile code applied", "Profil kodu uygulandı"), "ok")
end
end
do
local page = Pages.create("profiles", T("Profiles", "Profiller"))
local sc = Pages.scroll(page.body)
page.onShow = function()
Profile.paintSlots()
end
Pages.title(sc, T("  SLOTS", "  SLOTLAR"), 1)
local gSlots = Pages.group(sc, 2)
for i = 1, 3 do
local row = Make.frame({ Name = "Slot" .. i, Size = UDim2.new(1, 0, 0, 58), LayoutOrder = i }, gSlots)
Profile.slotLabels[i] = caption({
Text = "",
Size = UDim2.new(1, -12, 0, 16),
Position = UDim2.fromOffset(6, 2),
}, row)
local bSave = Make.button({
Name = "Save",
Size = UDim2.new(1 / 3, -8, 0, 26),
Position = UDim2.new(0, 6, 0, 26),
Text = T("Save", "Kaydet"),
TextSize = 11,
}, row)
Corner(bSave, 7)
local bLoad = Make.button({
Name = "Load",
Size = UDim2.new(1 / 3, -8, 0, 26),
Position = UDim2.new(1 / 3, 2, 0, 26),
Text = T("Load", "Yükle"),
TextSize = 11,
}, row)
Corner(bLoad, 7)
local bClear = Make.button({
Name = "Clear",
Size = UDim2.new(1 / 3, -8, 0, 26),
Position = UDim2.new(2 / 3, -2, 0, 26),
Text = T("Clear", "Temizle"),
TextSize = 11,
}, row)
Corner(bClear, 7)
track(bSave.MouseButton1Click:Connect(function()
Profile.save(i)
end))
track(bLoad.MouseButton1Click:Connect(function()
Profile.load(i)
end))
Pages.armed(bClear, T("Clear slot", "Slotu temizle"), function()
Profile.clear(i)
end)
end
Pages.title(sc, T("  SHARE CODE", "  PAYLAŞIM KODU"), 3)
local gCode = Pages.group(sc, 4)
Controls.buttonRow(gCode, T("Copy profile code", "Profil kodunu kopyala"), Profile.exportCode, "accent")
Profile.codeBox = Controls.textRow(gCode, {
name = T("Paste code", "Kodu yapıştır"),
value = "",
placeholder = T("profile code", "profil kodu"),
})
Controls.buttonRow(gCode, T("Load pasted code", "Yapıştırılan kodu yükle"), function()
Profile.importCode(Profile.codeBox.get())
end)
Pages.title(sc, T("  HISTORY", "  GEÇMİŞ"), 5)
local gHist = Pages.group(sc, 6)
Controls.buttonRow(gHist, T("Undo last change", "Son değişikliği geri al"), function()
Core.undo()
end)
Controls.buttonRow(gHist, T("Turn off all features", "Tüm özellikleri kapat"), function()
Core.disableAll()
end, "danger")
Profile.paintSlots()
end
-- ─── SETTINGS PAGE ───
local Settings = { ui = {}, colors = {} }
local function shortcutText()
local parts = {}
for _, f in ipairs(Reg.list) do
if f.key and f.key ~= "" then
parts[#parts + 1] = f.key .. " " .. f.name
end
end
if #parts == 0 then
return T("No hotkeys yet. Set one with the Hotkey row on a feature card.", "Henüz kısayol yok. Bir özellik kartındaki Kısayol satırından ayarla.")
end
return table.concat(parts, "  ·  ")
end
function Settings.refresh()
local ui = Settings.ui
if not ui.alpha then
return
end
ui.alpha.set(round(Store.data.alpha * 100, 0), true)
ui.scale.set(round(Store.data.scale * 100, 0), true)
ui.autosave.set(Store.data.autosave, true)
ui.autoload.set(Store.data.autoload, true)
ui.hotkeys.set(Store.data.hotkeys, true)
ui.lang.set(Store.data.lang, true)
if ui.corner then
ui.corner.set(Store.data.cornerStyle or "soft", true)
end
if ui.neon then
ui.neon.set(Store.data.neon ~= false, true)
end
if ui.rainbow then
ui.rainbow.set(Store.data.custom.rainbow ~= false, true)
ui.rainbowSpeed.set(Store.data.custom.rainbowSpeed or 100, true)
ui.neonLevel.set(Store.data.custom.neonLevel or 100, true)
end
if ui.anim then
ui.anim.set(Store.data.animations ~= false, true)
end
ui.notify.set(Store.data.notifyLevel, true)
ui.windowKey.set(Store.data.keyWindow, true)
ui.keys.Text = shortcutText()
for key, wheel in pairs(Settings.colors) do
wheel.set(readRgb(Store.data.custom and Store.data.custom[key], COLOR_DEFAULTS[key]), true)
end
if Settings.paintSwatches then
Settings.paintSwatches()
end
Profile.paintSlots()
end
do
Loader.step(4, Loader.text("Settings and profiles...", "Ayarlar ve profiller..."))
local page = Pages.create("settings", T("Settings", "Ayarlar"))
local sc = Pages.scroll(page.body)
local ui = Settings.ui
do
local function liveApplier(apply, interval)
local last, pending, scheduled = 0, nil, false
local function flush()
scheduled = false
if pending ~= nil then
local v = pending
pending = nil
last = os.clock()
guard("Live apply", apply, v)
end
end
return function(value, immediate)
pending = value
if immediate then
flush()
return
end
local wait = interval - (os.clock() - last)
if wait <= 0 then
flush()
elseif not scheduled then
scheduled = true
task.delay(wait, flush)
end
end
end
local fullToken = 0
local applyTheme = liveApplier(function()
-- Live step: recolor only what is on screen; a full pass follows once the changes stop
Theme.apply(false, true)
fullToken = fullToken + 1
local mine = fullToken
task.delay(0.5, function()
if mine == fullToken then
Theme.apply(false, false, true)
end
end)
end, 0.14)
local applyAlpha = liveApplier(function(v)
Alpha.set(v)
end, 0.1)
local applyScale = liveApplier(function(v)
winScale.Scale = v
fitWindow()
if Win.Visible then
keepWindowOnScreen()
end
Store.queue()
end, 0.3)
local sideOpen = false
local backdrop = New("TextButton", {
Name = "SideBackdrop",
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Text = "",
AutoButtonColor = false,
Visible = false,
ZIndex = 40,
}, PageHost)
local drawer = New("Frame", {
Name = "SideMenu",
AnchorPoint = Vector2.new(1, 0),
Size = UDim2.new(0.86, 0, 1, 0),
Position = UDim2.new(0, 0, 0, 0),
BorderSizePixel = 0,
Visible = false,
Active = true,
ClipsDescendants = true,
ZIndex = 41,
}, PageHost)
New("UISizeConstraint", { MinSize = Vector2.new(210, 0), MaxSize = Vector2.new(300, 4000) }, drawer)
Theme.bind(drawer, "BackgroundColor3", "Header")
Theme.bind(Stroke(drawer, Theme.Stroke, 1, 0.2), "Color", "Stroke")
local function sideWidth()
local scale = math.max(winScale.Scale, 0.05)
return clamp(PageHost.AbsoluteSize.X / scale * 0.86, 210, 300)
end
local function setSide(open)
if sideOpen == open then
return
end
sideOpen = open
if open then
backdrop.Visible = true
drawer.Visible = true
tween(backdrop, 0.2, { BackgroundTransparency = 0.45 })
tween(drawer, 0.3, { Position = UDim2.new(0, sideWidth(), 0, 0) }, Enum.EasingStyle.Quint)
else
tween(backdrop, 0.2, { BackgroundTransparency = 1 })
tween(drawer, 0.24, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Quint)
task.delay(0.3, function()
if not sideOpen and alive(drawer) then
drawer.Visible = false
backdrop.Visible = false
end
end)
end
end
App.closeSide = function()
setSide(false)
end
track(PageHost:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
if sideOpen then
drawer.Position = UDim2.new(0, sideWidth(), 0, 0)
end
end))
track(backdrop.MouseButton1Click:Connect(function()
setSide(false)
end))
local bar = Make.frame({ Size = UDim2.new(1, 0, 0, 40) }, drawer)
Make.label({
Text = T("{i:chams}Interface", "{i:chams}Arayüz"),
Font = Enum.Font.GothamBold,
TextSize = 14,
Size = UDim2.new(1, -52, 1, 0),
Position = UDim2.fromOffset(12, 0),
}, bar)
local closeBtn = Make.button({
Text = "{i:close}",
TextSize = 13,
Size = UDim2.fromOffset(30, 26),
Position = UDim2.new(1, -38, 0, 7),
}, bar)
Corner(closeBtn, 6)
track(closeBtn.MouseButton1Click:Connect(function()
setSide(false)
end))
local TAB_DEFS = {
{ "layout", T("Layout", "Düzen") },
{ "colors", T("Colors", "Renkler") },
{ "effects", T("Effects", "Efektler") },
}
local tabRow = Make.frame({ Size = UDim2.new(1, -16, 0, 28), Position = UDim2.fromOffset(8, 42) }, drawer)
List(tabRow, 4, true)
local tabs, bodies, activeTab = {}, {}, "layout"
local DARK = Color3.fromRGB(10, 12, 20)
local function paintTabs()
for id, btn in pairs(tabs) do
local on = id == activeTab
btn.BackgroundColor3 = on and Theme.Accent or Theme.Card
btn.TextColor3 = on and DARK or Theme.Text
end
end
local function selectTab(id)
activeTab = id
for key, body in pairs(bodies) do
body.Visible = key == id
end
paintTabs()
end
for i, def in ipairs(TAB_DEFS) do
local btn = Make.button({
Text = def[2],
TextSize = 11,
Size = UDim2.new(1 / 3, -3, 1, 0),
LayoutOrder = i,
}, tabRow)
Corner(btn, 6)
tabs[def[1]] = btn
bodies[def[1]] = Make.frame({
Size = UDim2.new(1, 0, 1, -76),
Position = UDim2.fromOffset(0, 76),
Visible = false,
}, drawer)
track(btn.MouseButton1Click:Connect(function()
selectTab(def[1])
end))
end
Theme.listen(function()
if not alive(drawer) then
return false
end
paintTabs()
return true
end, drawer)
local scLayout = Pages.scroll(bodies.layout)
local gLayout = Pages.group(scLayout, 1)
local langChoices = {}
for _, code in ipairs(LANG_ORDER) do
langChoices[#langChoices + 1] = { code, nil, LANG_NAMES[code] }
end
ui.lang = Controls.choiceRow(gLayout, {
name = T("Language", "Dil"),
choices = langChoices,
value = Store.data.lang,
onChange = function(id)
Store.data.lang = id
Store.queue()
App.notify(T("Saved. Run the script again to apply the language.", "Kaydedildi. Dili uygulamak için scripti tekrar çalıştır."), "ok")
end,
})
Controls.buttonRow(gLayout, T("Show setup guide on next start", "Kurulum rehberini sonraki açılışta göster"), function()
Store.data.setupDone = false
Store.data.guideSeen = false
Store.queue()
App.notify(T("The setup guide will show on the next start", "Kurulum rehberi sonraki açılışta görünecek"), "ok")
end)
ui.scale = Controls.numberRow(gLayout, {
name = T("Interface size %", "Arayüz boyutu %"),
min = 70,
max = 140,
step = 5,
default = 100,
value = round(Store.data.scale * 100, 0),
onChange = function(v)
Store.data.scale = v / 100
applyScale(v / 100)
end,
onRelease = function(v)
Store.data.scale = v / 100
applyScale(v / 100, true)
end,
})
ui.alpha = Controls.numberRow(gLayout, {
name = T("Transparency %", "Saydamlık %"),
min = 0,
max = 60,
step = 1,
default = 5,
value = round(Store.data.alpha * 100, 0),
onChange = function(v)
applyAlpha(v / 100)
end,
onRelease = function(v)
applyAlpha(v / 100, true)
end,
})
ui.corner = Controls.choiceRow(gLayout, {
name = T("Corners", "Köşeler"),
choices = {
{ "square", nil, T("Square", "Kare") },
{ "soft", nil, T("Soft", "Yumuşak") },
},
value = Store.data.cornerStyle or "soft",
default = "soft",
onChange = function(id)
Store.data.cornerStyle = id
Store.data.cornerChosen = true
Theme.corners.set(id == "soft")
Store.queue()
end,
})
local scColors = Pages.scroll(bodies.colors)
local gColors = Pages.group(scColors, 1)
local function colorWheelRow(key, title)
Settings.colors[key] = Controls.colorWheel(gColors, {
name = title,
value = readRgb(Store.data.custom and Store.data.custom[key], COLOR_DEFAULTS[key]),
default = COLOR_DEFAULTS[key],
onChange = function(rgb, final)
Store.data.custom = Store.data.custom or {}
Store.data.custom[key] = { rgb[1], rgb[2], rgb[3] }
if key == "accent" and Store.data.custom.rainbow ~= false then
Store.data.custom.rainbow = false
if ui.rainbow then
ui.rainbow.set(false, true)
end
end
applyTheme(true, final == true)
if final then
Store.queue()
end
end,
})
end
ui.rainbow = Controls.boolRow(gColors, {
name = T("Rainbow interface", "Gökkuşağı arayüz"),
value = Store.data.custom.rainbow ~= false,
onChange = function(v)
Store.data.custom.rainbow = v == true
Theme.apply(false)
Store.queue()
end,
})
ui.rainbowSpeed = Controls.numberRow(gColors, {
name = T("Rainbow speed %", "Gökkuşağı hızı %"),
min = 20,
max = 300,
step = 10,
default = 100,
value = Store.data.custom.rainbowSpeed or 100,
onChange = function(v)
Store.data.custom.rainbowSpeed = v
end,
onRelease = function(v)
Store.data.custom.rainbowSpeed = v
Store.queue()
end,
})
Controls.infoRow(scColors, T("Picking an accent color turns the rainbow off.", "Vurgu rengi seçmek gökkuşağını kapatır."))
colorWheelRow("accent", T("Accent color", "Vurgu rengi"))
colorWheelRow("bg", T("Background color", "Arka plan rengi"))
local scFx = Pages.scroll(bodies.effects)
local gFx = Pages.group(scFx, 1)
ui.neon = Controls.boolRow(gFx, {
name = T("Neon edges", "Neon kenarlar"),
value = Store.data.neon ~= false,
onChange = function(v)
Store.data.neon = v == true
Store.queue()
end,
})
ui.neonLevel = Controls.numberRow(gFx, {
name = T("Neon strength %", "Neon parlaklığı %"),
min = 0,
max = 100,
step = 5,
default = 100,
value = Store.data.custom.neonLevel or 100,
onChange = function(v)
Store.data.custom.neonLevel = v
Neon.setLevel(v / 100)
end,
onRelease = function(v)
Store.data.custom.neonLevel = v
Neon.setLevel(v / 100)
Store.queue()
end,
})
ui.anim = Controls.boolRow(gFx, {
name = T("Animations", "Animasyonlar"),
value = Store.data.animations ~= false,
onChange = function(v)
Store.data.animations = v == true
MOTION_SPEED = v and 0.55 or 0.001
Store.queue()
end,
})
Controls.infoRow(scFx, T("Animations off makes every slide and fade instant. It helps on slow devices.", "Animasyonlar kapalıyken geçişler anında olur. Yavaş cihazlarda işe yarar."))
Controls.buttonRow(scFx, T("{i:refresh}Reset appearance", "{i:refresh}Görünümü sıfırla"), function()
local custom = Store.data.custom
custom.accent = { COLOR_DEFAULTS.accent[1], COLOR_DEFAULTS.accent[2], COLOR_DEFAULTS.accent[3] }
custom.bg = { COLOR_DEFAULTS.bg[1], COLOR_DEFAULTS.bg[2], COLOR_DEFAULTS.bg[3] }
custom.rainbow, custom.rainbowSpeed, custom.neonLevel = true, 100, 100
Neon.setLevel(1)
Store.data.alpha = 0.05
Store.data.scale = 1
Store.data.neon = true
Store.data.animations = true
Store.data.cornerStyle = "soft"
Store.data.cornerChosen = false
MOTION_SPEED = 0.55
Theme.corners.set(true)
Theme.apply(false)
Alpha.set(0.05)
winScale.Scale = 1
fitWindow()
if Win.Visible then
keepWindowOnScreen()
end
Settings.refresh()
Store.queue()
App.notify(T("Appearance reset", "Görünüm sıfırlandı"), "ok")
end)
selectTab("layout")
Controls.buttonRow(sc, T("{i:chams}Interface settings", "{i:chams}Arayüz ayarları"), function()
selectTab(activeTab)
setSide(true)
end, "accent")
end
Controls.buttonRow(sc, T("{i:espcfg}Customize", "{i:espcfg}Özelleştir"), function()
Pages.open("customize")
end, "accent")
Pages.title(sc, T("  TELEPORT", "  IŞINLANMA"), 1)
App.settingsTpGroup = Pages.group(sc, 2)
Controls.boolRow(App.settingsTpGroup, {
name = T("Smooth teleport", "Yumuşak ışınlanma"),
value = Store.data.tp.smooth,
onChange = function(v)
Store.data.tp.smooth = v
Store.queue()
end,
})
Controls.choiceRow(App.settingsTpGroup, {
name = T("Method", "Yöntem"),
choices = {
{ "walk", nil, T("Walk there", "Yürüyerek") },
{ "glide", nil, T("Glide there", "Kayarak") },
},
value = Store.data.tp.method,
default = "walk",
onChange = function(id)
Store.data.tp.method = id
Store.queue()
end,
})
Controls.numberRow(App.settingsTpGroup, {
name = T("Speed (studs/s)", "Hız (stud/sn)"),
min = 10,
max = 300,
step = 10,
value = Store.data.tp.speed,
default = 60,
onChange = function(v)
Store.data.tp.speed = v
Store.queue()
end,
})
Controls.infoRow(sc, T("Smooth teleport takes a little time, so the anti-cheat refuses it less often. It applies to every teleport feature.", "Yumuşak ışınlanma biraz zaman alır, böylece anti-cheat reddetme ihtimali azalır. Tüm ışınlanma özellikleri için geçerlidir."))
Pages.title(sc, T("  NOTIFICATIONS", "  BİLDİRİMLER"), 3)
local gNotify = Pages.group(sc, 4)
ui.notify = Controls.choiceRow(gNotify, {
name = T("Show", "Göster"),
choices = {
{ "all", nil, T("Everything", "Her şey") },
{ "errors", nil, T("Errors only", "Sadece hatalar") },
},
value = Store.data.notifyLevel,
onChange = function(id)
Store.data.notifyLevel = id
Store.queue()
end,
})
Controls.boolRow(gNotify, {
name = T("Sounds", "Sesler"),
value = Store.data.soundOn,
onChange = function(v)
Store.data.soundOn = v
Store.queue()
end,
})
Controls.numberRow(gNotify, {
name = T("Volume", "Ses seviyesi"),
min = 0,
max = 1,
step = 0.05,
value = Store.data.soundVolume,
default = 0.5,
onChange = function(v)
Store.data.soundVolume = v
Store.queue()
end,
})
Controls.choiceRow(gNotify, {
name = T("Play sounds for", "Sesleri çal"),
choices = {
{ "all", nil, T("Every notification", "Tüm bildirimler") },
{ "errors", nil, T("Errors only", "Sadece hatalar") },
},
value = Store.data.soundLevel,
default = "all",
onChange = function(id)
Store.data.soundLevel = id
Store.queue()
end,
})
Controls.boolRow(gNotify, {
name = T("Button click sound", "Tıklama sesi"),
value = Store.data.soundClicks,
onChange = function(v)
Store.data.soundClicks = v
Store.queue()
end,
})
Controls.buttonRow(gNotify, T("{i:sound}Play test sound", "{i:sound}Test sesi çal"), function()
App.sound.play("ok", true)
end)
local logBox = Make.frame({
Name = "Log",
Size = UDim2.new(1, 0, 0, 176),
BackgroundTransparency = 0,
ClipsDescendants = true,
}, gNotify)
Corner(logBox, 8)
Theme.bind(logBox, "BackgroundColor3", "Field")
local logList = Make.scroll({
Name = "LogList",
Size = UDim2.new(1, -8, 1, -8),
Position = UDim2.fromOffset(4, 4),
ScrollBarThickness = 3,
}, logBox)
List(logList, 4)
Pad(logList, 6, 2, 6, 4)
local logQueued = false
local function paintLog()
logQueued = false
if not alive(logList) then
return
end
for _, child in ipairs(logList:GetChildren()) do
if child:IsA("GuiObject") then
child:Destroy()
end
end
if #App.history == 0 then
caption({
Text = T("No notifications yet", "Henüz bildirim yok"),
Size = UDim2.new(1, 0, 0, 40),
TextXAlignment = Enum.TextXAlignment.Center,
}, logList)
return
end
for i, rec in ipairs(App.history) do
local key = TOAST_KEY[rec.kind] or "Sub"
local line = Make.text({
Name = "Entry",
LayoutOrder = i,
Size = UDim2.new(1, 0, 0, 0),
TextSize = 11,
TextColor3 = Theme[key],
Text = "{i:" .. (TOAST_ICON[rec.kind] or "dot") .. "|" .. (TOAST_KEY[rec.kind] or "Accent") .. "}" .. rec.at .. "  " .. rec.text,
}, logList)
Theme.bind(line, "TextColor3", key)
end
end
App.onHistory = function()
if logQueued then
return
end
logQueued = true
task.delay(0.15, function()
if Pages.current == "settings" then
paintLog()
else
logQueued = false
end
end)
end
Controls.buttonRow(gNotify, T("Clear log", "Günlüğü temizle"), function()
table.clear(App.history)
paintLog()
end)
local shortTitle = Pages.title(sc, T("  SHORTCUTS", "  KISAYOLLAR"), 5)
local gKeys = Pages.group(sc, 6)
if App.isMobile then
gKeys.Visible = false
if shortTitle then
shortTitle.Visible = false
end
end
ui.hotkeys = Controls.boolRow(gKeys, {
name = T("Keyboard shortcuts (PC)", "Klavye kısayolları (PC)"),
value = Store.data.hotkeys,
onChange = function(v)
Store.data.hotkeys = v
Store.queue()
end,
})
ui.windowKey = Controls.keyRow(gKeys, {
name = T("Window key", "Pencere tuşu"),
value = Store.data.keyWindow,
default = "RightShift",
onChange = function(name)
if name == "Unknown" then
name = "RightShift"
end
Store.data.keyWindow = name
Store.queue()
end,
})
ui.keys = Controls.infoRow(gKeys, shortcutText())
Pages.title(sc, T("  SAVING", "  KAYIT"), 7)
local gSave = Pages.group(sc, 8)
Controls.infoRow(gSave, Caps.files and (T("Permanent saving on", "Kalıcı kayıt aktif") .. "  ·  " .. Store.file)
or T("Permanent saving is not available here (session only)", "Kalıcı kayıt bu ortamda yok (ayarlar sadece oturum boyu)"))
ui.autosave = Controls.boolRow(gSave, {
name = T("Auto-save", "Otomatik kaydet"),
value = Store.data.autosave,
onChange = function(v)
Store.data.autosave = v
if v then
Core.changed()
else
Store.queue()
end
end,
})
ui.autoload = Controls.boolRow(gSave, {
name = T("Load automatically on start", "Girişte otomatik yükle"),
value = Store.data.autoload,
onChange = function(v)
Store.data.autoload = v
Store.queue()
end,
})
Controls.buttonRow(gSave, T("Save now", "Şimdi kaydet"), Core.saveProfile, "accent")
Controls.buttonRow(gSave, T("Load saved settings", "Kayıtlı ayarları yükle"), function()
if not Caps.files then
App.notify(T("This environment does not support saving files", "Bu ortam dosya kaydını desteklemiyor"), "err")
return
end
if not Store.read() then
App.notify(T("No saved settings found", "Kayıtlı ayar bulunamadı"), "err")
return
end
Core.applyPayload({ state = Store.data.state, values = Store.data.values, fav = Store.data.fav })
Settings.refresh()
Theme.apply(false)
Alpha.apply()
winScale.Scale = Store.data.scale
App.notify(T("Settings loaded", "Ayarlar yüklendi"), "ok")
end)
Controls.buttonRow(gSave, T("Restore from backup", "Yedekten geri yükle"), function()
guard(T("Restore", "Geri yükle"), function()
local raw = Caps.files and isfile(Store.file .. ".bak") and readfile(Store.file .. ".bak")
if not raw then
error(T("No backup file found", "Yedek dosyası yok"), 0)
end
writefile(Store.file, raw)
App.notify(T("Backup restored. Run the script again to apply it.", "Yedek geri yüklendi. Uygulamak için scripti yeniden çalıştır."), "ok")
end)
end)
Controls.buttonRow(gSave, T("Clear favorites", "Favorileri temizle"), function()
Store.data.fav = {}
for _, f in ipairs(Reg.list) do
f.fav = false
Reg.paint(f)
end
Store.queue()
Reg.relayout(false)
App.notify(T("Favorites cleared", "Favoriler temizlendi"), "ok")
end)
Pages.title(sc, T("  DIAGNOSTICS", "  TANILAMA"), 9)
local gDiag = Pages.group(sc, 10)
Controls.buttonRow(gDiag, T("Open guide", "Rehberi aç"), function()
App.openGuide()
end)
Controls.buttonRow(gDiag, T("Copy diagnostics report", "Tanılama raporunu kopyala"), function()
App.copyDiagnostics()
end)

-- Version history page: the entries come from the notes at the top of this file
do
local CHANGELOG = {
{ "v7.3.9", {
[==[Smoother interface changes: picking a color or dragging the interface size no longer repaints the whole menu each step; hidden pages catch up right after you let go]==],
[==[The feature list re-sorts once after a resize, not on every step of it]==],
[==[Color wheel on phones: the marker now follows the finger exactly (it sat a little above it before)]==],
} },
{ "v7.3.8", {
[==[Corners are soft by default (also for old saves that never picked a style); Reset appearance returns to soft]==],
[==[Footer: the unload button fits its label in every language and no longer overlaps the pin button]==],
[==[Multi Teleport to Parts now follows Smooth teleport (it always jumped); new "Parts" row in Customize > Teleport]==],
[==[Customize: keep facing, land higher, stop momentum, teleport message, target leave/respawn alerts, unload confirmation (7 new settings)]==],
[==[Rainbow interface color by default, with a speed slider (Settings > Colors); picking an accent color turns it off]==],
[==[Neon edges glow much brighter: wider halo, stronger resting light, new Neon strength slider (Effects)]==],
[==[New sounds: soft tick for clicks, rising chime for ok, even pair for warnings, falling pair for errors]==],
[==[Cards with many options now fold the extra ones behind an "Advanced (n)" row: ESP 21 > 7 shown, Server Position 9 > 3, Aimbot and Silent Aim hitbox. Values still save and apply]==],
[==[Feature badges are one emoji each (cards and pinned buttons); no drawn icon or letters are used for features any more]==],
[==[Fixed: rectangles instead of arrows. Card expand arrows, run and menu arrows, Advanced row, update button and the first-run guide no longer use text symbols]==],
[==[Home category rail redesigned: framed panel, icon, name and count on every chip, hover effect; the selection bar no longer runs into the text]==],
[==[Pinned buttons (phones): emoji and name always readable, the active state is a soft tint instead of a bright fill]==],
[==[Pinning a side menu opens a small copy of it next to the button; opening that menu in the main window closes it]==],
[==[Settings > Version history: every version's changes can be read inside the script (one tap per version)]==],
} },
{ "v7.3.7", {
[==[Hitbox expander (Target): bigger hitboxes, size and see-through settings, restored when turned off]==],
[==[Hitbox body parts: center, head, torso, arms, legs, all]==],
[==[Unload: labeled footer button and a Settings button; emoji boxes fixed (text icons by default, emoji optional)]==],
[==[Drawn UI icons replace every emoji: feature cards, buttons, page titles, toasts and the header. They follow the accent color and stay sharp at any size; no images are used]==],
[==[Text can carry an icon: {i:name}Label (internal marker)]==],
[==[Removed the emoji icon-style setting and the emoji filter]==],
} },
{ "v7.3.6", {
[==[Fixed: text boxes in options kicked you out in 2 columns]==],
[==[Merged cards: servers, checkpoints, part target, auto teleport, undo, target status, distance measure]==],
[==[Aimbot and Silent Aim rewritten, [BETA] tag removed]==],
[==[Color wheel for accent and background colors]==],
[==[Interface settings moved to a side menu: layout, colors, effects. New: corner style, animations, reset appearance]==],
[==[Smoother color, size and transparency changes]==],
[==[Less stutter when dragging sliders: reused click sound, save waits for calm, lighter neon, one undo step per drag]==],
[==[Fixed: lag while changing option sliders. The feature is told 15 times a second at most, saving is merged]==],
[==[Framed interface: page bars, inputs, headings, footer and a plate behind pages, so empty areas are never bare]==],
[==[Transparency never touches text; text areas stay solid enough to read on a see-through window]==],
[==[Staged loading screen: six steps with a checklist, bar, percent and tips; steps play even on fast starts]==],
[==[Profile page (tap the N logo): avatar, username, game, server, session; the status card left the home list]==],
[==[Header shows @username under the title]==],
[==[First-start setup guide: language choice and a short tour, shown once (Settings can show it again)]==],
} },
{ "v7.3.5", {
[==[Square corners across the whole interface]==],
} },
{ "v7.3.4", {
[==[One ESP for players and parts, with new options]==],
[==[Use all parts and multi teleport to parts]==],
} },
{ "v7.3.3", {
[==[Fixed "Delete all saved data" failing on settings]==],
} },
{ "v7.3.2", {
[==[Light rings are back on switches, cards, sliders, pins]==],
[==[Switches play a different sound for on and off]==],
} },
{ "v7.3.1", {
[==[Full-screen loading screen in one language (min 4 s)]==],
[==[On-screen clicker button is optional, off by default]==],
[==[Neon knob on sliders, neon switch halo, button hover]==],
[==[Removed the light rings added in v7.3.0]==],
[==[Click sounds on by default for new setups]==],
[==[Fixed a startup error (too many local variables)]==],
} },
{ "v7.3.0", {
[==[Light rings on switches, cards, sliders, pins]==],
[==[Slider glows while dragged and bursts on release]==],
} },
{ "v7.2.9", {
[==[Pinned buttons drag and keep their place]==],
[==[Neon edges with a sliding light (Settings)]==],
} },
{ "v7.2.8", {
[==[Recordings are kept per game]==],
[==[Delete all data clears every module, reports failures]==],
} },
{ "v7.2.7", {
[==[Removed the "tap anywhere on phones" option]==],
} },
{ "v7.2.6", {
[==[Full code audit: logic, leak and layout fixes]==],
[==[Wide list, chips, settings load, phone clicker]==],
} },
{ "v7.2.5", {
[==[Event log page in System: joins, toggles, teleports]==],
[==[Newest first, copy all, tap-twice clear, filters]==],
} },
{ "v7.2.4", {
[==[Part ESP: name and box follow the part outline on screen]==],
} },
{ "v7.2.3", {
[==[Part ESP name tags are unlimited (0 = unlimited)]==],
[==[Highlights go to the nearest 31 parts (engine limit)]==],
} },
{ "v7.2.2", {
[==[Distance measure is a tap tool again: each tap marks a spot]==],
} },
{ "v7.2.1", {
[==[Part target and distance measure open as side pages]==],
[==[Part info page; red line to the selected player]==],
} },
{ "v7.2.0", {
[==[Header: settings, minimize and close on the right]==],
[==[Purple glow at the top, section icons, larger card titles]==],
} },
{ "v7.1.9", {
[==[Selected category: tinted fill and accent bar]==],
} },
{ "v7.1.8", {
[==[Wide window: feature cards sit in two columns]==],
[==[Script status card at the top of the list]==],
} },
{ "v7.1.7", {
[==[Active feature cards get a soft accent glow]==],
[==[Key bindings look like keycaps and follow the theme]==],
} },
{ "v7.1.6", {
[==[Appearance: pick the accent and background color yourself]==],
[==[Faster, snappier animations (one speed setting)]==],
[==[Rounder cards and accent section headers]==],
} },
{ "v7.1.5", {
[==[Layout: categories on the left, feature list on the right]==],
} },
{ "v7.1.4", {
[==[Join by ID: paste a Job ID to join that server (System)]==],
[==[Recent joins with one-tap rejoin]==],
} },
{ "v7.1.3", {
[==[Whitelist: skipped by targeting, teleports and ESP]==],
[==[Target lists page: favourite targets and a whitelist]==],
[==[Recorder: chain takes, cut the start or end of a take]==],
[==[Restore settings from the .bak file (Settings > Saving)]==],
} },
{ "v7.1.2", {
[==[Distance measure: tap two points, see total, horizontal and vertical distance in studs (Visuals, Clear button too) Fixed in v7.1.1]==],
[==[Window settings load on the first read (one read, not two)]==],
[==[Unreadable saves are copied to .bak before replacement]==],
[==[Removed an unused helper]==],
} },
{ "v7.1.0", {
[==[Server position: ghost where the server probably has you (ping-based estimate), pull-back detection, distance warning]==],
[==[Guide covers Recorder, Coordinates and Server position]==],
} },
{ "v7.0.0 and earlier", {
[==[Help guide, Recorder, Freecam wheel and two-finger swipe]==],
[==[Checkpoints: camera spots, freecam preview, bring character]==],
[==[Notification log in Settings, animated transitions]==],
[==[Page-based UI, sliders, favorites, search, category tabs]==],
[==[Languages: English / Türkçe (Settings > Language)]==],
[==[Saves from earlier versions keep working]==],
[==[Re-running the script cleanly closes the previous copy]==],
[==[Shortcut: Right Shift (PC) · Round "N" button (mobile/PC)]==],
} },
}

local cp = Pages.create("changelog", T("{i:history}Version history", "{i:history}Sürüm geçmişi"))
local csc = Pages.scroll(cp.body)
caption({
Text = T("Tap a version to read what changed (notes are in English)", "Değişiklikleri okumak için sürüme dokun (notlar İngilizce)"),
Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 0, TextWrapped = true, TextSize = 10,
}, csc)
for i, ver in ipairs(CHANGELOG) do
local g = Pages.group(csc, i)
local isOpen = i == 1
local head = Make.button({
Size = UDim2.new(1, 0, 0, 28), Text = "", BackgroundColor3 = Theme.Card, TextColor3 = Theme.Text,
Font = Enum.Font.GothamBold, TextSize = 12, LayoutOrder = 0,
}, g)
Corner(head, 7)
Theme.bind(head, "BackgroundColor3", "Card")
Theme.bind(head, "TextColor3", "Accent")
local body = Make.frame({ Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 1 }, g)
List(body, 3)
Pad(body, 2, 4, 6, 4)
for k, line in ipairs(ver[2]) do
Make.label({
Text = "•  " .. line, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
TextSize = 11, LayoutOrder = k,
}, body)
end
local function paint()
head.Text = (isOpen and "-  " or "+  ") .. ver[1]
body.Visible = isOpen
end
paint()
track(head.MouseButton1Click:Connect(function()
isOpen = not isOpen
paint()
end))
end
end
Pages.title(sc, T("  RESET", "  SIFIRLAMA"), 11)
local gReset = Pages.group(sc, 12)
Controls.buttonRow(gReset, T("Version history", "Sürüm geçmişi"), function()
App.openPage("changelog")
end)
local resetBtn = Controls.buttonRow(gReset, T("Reset all features", "Tüm özellikleri sıfırla"), nil)
Pages.armed(resetBtn, T("Everything will be reset", "Hepsi sıfırlanacak"), function()
for _, f in ipairs(Reg.list) do
if f.kind == "toggle" then
f.set(false, true)
end
end
for _, o in ipairs(Reg.opts) do
o.set(o.default, true)
end
if Core.resetTarget then
Core.resetTarget()
end
Core.changed()
App.notify(T("All features reset", "Tüm özellikler sıfırlandı"), "ok")
end)
local unloadBtn = Controls.buttonRow(gReset, T("Unload script", "Scripti kapat (unload)"), nil)
Pages.armed(unloadBtn, T("The script will close", "Script kapanacak"), function()
guard("Unload", function()
if App.unload then
App.unload()
end
end)
end)
local wipeBtn = Controls.buttonRow(gReset, T("Delete all saved data", "Kayıtlı tüm veriyi sil"), nil)
Pages.armed(wipeBtn, T("Saved data will be deleted", "Kayıtlı veri silinecek"), function()
local lang = Store.data.lang
local failed = {}
local function step(name, fn)
local ok, err = pcall(fn)
if not ok then
failed[#failed + 1] = name
logWarn("Wipe " .. name .. ": " .. tostring(err))
end
end
step("settings", function()
Store.reset()
Store.data.lang = lang
Store.data.keyWindow = "RightShift"
Store.data.winW, Store.data.winH = 332, 472
Store.data.recent, Store.data.keys = {}, {}
Store.data.profiles = { {}, {}, {} }
Store.data.notifyLevel = "all"
Store.data.launcher = {}
Reg.history = {}
end)
step("look", function()
Theme.apply(false)
Alpha.apply()
winScale.Scale = Store.data.scale
applyLauncherPosition()
fitWindow()
end)
step("features", function()
for _, f in ipairs(Reg.list) do
f.fav = false
f.key = f.defaultKey
if f.keyCtl then
f.keyCtl.set(f.key or "Unknown", true)
end
Reg.paint(f)
end
Reg.relayout(false)
Settings.refresh()
end)
for _, hook in ipairs(App.wipeHooks) do
step(hook.name, hook.fn)
end
step("save", Store.write)
if #failed == 0 then
App.notify(T("Saved data deleted", "Kayıtlı veri silindi"), "ok")
else
App.notify(T("Some data could not be deleted: ", "Bazı veriler silinemedi: ") .. table.concat(failed, ", "), "err")
end
end)
Pages.title(sc, T("  SYSTEM INFO", "  SİSTEM BİLGİSİ"), 13)
local gInfo = Pages.group(sc, 14)
local function yn(v)
return v and T("yes", "var") or T("no", "yok")
end
local lines = {
T("Executor: ", "Executor: ") .. tostring(Caps.executor),
T("File saving: ", "Dosya kaydı: ") .. yn(Caps.files),
T("HTTP request: ", "HTTP isteği: ") .. yn(Caps.request) .. T("   |   Clipboard: ", "   |   Pano: ") .. yn(Caps.clipboard),
T("Game: ", "Oyun: ") .. tostring(game.PlaceId),
}
for _, line in ipairs(lines) do
caption({
Text = line,
Size = UDim2.new(1, -12, 0, 18),
Position = UDim2.fromOffset(6, 0),
TextSize = 10,
}, gInfo)
end
page.onShow = function()
Settings.refresh()
paintLog()
end
Settings.page = page
end
track(KillBtn.MouseButton1Click:Connect(function()
Core.disableAll(true)
end))
-- ─── GAME HELPERS AND FEATURE UTILITIES ───
local Game = {}
function Game.hrp()
local char = lp.Character
return char and char:FindFirstChild("HumanoidRootPart")
end
function Game.hum()
local char = lp.Character
return char and char:FindFirstChildOfClass("Humanoid")
end
Game.anchorReasons = {}
Game.moveCount = 0
function Game.syncAnchor(root)
root = root or Game.hrp()
if root and root.Parent then
root.Anchored = Game.custom().anchorMode ~= "free" and next(Game.anchorReasons) ~= nil and Game.moveCount == 0
end
end
function Game.wantAnchor(reason, on, root)
Game.anchorReasons[reason] = on and true or nil
Game.syncAnchor(root)
end
function Game.beginMove(root)
Game.moveCount = Game.moveCount + 1
if root and root.Parent then
root.Anchored = false
end
end
function Game.endMove(root)
Game.moveCount = math.max(0, Game.moveCount - 1)
Game.syncAnchor(root)
end
Game.tpToken = 0
function Game.setRootCF(root, cf, instant, kind)
if not root or not root.Parent then
return
end
Game.tpToken = Game.tpToken + 1
local mine = Game.tpToken
local tp = Store.data.tp or {}
local smooth = tp.smooth
local custom = Game.custom()
if kind then
local named = App.events.tpNames[kind]
local label = named and T(named[1], named[2]) or kind
App.logEvent("tp", T("Teleport: ", "Işınlanma: ") .. label)
if custom.tpNotify == true then
App.notify(T("Teleported: ", "Işınlandı: ") .. label, "info")
end
-- Customize > Teleport: named teleports can keep your facing direction and land a little higher
if custom.tpKeepFacing == true then
cf = CFrame.new(cf.Position) * (root.CFrame - root.CFrame.Position)
end
local lift = tonumber(custom.tpLift) or 0
if lift ~= 0 then
cf = cf + Vector3.new(0, lift, 0)
end
end
-- Customize > Teleport: stop sliding or spinning when the teleport ends
local function stopMomentum()
if custom.tpStopMomentum ~= false and root.Parent then
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
end
end
local mode = kind and Game.custom().tpKind[kind] or "default"
if mode == "instant" then
smooth = false
elseif mode == "smooth" then
smooth = true
end
if instant then
smooth = false
end
Game.beginMove(root)
if not smooth then
root.CFrame = cf
Game.endMove(root)
stopMomentum()
return
end
local ok, err = pcall(Game.smoothMove, root, cf, mine, tp)
Game.endMove(root)
stopMomentum()
if not ok then
warn("[NovaHub] smooth teleport: " .. tostring(err))
end
end
function Game.smoothMove(root, cf, mine, tp)
local speed = math.max(10, tonumber(tp.speed) or 60)
local target = cf.Position
if tp.method == "walk" then
local char = root.Parent
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum and hum.Health > 0 then
local finished = false
local conn = hum.MoveToFinished:Connect(function()
finished = true
end)
hum:MoveTo(target)
local timeout = (target - root.Position).Magnitude / speed + 3
local t0 = os.clock()
while not finished and os.clock() - t0 < timeout do
if Game.tpToken ~= mine or not root.Parent or hum.Health <= 0 then
break
end
task.wait(0.1)
end
conn:Disconnect()
if root.Parent and hum.Health > 0 then
hum:MoveTo(root.Position)
end
end
end
if Game.tpToken ~= mine or not root.Parent then
return
end
local startCF = root.CFrame
local dur = math.max(0.12, (cf.Position - root.Position).Magnitude / speed)
local t0 = os.clock()
while Game.tpToken == mine and root.Parent do
local alpha = math.min(1, (os.clock() - t0) / dur)
root.CFrame = startCF:Lerp(cf, alpha)
if alpha >= 1 then
break
end
task.wait()
end
end
function Game.custom()
local c = Store.data.custom
if type(c) ~= "table" then
c = {}
Store.data.custom = c
end
if c.anchorMode ~= "auto" and c.anchorMode ~= "free" then
c.anchorMode = "auto"
end
if type(c.tpKind) ~= "table" then
c.tpKind = {}
end
return c
end
function App.wrapMove(def)
local inner = def.run
if not inner then
return
end
local active = false
def.run = function(state, f)
if state and not active then
active = true
Game.beginMove(Game.hrp())
end
local ok, err = pcall(inner, state, f)
if (not state or not ok) and active then
active = false
Game.endMove(Game.hrp())
end
if not ok then
error(err, 0)
end
end
end
function Game.alive(plr)
local char = plr and plr.Character
if not char then
return nil, nil
end
local hrp = char:FindFirstChild("HumanoidRootPart")
local hum = char:FindFirstChildOfClass("Humanoid")
if hrp and (not hum or hum.Health > 0) then
return hrp, hum
end
return nil, nil
end
function Game.sameTeam(plr)
return lp.Team ~= nil and plr.Team == lp.Team
end
function Game.resetCamera()
local cam = workspace.CurrentCamera
local hum = Game.hum()
if cam and hum then
cam.CameraSubject = hum
end
end
function Game.onCharacter(fn)
if lp.Character then
task.spawn(fn, lp.Character)
end
track(lp.CharacterAdded:Connect(function(char)
task.spawn(fn, char)
end))
end
function Game.backpack()
return lp:FindFirstChildOfClass("Backpack")
end
function Game.removeTool(name)
for _, holder in ipairs({ lp.Character, Game.backpack() }) do
local tool = holder and holder:FindFirstChild(name)
if tool then
tool:Destroy()
end
end
end
function Game.requireCap(ok, message)
if not ok then
error(message, 0)
end
end
function Reg.loopFeature(def, delay, step)
local loop = newLoop(def.name)
local userStop = def.onStop
def.run = function(state)
if state then
loop.start(delay, step)
else
loop.stop()
if userStop then
userStop()
end
end
end
local f = Reg.addFeature(def)
loop.onFail = function()
f.set(false)
end
return f, loop
end
-- ─── UNLOAD AND AUTOLOAD (wired here so re-running and the power button both work) ───
local function unloadAll()
_G.NovaHubCleanup = nil
for _, f in ipairs(Reg.list) do
if f.kind == "toggle" and f.state then
pcall(f.set, false, true)
end
end
for i = #Janitor.fns, 1, -1 do
pcall(Janitor.fns[i])
end
for i = #Janitor.conns, 1, -1 do
pcall(function()
Janitor.conns[i]:Disconnect()
end)
end
table.clear(Janitor.conns)
table.clear(Janitor.fns)
if Gui then
pcall(function()
Gui:Destroy()
end)
end
end
_G.NovaHubCleanup = unloadAll
App.unload = unloadAll
function Core.autoload()
if not (Store.data.autoload and Caps.files) then
return
end
local was = Reg.muted
Reg.muted = true
Core.applyPayload({ state = Store.data.state, values = Store.data.values, fav = Store.data.fav })
Reg.muted = was
end
task.defer(Core.autoload)
-- ─── TARGET SYSTEM (shared by the movement, visual and tool features) ───
local Target = { name = "all", maxDist = 0, skipTeam = false }
local TpCfg = { back = 3, up = 1.5 }
function Target.resolve()
local all = Players:GetPlayers()
if Target.name == "all" then
return all
end
for _, plr in ipairs(all) do
if plr.Name == Target.name then
return { plr }
end
end
local q = fold(Target.name)
for _, plr in ipairs(all) do
if contains(fold(plr.Name), q) or contains(fold(plr.DisplayName), q) then
return { plr }
end
end
return {}
end
function Target.passes(plr, hrp, myHrp)
if plr == lp or App.isWhitelisted(plr) then
return false
end
if Target.skipTeam and Game.sameTeam(plr) then
return false
end
if Target.maxDist > 0 and myHrp and (hrp.Position - myHrp.Position).Magnitude > Target.maxDist then
return false
end
return true
end
function Target.list()
local out = {}
local myHrp = Game.hrp()
for _, plr in ipairs(Target.resolve()) do
local hrp, hum = Game.alive(plr)
if hrp and Target.passes(plr, hrp, myHrp) then
local dist = myHrp and (hrp.Position - myHrp.Position).Magnitude or 0
out[#out + 1] = { plr = plr, hrp = hrp, hum = hum, dist = dist }
end
end
table.sort(out, function(x, y)
return x.dist < y.dist
end)
return out
end
function Target.primary()
return Target.list()[1]
end
function Target.set(name, silent)
Target.name = name
Core.refreshTarget()
if not silent then
App.notify(
name == "all" and T("Target: everyone", "Hedef: herkes") or (T("Target: ", "Hedef: ") .. tostring(name)),
"info"
)
end
end
function Target.teleportNear(hrp)
local myHrp = Game.hrp()
if not myHrp or not hrp then
return false
end
myHrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
Game.setRootCF(myHrp, hrp.CFrame * CFrame.new(0, 0, TpCfg.back) + Vector3.new(0, TpCfg.up, 0), nil, "target")
return true
end
local Spec = { manual = nil, auto = false, lock = false, active = false, loop = newLoop("Spectate") }
function Spec.pick()
if Spec.manual then
return Spec.manual
end
if Spec.auto or Spec.lock then
local t = Target.primary()
return t and t.plr or nil
end
return nil
end
function Spec.step()
local cam = workspace.CurrentCamera
local plr = Spec.pick()
local hum = plr and plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
if not hum then
hum = Game.hum()
end
if cam and hum and cam.CameraSubject ~= hum then
cam.CameraSubject = hum
end
end
function Spec.refresh()
local want = Spec.manual ~= nil or Spec.auto or Spec.lock
if want and not Spec.active then
Spec.active = true
Spec.loop.start(0.1, Spec.step)
elseif not want and Spec.active then
Spec.active = false
Spec.loop.stop()
Game.resetCamera()
end
end
onCleanup(function()
Spec.manual, Spec.auto, Spec.lock = nil, false, false
Spec.refresh()
end)
-- ─── Player list page ───────────────────────────────────────────
do
local page = Pages.create("targets", T("{i:target}Select Target", "{i:target}Hedef Seç"))
local filterText = ""
local rows = {}
local refreshList
local searchBox = Make.input({
Name = "PlayerSearch",
Size = UDim2.new(1, -16, 0, 30),
Position = UDim2.fromOffset(8, 2),
PlaceholderText = T("{i:search}Search players...", "{i:search}Oyuncu ara..."),
TextSize = 12,
}, page.body)
Corner(searchBox, 8)
Pad(searchBox, 10, 0, 10, 0)
Stroke(searchBox, Theme.Stroke, 1, 0.3)
local quick = Make.frame({
Name = "Quick",
Size = UDim2.new(1, -16, 0, 28),
Position = UDim2.fromOffset(8, 36),
}, page.body)
local function quickButton(index, text, onClick)
local b = Make.button({
Size = UDim2.new(1 / 3, -4, 1, 0),
Position = UDim2.new((index - 1) / 3, 2, 0, 0),
Text = text,
TextSize = 11,
ripple = false,
}, quick)
Corner(b, 8)
Stroke(b, Theme.Stroke, 1, 0.4)
track(b.MouseButton1Click:Connect(function()
guard(text, onClick)
end))
return b
end
local list = Pages.scroll(page.body, {
Name = "PlayerList",
Position = UDim2.fromOffset(0, 70),
Size = UDim2.new(1, 0, 1, -70),
})
local emptyLabel = caption({
Name = "Empty",
Size = UDim2.new(1, 0, 0, 40),
TextXAlignment = Enum.TextXAlignment.Center,
TextWrapped = true,
TextSize = 12,
LayoutOrder = 100000,
Visible = false,
}, list)
local function dropRow(plr)
local row = rows[plr]
if not row then
return
end
for _, c in ipairs(row.conns) do
c:Disconnect()
end
row.frame:Destroy()
rows[plr] = nil
end
local function buildRow(plr)
local frame = New("Frame", {
Name = plr.Name,
Size = UDim2.new(1, 0, 0, 44),
BorderSizePixel = 0,
}, list)
Theme.bind(frame, "BackgroundColor3", "Card")
Alpha.bind(frame, 0.5)
Corner(frame, 10)
local stroke = Stroke(frame, Theme.Stroke, 1, 0.3)
local hit = Make.hit(frame, 1)
local avatar = New("ImageLabel", {
Size = UDim2.fromOffset(32, 32),
Position = UDim2.fromOffset(6, 6),
BorderSizePixel = 0,
Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48", plr.UserId),
ZIndex = 2,
}, frame)
Theme.bind(avatar, "BackgroundColor3", "Field")
Corner(avatar, 8)
local nameLabel = Make.label({
Size = UDim2.new(1, -124, 0, 16),
Position = UDim2.fromOffset(44, 6),
Font = Enum.Font.GothamBold,
TextSize = 12,
ZIndex = 2,
}, frame)
local subLabel = caption({
Size = UDim2.new(1, -124, 0, 14),
Position = UDim2.fromOffset(44, 24),
TextSize = 10,
ZIndex = 2,
}, frame)
local tpBtn = Make.button({
Size = UDim2.fromOffset(32, 28),
Position = UDim2.new(1, -74, 0.5, -14),
Text = "TP",
TextSize = 11,
BackgroundColor3 = Theme.Field,
ZIndex = 3,
ripple = false,
}, frame)
Theme.bind(tpBtn, "BackgroundColor3", "Field")
Corner(tpBtn, 8)
local specBtn = Make.button({
Size = UDim2.fromOffset(32, 28),
Position = UDim2.new(1, -38, 0.5, -14),
Text = T("View", "Bak"),
TextSize = 11,
BackgroundColor3 = Theme.Field,
ZIndex = 3,
ripple = false,
}, frame)
Theme.bind(specBtn, "BackgroundColor3", "Field")
Corner(specBtn, 8)
local row = { frame = frame, stroke = stroke, name = nameLabel, sub = subLabel, spec = specBtn, conns = {} }
local function hook(signal, fn)
row.conns[#row.conns + 1] = signal:Connect(fn)
end
hook(hit.MouseButton1Click, function()
Target.set(plr.Name)
refreshList()
end)
hook(tpBtn.MouseButton1Click, function()
local hrp = Game.alive(plr)
if hrp and Target.teleportNear(hrp) then
App.notify(T("Teleported next to ", "") .. plr.Name .. T("", " yanına ışınlandın"), "ok")
else
App.notify(T("Teleport failed: no character", "Işınlanılamadı: karakter yok"), "err")
end
end)
hook(specBtn.MouseButton1Click, function()
if Spec.manual == plr then
Spec.manual = nil
App.notify(T("Spectate stopped", "İzleme kapatıldı"), "info")
else
Spec.manual = plr
App.notify(T("Spectating: ", "İzleniyor: ") .. plr.Name, "ok")
end
Spec.refresh()
refreshList()
end)
rows[plr] = row
return row
end
refreshList = function()
if not alive(list) then
return
end
local myHrp = Game.hrp()
local present, items = {}, {}
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= lp and not App.isWhitelisted(plr) then
present[plr] = true
local hrp = Game.alive(plr)
local dist = (hrp and myHrp) and (hrp.Position - myHrp.Position).Magnitude or math.huge
local match = filterText == ""
or contains(fold(plr.Name), filterText)
or contains(fold(plr.DisplayName), filterText)
items[#items + 1] = { plr = plr, dist = dist, match = match }
end
end
for plr in pairs(rows) do
if not present[plr] then
dropRow(plr)
end
end
table.sort(items, function(x, y)
return x.dist < y.dist
end)
local shown = 0
for i, item in ipairs(items) do
local plr = item.plr
local row = rows[plr] or buildRow(plr)
local selected = Target.name == plr.Name
row.frame.Visible = item.match
row.frame.LayoutOrder = i
if item.match then
shown = shown + 1
end
row.name.Text = plr.Name
row.name.TextColor3 = selected and Theme.Accent or Theme.Text
local sub = plr.DisplayName ~= plr.Name and plr.DisplayName or T("player", "oyuncu")
if item.dist < math.huge then
sub = sub .. "  ·  " .. tostring(math.floor(item.dist + 0.5)) .. " m"
else
sub = sub .. "  ·  " .. T("no character", "karakter yok")
end
row.sub.Text = sub
row.stroke.Color = selected and Theme.Accent or Theme.Stroke
row.stroke.Transparency = selected and 0 or 0.3
row.spec.BackgroundColor3 = Spec.manual == plr and Theme.Accent or Theme.Field
end
emptyLabel.Text = filterText == "" and T("No other players", "Başka oyuncu yok")
or T("No matching players", "Eşleşen oyuncu yok")
emptyLabel.Visible = shown == 0
end
quickButton(1, T("{i:users}Everyone", "{i:users}Herkes"), function()
Target.set("all")
refreshList()
end)
quickButton(2, T("{i:dice}Random", "{i:dice}Rastgele"), function()
local pool = {}
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= lp and plr.Name ~= Target.name and not App.isWhitelisted(plr) then
pool[#pool + 1] = plr
end
end
if #pool == 0 then
App.notify(T("No other player to pick", "Seçilecek başka oyuncu yok"), "err")
return
end
Target.set(pool[math.random(1, #pool)].Name)
refreshList()
end)
quickButton(3, T("{i:pin}Nearest", "{i:pin}En yakın"), function()
local myHrp = Game.hrp()
if not myHrp then
App.notify(T("Character not found", "Karakter bulunamadı"), "err")
return
end
local best, bestDist = nil, math.huge
for _, plr in ipairs(Players:GetPlayers()) do
local hrp = Game.alive(plr)
if hrp and Target.passes(plr, hrp, myHrp) then
local d = (hrp.Position - myHrp.Position).Magnitude
if d < bestDist then
best, bestDist = plr, d
end
end
end
if best then
Target.set(best.Name)
refreshList()
else
App.notify(T("No suitable player (filter?)", "Uygun oyuncu yok (filtre?)"), "err")
end
end)
track(searchBox:GetPropertyChangedSignal("Text"):Connect(function()
filterText = fold(trim(searchBox.Text))
refreshList()
end))
local listLoop = newLoop("Player list")
listLoop.start(1, function()
if Pages.current == "targets" and Win.Visible then
refreshList()
end
end)
track(Players.PlayerAdded:Connect(function()
if Pages.current == "targets" then
task.defer(refreshList)
end
end))
track(Players.PlayerRemoving:Connect(function(plr)
if Target.name == plr.Name then
Target.set("all", true)
App.notify(T("Target left the game, now targeting everyone", "Hedef oyundan çıktı, artık herkes hedef"), "warn")
end
if Spec.manual == plr then
Spec.manual = nil
Spec.refresh()
end
dropRow(plr)
end))
page.onShow = refreshList
Core.refreshTargetList = refreshList
refreshList()
end
-- ─── Target lists: favourite targets and a whitelist that is never targeted ───
do
local page = Pages.create("targetlists", T("{i:target}Target lists", "{i:target}Hedef listeleri"))
local sc = Pages.scroll(page.body)
local function addName(list, name)
name = trim(name or "")
if name == "" then
error(T("Type a username first", "Önce bir kullanıcı adı yaz"), 0)
end
for _, n in ipairs(list) do
if string.lower(n) == string.lower(name) then
return
end
end
list[#list + 1] = name
Store.queue()
end
local function removeName(list, name)
for i, n in ipairs(list) do
if n == name then
table.remove(list, i)
break
end
end
Store.queue()
end
local function rebuild(holder, list, withSelect)
for _, child in ipairs(holder:GetChildren()) do
if child:IsA("GuiObject") then
child:Destroy()
end
end
if #list == 0 then
caption({ Text = T("Empty", "Boş"), Size = UDim2.new(1, -12, 0, 24), TextSize = 11 }, holder)
return
end
for i, name in ipairs(list) do
local row = New("Frame", { LayoutOrder = i, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, holder)
caption({
Text = tostring(name),
Size = UDim2.new(1, -96, 1, 0),
Position = UDim2.fromOffset(4, 0),
TextSize = 12,
}, row)
if withSelect then
local sel = Make.button({
Size = UDim2.fromOffset(56, 26),
Position = UDim2.new(1, -96, 0, 2),
Text = T("Select", "Seç"),
TextSize = 11,
ripple = false,
}, row)
Corner(sel, 7)
sel.MouseButton1Click:Connect(function()
guard(T("Target", "Hedef"), function()
for _, plr in ipairs(Players:GetPlayers()) do
if string.lower(plr.Name) == string.lower(name) then
return Target.set(plr.Name)
end
end
error(T("Player is not in the game", "Oyuncu oyunda değil"), 0)
end)
end)
end
local del = Make.button({
Size = UDim2.fromOffset(30, 26),
Position = UDim2.new(1, -34, 0, 2),
Text = "{i:close}",
TextSize = 12,
ripple = false,
}, row)
Corner(del, 7)
del.MouseButton1Click:Connect(function()
removeName(list, name)
rebuild(holder, list, withSelect)
end)
end
end
local function section(order, title, getList, withSelect)
Pages.title(sc, title, order)
local g = Pages.group(sc, order + 1)
local holder = Pages.group(sc, order + 2)
local field = New("Frame", { LayoutOrder = 0, Size = UDim2.new(1, -8, 0, 28), BorderSizePixel = 0 }, g)
Theme.bind(field, "BackgroundColor3", "Field")
Corner(field, 7)
local box = Make.input({
Size = UDim2.new(1, -14, 1, 0),
Position = UDim2.fromOffset(7, 0),
BackgroundTransparency = 1,
PlaceholderText = T("Username", "Kullanıcı adı"),
TextSize = 12,
}, field)
Controls.buttonRow(g, T("+  Add name", "+  İsim ekle"), function()
guard(T("Add", "Ekle"), function()
addName(getList(), box.Text)
box.Text = ""
rebuild(holder, getList(), withSelect)
end)
end)
Controls.buttonRow(g, T("{i:star_on|Star}Add the selected target", "{i:star_on|Star}Seçili hedefi ekle"), function()
guard(T("Add", "Ekle"), function()
if Target.name == "all" then
error(T("Select a target first", "Önce bir hedef seç"), 0)
end
addName(getList(), Target.name)
rebuild(holder, getList(), withSelect)
end)
end)
rebuild(holder, getList(), withSelect)
return holder
end
local favHolder = section(1, T("  FAVORITE TARGETS", "  FAVORİ HEDEFLER"), function()
return Store.data.favTargets
end, true)
local whiteHolder = section(5, T("  WHITELIST (never targeted)", "  BEYAZ LİSTE (asla hedeflenmez)"), function()
return Store.data.whitelist
end, false)
page.onShow = function()
rebuild(favHolder, Store.data.favTargets, true)
rebuild(whiteHolder, Store.data.whitelist, false)
end
end
Reg.addFeature({
id = "target_lists",
name = T("Target lists", "Hedef listeleri"),
cat = "target",
kind = "menu",
icon = "target",
desc = T("Favorite targets and a whitelist that is never targeted", "Favori hedefler ve asla hedeflenmeyen beyaz liste"),
keywords = "favori beyaz liste whitelist favorite hedef liste",
run = function()
Pages.open("targetlists")
end,
})
-- ─── Target info: everything the client can see about the selected target ───
do
local TI = { deaths = 0, deathsFor = nil, wasAlive = nil, friend = {}, rows = {}, thumbFor = nil }
local page = Pages.create("targetinfo", T("{i:target}Target info", "{i:target}Hedef bilgisi"))
local sc = Pages.scroll(page.body)
local function currentPlayer()
if Target.name == "all" then
return nil
end
local plr = Players:FindFirstChild(Target.name)
if plr == lp then
return nil
end
return plr
end
local function friendLabel(status)
if status == Enum.FriendStatus.Friend then
return T("Yes", "Evet")
elseif status == Enum.FriendStatus.NotFriend then
return T("No", "Hayır")
elseif status == Enum.FriendStatus.FriendRequestSent then
return T("Request sent", "İstek gönderildi")
elseif status == Enum.FriendStatus.FriendRequestReceived then
return T("Request received", "İstek alındı")
end
return "-"
end
local function loadFriend(plr)
if TI.friend[plr.UserId] ~= nil then
return
end
TI.friend[plr.UserId] = false
task.spawn(function()
local ok, status = pcall(function()
return lp:GetFriendStatusAsync(plr)
end)
TI.friend[plr.UserId] = ok and friendLabel(status) or "-"
end)
end
local function loadThumb(plr)
if TI.thumbFor == plr then
return
end
TI.thumbFor = plr
TI.thumb.Image = ""
task.spawn(function()
local ok, content = pcall(function()
return Players:GetUserThumbnailAsync(plr.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
end)
if ok and TI.thumbFor == plr then
TI.thumb.Image = content
end
end)
end
local function collect(plr)
local char = plr.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
local root = char and char:FindFirstChild("HumanoidRootPart")
local myRoot = Game.hrp()
local vals = {}
vals.name = plr.Name
vals.display = plr.DisplayName
vals.userid = tostring(plr.UserId)
vals.age = string.format(T("%d days", "%d gün"), plr.AccountAge)
vals.premium = plr.MembershipType == Enum.MembershipType.Premium and T("Yes", "Evet") or T("No", "Hayır")
vals.friend = TI.friend[plr.UserId] or T("checking...", "kontrol ediliyor...")
vals.team = plr.Team and plr.Team.Name or "-"
local stats = {}
local ls = plr:FindFirstChild("leaderstats")
if ls then
for _, stat in ipairs(ls:GetChildren()) do
if #stats < 5 and (stat:IsA("IntValue") or stat:IsA("NumberValue") or stat:IsA("StringValue")) then
stats[#stats + 1] = stat.Name .. ": " .. tostring(stat.Value)
end
end
end
vals.stats = #stats > 0 and table.concat(stats, "  ·  ") or "-"
local alive = hum ~= nil and hum.Health > 0
vals.alive = alive and T("Alive", "Canlı") or T("Dead or not spawned", "Ölü veya yok")
vals.health = hum and string.format("%.0f / %.0f", hum.Health, hum.MaxHealth) or "-"
vals.walk = hum and string.format("%.0f", hum.WalkSpeed) or "-"
vals.jump = hum and string.format("%.0f", hum.JumpPower) or "-"
vals.state = hum and hum:GetState().Name or "-"
local tool = char and char:FindFirstChildOfClass("Tool")
vals.tool = tool and tool.Name or "-"
vals.sitting = hum and hum.Sit and T("Yes", "Evet") or T("No", "Hayır")
if root then
local p = root.Position
vals.pos = string.format("%.0f, %.0f, %.0f", p.X, p.Y, p.Z)
vals.speed = string.format("%.1f studs/s", root.AssemblyLinearVelocity.Magnitude)
if myRoot then
vals.dist = string.format("%.0f studs", (p - myRoot.Position).Magnitude)
else
vals.dist = "-"
end
else
vals.pos, vals.speed, vals.dist = "-", "-", "-"
end
vals.deaths = tostring(TI.deaths)
return vals
end
function TI.paint()
local plr = currentPlayer()
if not plr then
TI.status.Text = T("No target selected. Pick one in Select Target.", "Hedef seçili değil. Hedef Seç'ten bir oyuncu seç.")
TI.nameLabel.Text = "-"
TI.subLabel.Text = ""
TI.wasAlive = nil
TI.deaths = 0
TI.deathsFor = nil
TI.thumbFor = nil
TI.thumb.Image = ""
for _, row in pairs(TI.rows) do
row.Text = "-"
end
return
end
if TI.deathsFor ~= plr then
TI.deathsFor = plr
TI.deaths = 0
TI.wasAlive = nil
end
loadFriend(plr)
loadThumb(plr)
local vals = collect(plr)
local alive = vals.alive == T("Alive", "Canlı")
if TI.wasAlive == true and not alive then
TI.deaths = TI.deaths + 1
vals.deaths = tostring(TI.deaths)
end
TI.wasAlive = alive
TI.status.Text = T("Selected target · live", "Seçili hedef · canlı")
TI.nameLabel.Text = plr.Name
TI.subLabel.Text = plr.DisplayName ~= plr.Name and plr.DisplayName or ""
for key, row in pairs(TI.rows) do
row.Text = vals[key] or "-"
end
end
function TI.copyText()
local plr = currentPlayer()
if not plr then
error(T("Select a target first", "Önce bir hedef seç"), 0)
end
local vals = collect(plr)
local lines = {}
for _, field in ipairs(TI.fields) do
lines[#lines + 1] = field.label .. ": " .. (vals[field.key] or "-")
end
if copyText(table.concat(lines, "\n")) then
App.notify(T("Target info copied", "Hedef bilgisi kopyalandı"), "ok")
else
App.notify(T("Clipboard is not supported here", "Bu ortamda pano desteklenmiyor"), "err")
end
end
TI.fields = {
{ key = "name", label = T("Name", "İsim") },
{ key = "display", label = T("Display name", "Görünen ad") },
{ key = "userid", label = T("User ID", "Kullanıcı ID") },
{ key = "age", label = T("Account age", "Hesap yaşı") },
{ key = "premium", label = T("Premium", "Premium") },
{ key = "friend", label = T("Friend with you", "Seninle arkadaş") },
{ key = "team", label = T("Team", "Takım") },
{ key = "stats", label = T("Leaderstats", "Liderlik") },
{ key = "alive", label = T("Status", "Durum") },
{ key = "health", label = T("Health", "Can") },
{ key = "walk", label = T("Walk speed", "Yürüme hızı") },
{ key = "jump", label = T("Jump power", "Zıplama gücü") },
{ key = "state", label = T("Humanoid state", "Hareket durumu") },
{ key = "tool", label = T("Equipped tool", "Elindeki alet") },
{ key = "sitting", label = T("Sitting", "Oturuyor") },
{ key = "pos", label = T("Position", "Konum") },
{ key = "dist", label = T("Distance from you", "Sana uzaklık") },
{ key = "speed", label = T("Speed", "Hız") },
{ key = "deaths", label = T("Deaths since selected", "Seçildiğinden beri ölüm") },
}
local groups = {
{ title = T("  IDENTITY", "  KİMLİK"), keys = { 1, 2, 3, 4, 5, 6 } },
{ title = T("  TEAM & STATS", "  TAKIM VE İSTATİSTİK"), keys = { 7, 8 } },
{ title = T("  CHARACTER", "  KARAKTER"), keys = { 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19 } },
}
Pages.title(sc, T("  TARGET", "  HEDEF"), 1)
local head = Pages.group(sc, 2)
local headRow = New("Frame", { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 72), BackgroundTransparency = 1 }, head)
TI.thumb = New("ImageLabel", {
Size = UDim2.fromOffset(60, 60),
Position = UDim2.fromOffset(4, 6),
BackgroundTransparency = 1,
Image = "",
}, headRow)
Corner(TI.thumb, 30)
TI.nameLabel = Make.label({
Text = "-",
Font = Enum.Font.GothamBold,
TextSize = 15,
Size = UDim2.new(1, -76, 0, 22),
Position = UDim2.fromOffset(72, 8),
}, headRow)
TI.subLabel = caption({
Text = "",
Size = UDim2.new(1, -76, 0, 16),
Position = UDim2.fromOffset(72, 30),
TextSize = 11,
}, headRow)
TI.status = caption({
Text = "",
Size = UDim2.new(1, -76, 0, 16),
Position = UDim2.fromOffset(72, 50),
TextSize = 10,
}, headRow)
local order = 3
for _, group in ipairs(groups) do
Pages.title(sc, group.title, order)
local g = Pages.group(sc, order + 1)
order = order + 2
for i, idx in ipairs(group.keys) do
local field = TI.fields[idx]
local row = New("Frame", { LayoutOrder = i, Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1 }, g)
caption({
Text = field.label,
Size = UDim2.new(0.42, 0, 1, 0),
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
}, row)
local value = Make.label({
Text = "-",
TextColor3 = Theme.Text,
TextSize = 11,
Size = UDim2.new(0.58, -4, 1, 0),
Position = UDim2.new(0.42, 0, 0, 0),
TextXAlignment = Enum.TextXAlignment.Right,
TextTruncate = Enum.TextTruncate.AtEnd,
}, row)
Theme.bind(value, "TextColor3", "Text")
TI.rows[field.key] = value
end
end
Pages.title(sc, T("  ACTIONS", "  İŞLEMLER"), order)
local gAct = Pages.group(sc, order + 1)
Controls.buttonRow(gAct, T("{i:tptool}Teleport near target", "{i:tptool}Hedefe ışınlan"), function()
guard(T("Teleport", "Işınlan"), function()
local plr = currentPlayer()
if not plr then
error(T("Select a target first", "Önce bir hedef seç"), 0)
end
local root = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
if not root then
error(T("Target has no character", "Hedefin karakteri yok"), 0)
end
Target.teleportNear(root)
end)
end, "accent")
Controls.buttonRow(gAct, T("{i:copy}Copy target info", "{i:copy}Hedef bilgisini kopyala"), function()
guard(T("Copy", "Kopyala"), TI.copyText)
end)
Controls.buttonRow(gAct, T("{i:target}Select a target", "{i:target}Hedef seç"), function()
Pages.open("targets")
end)
Pages.title(sc, T("  ALERTS", "  UYARILAR"), order + 2)
local gAlert = Pages.group(sc, order + 3)
Controls.numberRow(gAlert, {
name = T("Warn beyond (studs, 0 = off)", "Uzaklık uyarısı (stud, 0 = kapalı)"),
min = 0,
max = 2000,
step = 10,
value = tonumber(Store.data.targetAlertDist) or 0,
default = 0,
onChange = function(v)
Store.data.targetAlertDist = math.floor(v)
Store.queue()
end,
})
Controls.infoRow(sc, T("Ping and FPS are not visible for other players.", "Ping ve FPS diğer oyuncular için görünmez."))
local alertFor, alertAlive, alertFar = nil, nil, false
local alertLoop = newLoop("TargetAlerts")
alertLoop.start(1, function()
local plr = currentPlayer()
if plr ~= alertFor then
-- The old target is no longer in the server (and was not just swapped for another one)
if alertFor and not alertFor.Parent and Game.custom().alertLeave ~= false then
App.notify(string.format(T("%s left the game", "%s oyundan çıktı"), alertFor.Name), "warn")
end
alertFor, alertAlive, alertFar = plr, nil, false
end
if not plr then
return
end
local char = plr.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
local alive = hum ~= nil and hum.Health > 0
if alertAlive == true and not alive and Game.custom().alertDeath ~= false then
App.notify(string.format(T("%s died", "%s öldü"), plr.Name), "warn")
end
if alertAlive == false and alive and Game.custom().alertRespawn == true then
App.notify(string.format(T("%s is back", "%s yeniden doğdu"), plr.Name), "info")
end
alertAlive = alive
local limit = tonumber(Store.data.targetAlertDist) or 0
local root = char and char:FindFirstChild("HumanoidRootPart")
local myRoot = Game.hrp()
if limit > 0 and root and myRoot then
local far = (root.Position - myRoot.Position).Magnitude > limit
if far and not alertFar then
App.notify(string.format(T("%s is more than %.0f studs away", "%s %.0f stud uzakta"), plr.Name, limit), "warn")
end
alertFar = far
end
end)
local loop = newLoop("TargetInfo")
loop.start(0.5, function()
if Pages.current == "targetinfo" then
TI.paint()
end
end)
Reg.addFeature({
id = "target_info",
name = T("Target info", "Hedef bilgisi"),
cat = "target",
kind = "menu",
icon = "target",
desc = T("Everything visible about the selected target", "Seçili hedefin görünen tüm bilgileri"),
keywords = "hedef bilgi info detay stats target profil profile",
run = function()
Pages.open("targetinfo")
end,
})
end
-- ─── Target feature cards ───────────────────────────────────────
do
local selectCard = Reg.addFeature({
id = "target_select",
name = T("Select Target", "Hedef Seç"),
cat = "target",
kind = "menu",
icon = "target",
desc = T("Target: EVERYONE  ·  tap to change", "Hedef: HERKES  ·  değiştirmek için dokun"),
keywords = "oyuncu liste player seç select target herkes everyone hedef all tümü",
run = function()
Pages.open("targets")
end,
})
function Core.refreshTarget()
local isAll = Target.name == "all"
local who = isAll and T("EVERYONE", "HERKES") or tostring(Target.name)
selectCard.desc = T("Target: ", "Hedef: ") .. who .. T("  ·  tap to change", "  ·  değiştirmek için dokun")
selectCard.descLabel.Text = selectCard.desc
selectCard.search = fold(selectCard.name .. " " .. selectCard.desc .. " " .. selectCard.keywords)
if Core.refreshTargetList then
Core.refreshTargetList()
end
end
function Core.resetTarget()
Target.name = "all"
Spec.manual = nil
Spec.refresh()
Core.refreshTarget()
end
local filter = Reg.addFeature({
id = "target_filter",
name = T("Target Filter", "Hedef Filtresi"),
cat = "target",
kind = "group",
icon = "search",
desc = T("Range and team filter", "Menzil ve takım filtresi"),
keywords = "mesafe takım menzil range team",
})
Reg.addOption(filter, {
id = "tf_max",
name = T("Max distance (0 = unlimited)", "Maks. mesafe (0 = sınırsız)"),
kind = "number",
min = 0,
max = 100000,
default = 0,
slider = false,
onChange = function(v)
Target.maxDist = v
end,
})
Reg.addOption(filter, {
id = "tf_team",
name = T("Skip teammates", "Takım arkadaşını atla"),
kind = "bool",
default = false,
onChange = function(v)
Target.skipTeam = v
end,
})
local tp = Reg.addFeature({
id = "tp_target",
name = T("Teleport to Target", "Hedefe Işınlan"),
cat = "target",
kind = "button",
icon = "locate",
desc = T("Go next to the nearest target", "En yakın hedefin yanına git"),
keywords = "teleport ışınlan git",
run = function()
if not Game.hrp() then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
local t = Target.primary()
if not t then
error(T("No suitable target to teleport to", "Işınlanacak uygun hedef yok"), 0)
end
Target.teleportNear(t.hrp)
App.notify(string.format("%s (%d m)", t.plr.Name, math.floor(t.dist + 0.5)), "ok")
end,
})
Reg.addOption(tp, {
id = "tp_back",
name = T("Distance behind (studs)", "Arkasına uzaklık (stud)"),
kind = "number",
min = 0,
max = 60,
default = 3,
onChange = function(v)
TpCfg.back = v
end,
})
Reg.addOption(tp, {
id = "tp_up",
name = T("Height (studs)", "Yükseklik (stud)"),
kind = "number",
min = -10,
max = 60,
step = 0.5,
default = 1.5,
onChange = function(v)
TpCfg.up = v
end,
})
local atDelay, multiDelay, atMode = 0.2, 0.15, "follow"
local autoTp, autoLoop
autoTp, autoLoop = Reg.loopFeature({
id = "auto_tp",
name = T("Auto Teleport", "Otomatik Işınlan"),
cat = "target",
icon = "restore",
desc = T("Follow the target, or visit all players in turn", "Hedefi takip et ya da tüm oyuncuları sırayla dolaş"),
keywords = "sürekli takip follow dolaş sırayla herkes tour all multi çoklu",
}, function()
return atMode == "all" and 0.05 or atDelay
end, function()
if atMode ~= "all" then
local t = Target.primary()
if t then
Target.teleportNear(t.hrp)
end
return
end
local mine = autoLoop.token
local visited = false
for _, plr in ipairs(Players:GetPlayers()) do
if autoLoop.token ~= mine then
return
end
local hrp = Game.alive(plr)
if hrp and Target.passes(plr, hrp, Game.hrp()) and Target.teleportNear(hrp) then
visited = true
task.wait(multiDelay)
end
end
if not visited then
task.wait(0.5)
end
end)
Reg.addOption(autoTp, {
id = "at_mode",
name = T("Mode", "Mod"),
kind = "choice",
default = "follow",
choices = {
{ "follow", nil, T("Follow target", "Hedefi takip et") },
{ "all", nil, T("Visit all players", "Tüm oyuncuları dolaş") },
},
onChange = function(v)
atMode = v
end,
})
Reg.addOption(autoTp, {
id = "at_delay",
name = T("Delay (sec)", "Gecikme (sn)"),
kind = "number",
min = 0.05,
max = 5,
step = 0.05,
default = 0.2,
onChange = function(v)
atDelay = v
end,
})
Reg.addOption(autoTp, {
id = "multi_delay",
name = T("Wait per player (sec)", "Oyuncu başı bekleme (sn)"),
kind = "number",
min = 0.05,
max = 5,
step = 0.05,
default = 0.15,
onChange = function(v)
multiDelay = v
end,
})
Reg.addFeature({
id = "target_spectate",
name = T("Spectate Target", "Hedefi İzle"),
cat = "target",
icon = "eye",
desc = T("Camera attaches to the target", "Kamera hedefe bağlanır"),
keywords = "spectate kamera izle camera watch",
run = function(state)
Spec.auto = state
Spec.refresh()
end,
})
local lockedHrp = nil
local lockCtl = newLoop("Target Lock")
local function releaseLock()
if lockedHrp and lockedHrp.Parent then
Game.wantAnchor("lock", false, lockedHrp)
end
lockedHrp = nil
end
onCleanup(releaseLock)
Reg.addFeature({
id = "target_lock",
name = T("Target Lock", "Hedef Kilidi"),
cat = "target",
icon = "lock",
desc = T("Camera on target, you stay still", "Kamera hedefte, sen sabit kalırsın"),
keywords = "lock sabitle anchor",
run = function(state)
if state then
Spec.lock = true
Spec.refresh()
lockCtl.start(0.05, function()
local hrp = Game.hrp()
if hrp and hrp ~= lockedHrp then
releaseLock()
lockedHrp = hrp
Game.wantAnchor("lock", true, hrp)
end
end)
else
lockCtl.stop()
releaseLock()
Spec.lock = false
Spec.refresh()
end
end,
})
end
ICON_DEFS.fly = { badge = "FLY" }
ICON_DEFS.walk = { badge = "WLK" }
ICON_DEFS.jump = { badge = "JMP" }
ICON_DEFS.noclip = { badge = "NCL" }
ICON_DEFS.super = { badge = "SUP" }
ICON_DEFS.gravity = { badge = "GRV" }
ICON_DEFS.infjump = { badge = "INF" }
ICON_DEFS.bhop = { badge = "BHP" }
ICON_DEFS.fling = { badge = "FLG" }
ICON_DEFS.seat = { badge = "SEA" }
ICON_DEFS.void = { badge = "VOI" }
ICON_DEFS.esp = { badge = "ESP" }
ICON_DEFS.chams = { badge = "CHM" }
ICON_DEFS.box = { badge = "BOX" }
ICON_DEFS.espcfg = { badge = "CFG" }
ICON_DEFS.lght = { badge = "LGT" }
ICON_DEFS.fpsboost = { badge = "FPS" }
ICON_DEFS.fov = { badge = "FOV" }
ICON_DEFS.zoom = { badge = "ZOM" }
-- ─── MOVEMENT ───
-- ─── Fly: camera-relative movement with optional smooth acceleration ───
do
local Fly = { on = false, speed = 50, vspeed = 50, smooth = true, vel = Vector3.new(), bg = nil, bv = nil, conn = nil }
local function stopFly()
if Fly.conn then
Fly.conn:Disconnect()
Fly.conn = nil
end
if Fly.bg then
Fly.bg:Destroy()
Fly.bg = nil
end
if Fly.bv then
Fly.bv:Destroy()
Fly.bv = nil
end
local hum = Game.hum()
if hum then
hum.PlatformStand = false
end
end
local function startFly()
stopFly()
local hrp, hum = Game.hrp(), Game.hum()
if not hrp or not hum or hum.Health <= 0 then
return
end
local bg = New("BodyGyro", { P = 90000, MaxTorque = Vector3.new(9e9, 9e9, 9e9), CFrame = hrp.CFrame }, hrp)
local bv = New("BodyVelocity", { MaxForce = Vector3.new(9e9, 9e9, 9e9), Velocity = Vector3.new() }, hrp)
Fly.bg, Fly.bv = bg, bv
Fly.vel = Vector3.new()
hum.PlatformStand = true
Fly.conn = RunService.RenderStepped:Connect(function(dt)
if not Fly.on or not hrp.Parent or hum.Health <= 0 then
stopFly()
return
end
local cam = workspace.CurrentCamera
if not cam then
return
end
local camCF = cam.CFrame
local move = hum.MoveDirection
local dir = Vector3.new()
if move.Magnitude > 0.05 then
local right = camCF.RightVector
local flatRight = Vector3.new(right.X, 0, right.Z)
if flatRight.Magnitude > 0.001 then
flatRight = flatRight.Unit
local flatLook = Vector3.new(0, 1, 0):Cross(flatRight)
dir = camCF.LookVector * move:Dot(flatLook) + camCF.RightVector * move:Dot(flatRight)
end
end
local vert = 0
if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
vert = vert + 1
end
if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
vert = vert - 1
end
local want = dir * Fly.speed + Vector3.new(0, vert * Fly.vspeed, 0)
if Fly.smooth then
Fly.vel = Fly.vel:Lerp(want, clamp(dt * 12, 0, 1))
else
Fly.vel = want
end
bv.Velocity = Fly.vel
bg.CFrame = camCF
end)
end
Game.onCharacter(function()
if Fly.on then
task.wait(0.5)
if Fly.on then
startFly()
end
end
end)
onCleanup(function()
Fly.on = false
stopFly()
end)
local fly = Reg.addFeature({
id = "fly",
moves = true,
name = "Fly",
cat = "move",
icon = "fly",
desc = T("Joystick/WASD + fly in camera direction", "Joystick/WASD + kamera yönünde uç"),
keywords = "uç uçuş fly joystick kamera camera",
key = "F",
run = function(state)
Fly.on = state
if state then
startFly()
else
stopFly()
end
end,
})
Reg.addOption(fly, {
id = "fly_speed",
name = T("Fly speed (1-500)", "Fly hızı (1-500)"),
kind = "number",
min = 1,
max = 500,
default = 50,
onChange = function(v)
Fly.speed = v
end,
})
Reg.addOption(fly, {
id = "fly_vspeed",
name = T("Vertical speed: Space / Shift (PC)", "Dikey hız: Space / Shift (PC)"),
kind = "number",
min = 1,
max = 300,
default = 50,
onChange = function(v)
Fly.vspeed = v
end,
})
Reg.addOption(fly, {
id = "fly_smooth",
name = T("Smooth acceleration", "Yumuşak hızlanma"),
kind = "bool",
default = true,
onChange = function(v)
Fly.smooth = v
end,
})
end
-- ─── Walk speed and jump power (kept even when the game resets them) ───
do
local M = { walkOn = false, jumpOn = false, walk = 50, jump = 100, orig = setmetatable({}, { __mode = "k" }) }
local bag = newBag()
local function enforce()
bag.clear()
local hum = Game.hum()
if not hum then
return
end
if (M.walkOn or M.jumpOn) and not M.orig[hum] then
M.orig[hum] = { walk = hum.WalkSpeed, jump = hum.JumpPower, useJump = hum.UseJumpPower }
end
if M.walkOn then
hum.WalkSpeed = M.walk
bag.add(hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
if M.walkOn and hum.WalkSpeed ~= M.walk then
hum.WalkSpeed = M.walk
end
end))
end
if M.jumpOn then
hum.UseJumpPower = true
hum.JumpPower = M.jump
bag.add(hum:GetPropertyChangedSignal("JumpPower"):Connect(function()
if M.jumpOn and hum.JumpPower ~= M.jump then
hum.JumpPower = M.jump
end
end))
end
end
local function restore(which)
local hum = Game.hum()
local o = hum and M.orig[hum]
if not o then
return
end
if which == "walk" then
hum.WalkSpeed = o.walk
else
hum.UseJumpPower = o.useJump
hum.JumpPower = o.jump
end
if not M.walkOn and not M.jumpOn then
M.orig[hum] = nil
end
end
Game.onCharacter(function(char)
local hum = char:WaitForChild("Humanoid", 10)
if hum and (M.walkOn or M.jumpOn) then
enforce()
end
end)
onCleanup(function()
M.walkOn, M.jumpOn = false, false
bag.clear()
end)
local walk = Reg.addFeature({
id = "walkspeed",
name = T("Walk Speed", "Yürüme Hızı"),
cat = "move",
icon = "walk",
desc = T("Kept even if the game resets it", "Oyun sıfırlasa bile korunur"),
keywords = "walkspeed hız koş speed",
key = "V",
run = function(state)
M.walkOn = state
enforce()
if not state then
restore("walk")
end
end,
})
Reg.addOption(walk, {
id = "walk_val",
name = T("Speed (0-500)", "Hız (0-500)"),
kind = "number",
min = 0,
max = 500,
default = 50,
onChange = function(v)
M.walk = v
if M.walkOn then
enforce()
end
end,
})
local jump = Reg.addFeature({
id = "jumppower",
name = T("Jump Power", "Zıplama Gücü"),
cat = "move",
icon = "jump",
desc = T("Jump higher", "Daha yükseğe zıpla"),
keywords = "jumppower zıpla yüksek jump",
run = function(state)
M.jumpOn = state
enforce()
if not state then
restore("jump")
end
end,
})
Reg.addOption(jump, {
id = "jump_val",
name = T("Power (0-500)", "Güç (0-500)"),
kind = "number",
min = 0,
max = 500,
default = 100,
onChange = function(v)
M.jump = v
if M.jumpOn then
enforce()
end
end,
})
end
-- ─── Noclip and superclip (no falling) ───
do
local noclipOn, superOn = false, false
local clipBag, superBag = newBag(), newBag()
local changed = {}
local function update()
clipBag.clear()
superBag.clear()
if noclipOn then
clipBag.add(RunService.Stepped:Connect(function()
local char = lp.Character
if not char then
return
end
for _, part in ipairs(char:GetDescendants()) do
if part:IsA("BasePart") and part.CanCollide then
changed[part] = true
part.CanCollide = false
end
end
end))
else
for part in pairs(changed) do
if part.Parent then
part.CanCollide = true
end
end
table.clear(changed)
end
if superOn then
superBag.add(RunService.Heartbeat:Connect(function()
local hrp = Game.hrp()
if hrp then
local v = hrp.AssemblyLinearVelocity
if v.Y < 0 then
hrp.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
end
end
end))
end
end
track(lp.CharacterAdded:Connect(function()
table.clear(changed)
end))
onCleanup(function()
noclipOn, superOn = false, false
update()
end)
Reg.addFeature({
id = "noclip",
name = "Noclip",
cat = "move",
icon = "noclip",
desc = T("Walk through walls", "Duvarlardan geç"),
keywords = "duvar geç clip wall",
key = "N",
run = function(state)
noclipOn = state
update()
end,
})
Reg.addFeature({
id = "superclip",
moves = true,
name = T("No Falling (Superclip)", "Düşmeme (Superclip)"),
cat = "move",
icon = "super",
desc = T("Prevents falling down", "Aşağı düşmeyi engeller"),
keywords = "superclip düşme fall",
run = function(state)
superOn = state
update()
end,
})
end
-- ─── Gravity (0 = float) ───
do
local original = nil
local gravity = 0
local f = Reg.loopFeature({
id = "ungravity",
moves = true,
name = T("Gravity", "Yerçekimi"),
cat = "move",
icon = "gravity",
desc = T("Change gravity (0 = float)", "Yerçekimini değiştir (0 = süzül)"),
keywords = "ungravity gravity ağırlık",
onStop = function()
if original ~= nil then
workspace.Gravity = original
original = nil
end
end,
}, 0.4, function()
if original == nil then
original = workspace.Gravity
end
if workspace.Gravity ~= gravity then
workspace.Gravity = gravity
end
end)
Reg.addOption(f, {
id = "grav_val",
name = T("Gravity (0-400)", "Yerçekimi (0-400)"),
kind = "number",
min = 0,
max = 400,
default = 0,
onChange = function(v)
gravity = v
end,
})
end
-- ─── Infinite jump, bunny hop, fling spin, anti-seat ───
do
local jumpBag = newBag()
Reg.addFeature({
id = "infjump",
moves = true,
name = T("Infinite Jump", "Sonsuz Zıplama"),
cat = "move",
icon = "infjump",
desc = T("Jump again in mid-air", "Havada tekrar zıpla"),
keywords = "sonsuz zıpla havada infinite jump",
key = "J",
run = function(state)
jumpBag.clear()
if not state then
return
end
jumpBag.add(UserInputService.JumpRequest:Connect(function()
local hum = Game.hum()
if hum and hum.Health > 0 and not hum.PlatformStand then
hum:ChangeState(Enum.HumanoidStateType.Jumping)
end
end))
end,
})
local hopBag = newBag()
Reg.addFeature({
id = "bhop",
moves = true,
name = "BunnyHop",
cat = "move",
icon = "bhop",
desc = T("Auto-jump while running", "Koşarken otomatik zıpla"),
keywords = "bhop otomatik zıpla auto jump",
run = function(state)
hopBag.clear()
if not state then
return
end
hopBag.add(RunService.Heartbeat:Connect(function()
local hum = Game.hum()
if
hum
and hum.Health > 0
and hum.MoveDirection.Magnitude > 0
and hum.FloorMaterial ~= Enum.Material.Air
and not hum.Sit
then
hum:ChangeState(Enum.HumanoidStateType.Jumping)
end
end))
end,
})
local spinBag = newBag()
local spinHrp = nil
local spinSpeed = 9000
local function stopSpin()
spinBag.clear()
if spinHrp and spinHrp.Parent then
spinHrp.AssemblyAngularVelocity = Vector3.new()
spinHrp.AssemblyLinearVelocity = Vector3.new()
end
spinHrp = nil
end
onCleanup(stopSpin)
local spin = Reg.addFeature({
id = "fling",
moves = true,
name = "Fling Spin",
cat = "move",
icon = "fling",
desc = T("Spin at high speed", "Yüksek hızda dön"),
keywords = "fling spin dön fırlat",
run = function(state)
stopSpin()
if not state then
return
end
spinBag.add(RunService.Heartbeat:Connect(function()
local hrp = Game.hrp()
if hrp then
spinHrp = hrp
hrp.AssemblyAngularVelocity = Vector3.new(0, spinSpeed, 0)
end
end))
end,
})
Reg.addOption(spin, {
id = "spin_speed",
name = T("Spin speed", "Dönüş hızı"),
kind = "number",
min = 500,
max = 20000,
step = 100,
default = 9000,
slider = true,
onChange = function(v)
spinSpeed = v
end,
})
local seatBag = newBag()
local touched = setmetatable({}, { __mode = "k" })
Reg.addFeature({
id = "antiseat",
name = "Anti-Seat",
cat = "move",
icon = "seat",
desc = T("Prevents sitting on seats", "Koltuğa oturmayı engeller"),
keywords = "koltuk seat oturma sit",
run = function(state)
seatBag.clear()
if state then
seatBag.add(RunService.Heartbeat:Connect(function()
local hum = Game.hum()
local seat = hum and hum.SeatPart
if seat then
if touched[seat] == nil then
touched[seat] = seat.CanTouch
end
seat.CanTouch = false
hum.Sit = false
end
end))
else
for seat, old in pairs(touched) do
if seat.Parent then
seat.CanTouch = old
end
end
table.clear(touched)
end
end,
})
end
-- ─── Void protection: returns you to the last safe spot after falling ───
do
local safeCF = nil
local limitY = -200
local f = Reg.loopFeature({
id = "antivoid",
name = T("Void Protection", "Boşluk Koruması"),
cat = "move",
icon = "void",
desc = T("Returns you to the last safe spot if you fall into the void", "Boşluğa düşersen son güvenli yere döner"),
keywords = "void düşme koruma kurtar fall",
onStop = function()
safeCF = nil
end,
}, 0.1, function()
local hrp, hum = Game.hrp(), Game.hum()
if not hrp or not hum or hum.Health <= 0 then
return
end
local floor = math.max(limitY, workspace.FallenPartsDestroyHeight + 40)
if hrp.Position.Y < floor then
if safeCF and safeCF.Position.Y >= floor then
hrp.AssemblyLinearVelocity = Vector3.new()
Game.setRootCF(hrp, safeCF, true)
App.notify(T("Returned to safe spot", "Güvenli konuma dönüldü"), "info")
end
elseif hum.FloorMaterial ~= Enum.Material.Air then
safeCF = hrp.CFrame + Vector3.new(0, 3, 0)
end
end)
Reg.addOption(f, {
id = "av_limit",
name = T("Lower limit Y", "Alt sınır Y"),
kind = "number",
min = -5000,
max = 1000,
default = -200,
slider = false,
onChange = function(v)
limitY = v
end,
})
end
local function novaPart2()
-- ─── VISUALS: PART ESP AND PART TARGET ───
ICON_DEFS.partesp = { badge = "PES" }
ICON_DEFS.partpick = { badge = "PPK" }
ICON_DEFS.parttp = { badge = "PTP" }
ICON_DEFS.partfire = { badge = "PFR" }
ICON_DEFS.partauto = { badge = "PAU" }
ICON_DEFS.partline = { badge = "PLN" }
do
local KIND_ORDER = { "click", "prompt", "touch", "seat" }
local KIND_COLORS = {
click = Color3.fromRGB(70, 200, 255),
prompt = Color3.fromRGB(255, 190, 60),
touch = Color3.fromRGB(90, 230, 120),
seat = Color3.fromRGB(190, 130, 255),
}
local KIND_LABEL = {
click = T("Click", "Tıkla"),
prompt = T("Prompt", "Prompt"),
touch = T("Touch", "Dokunma"),
seat = T("Seat", "Koltuk"),
}
local TARGET_COLOR = Color3.fromRGB(255, 255, 255)
local ACTION_CLASSES = {
ClickDetector = true,
ProximityPrompt = true,
TouchTransmitter = true,
Seat = true,
VehicleSeat = true,
}
local PT = {
hosts = {},
maxDist = 80,
limit = 0,
hlMax = 31,
showNames = true,
kinds = { click = true, prompt = true, touch = true, seat = true },
target = nil,
delay = 1,
}
local function resolveHost(inst)
if not inst then
return nil
end
if inst:IsA("BasePart") then
return inst
end
if inst:IsA("Attachment") and inst.Parent and inst.Parent:IsA("BasePart") then
return inst.Parent
end
if inst:IsA("Model") then
return inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart")
end
return nil
end
local function isCharacterPart(part)
local cur = part
while cur and cur ~= workspace do
if cur:IsA("Model") and Players:GetPlayerFromCharacter(cur) then
return true
end
cur = cur.Parent
end
return false
end
local function noteAction(acts, obj)
if obj:IsA("ClickDetector") then
acts.click = acts.click or obj
elseif obj:IsA("ProximityPrompt") then
acts.prompt = acts.prompt or obj
elseif obj:IsA("TouchTransmitter") then
acts.touch = true
elseif obj:IsA("Seat") or obj:IsA("VehicleSeat") then
acts.seat = acts.seat or obj
end
end
local function actionsOf(host)
local acts = {}
if not host or not host.Parent then
return acts
end
local sources = { host }
if host.Parent:IsA("Model") then
sources[#sources + 1] = host.Parent
end
for _, src in ipairs(sources) do
for _, child in ipairs(src:GetChildren()) do
noteAction(acts, child)
if child:IsA("Attachment") then
for _, sub in ipairs(child:GetChildren()) do
noteAction(acts, sub)
end
end
end
end
return acts
end
local function kindsText(acts)
local out = {}
for _, k in ipairs(KIND_ORDER) do
if acts[k] then
out[#out + 1] = KIND_LABEL[k]
end
end
return table.concat(out, " + ")
end
local function firstKind(acts)
for _, k in ipairs(KIND_ORDER) do
if acts[k] and PT.kinds[k] then
return k
end
end
return nil
end
local scanBag = newBag()
local scanning = false
local function addHost(inst)
if not ACTION_CLASSES[inst.ClassName] then
return
end
local host = resolveHost(inst.Parent)
if host and not PT.hosts[host] and not isCharacterPart(host) then
PT.hosts[host] = true
end
end
local function startScan()
scanning = true
for _, inst in ipairs(workspace:GetDescendants()) do
addHost(inst)
end
scanBag.add(workspace.DescendantAdded:Connect(addHost))
end
local function stopScan()
scanning = false
scanBag.clear()
PT.hosts = {}
end
local function nearHosts()
local myHrp = Game.hrp()
local origin = myHrp and myHrp.Position
local list = {}
for host in pairs(PT.hosts) do
if not host.Parent or not host:IsDescendantOf(workspace) then
PT.hosts[host] = nil
else
local d = origin and (host.Position - origin).Magnitude or 0
if PT.maxDist <= 0 or d <= PT.maxDist then
list[#list + 1] = { host = host, dist = d }
end
end
end
table.sort(list, function(a, b)
return a.dist < b.dist
end)
return list
end
local function collect(radius)
if not scanning then
startScan()
end
local root = Game.hrp()
local out = {}
for host in pairs(PT.hosts) do
if not host.Parent or not host:IsDescendantOf(workspace) then
PT.hosts[host] = nil
else
local d = root and (host.Position - root.Position).Magnitude or 0
if radius <= 0 or d <= radius then
local acts = actionsOf(host)
local k = firstKind(acts)
if k then
out[#out + 1] = { host = host, dist = d, acts = acts, kind = k }
end
end
end
end
table.sort(out, function(a, b)
return a.dist < b.dist
end)
return out
end
App.partESP = {
PT = PT,
colors = KIND_COLORS,
kindsText = kindsText,
list = function()
return collect(PT.maxDist)
end,
stop = stopScan,
}
local function liveTarget()
local host = PT.target
if host and host.Parent and host:IsDescendantOf(workspace) then
return host
end
PT.target = nil
return nil
end
local function describe(host, acts, dist)
return string.format(
"%s · %s · %d m",
host.Name,
kindsText(acts) ~= "" and kindsText(acts) or T("none", "yok"),
math.floor(dist + 0.5)
)
end
local function hostFromHit(inst)
local cur = inst
for _ = 1, 4 do
if not cur or cur == workspace then
return nil
end
local host = resolveHost(cur)
if host and not isCharacterPart(host) and next(actionsOf(host)) then
return host
end
cur = cur.Parent
end
return nil
end
local function pickAt(screenPos)
local cam = workspace.CurrentCamera
if not cam then
error(T("Camera not found", "Kamera bulunamadı"), 0)
end
local ray = cam:ScreenPointToRay(screenPos.X, screenPos.Y)
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = lp.Character and { lp.Character } or {}
local hit = workspace:Raycast(ray.Origin, ray.Direction * 1000, params)
local host = hit and hostFromHit(hit.Instance)
if not host then
error(T("No usable part under that point", "Bu noktada kullanılabilir parça yok"), 0)
end
PT.target = host
local root = Game.hrp()
local dist = root and (host.Position - root.Position).Magnitude or 0
App.notify(T("Target: ", "Hedef: ") .. describe(host, actionsOf(host), dist), "info")
return true
end
local pickBag = newBag()
local partsRefresh, infoRefresh
local function disarmPick()
pickBag.clear()
end
local function runFeature(id)
local f = Reg.byId[id]
if f and f.run then
guard(f.name, f.run, nil, f)
end
end
local function armPick()
disarmPick()
pickBag.add(UserInputService.InputBegan:Connect(function(input, processed)
if processed then
return
end
if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
return
end
local ok, done = guard(T("Part pick", "Parça seçimi"), pickAt, Vector2.new(input.Position.X, input.Position.Y))
if ok and done then
disarmPick()
if App.isMobile then
App.setWindow(true)
end
partsRefresh()
Pages.open("parts")
end
end))
if App.isMobile then
App.setWindow(false)
end
App.notify(T("Tap a part in the world", "Dünyada bir parçaya dokun"), "info")
end
local partsPage = Pages.create("parts", T("{i:box}Part target", "{i:box}Parça hedefi"))
local partsScroll = Pages.scroll(partsPage.body)
local partsActions = Pages.group(partsScroll, 1)
local partsStatus = Pages.group(partsScroll, 2)
Pages.title(partsScroll, T("NEARBY PARTS", "YAKINDAKİ PARÇALAR"), 3)
local partsRows = Pages.group(partsScroll, 4)
local function partRow(item, acts)
local host = item.host
local selected = PT.target == host
local btn = Make.button({
Size = UDim2.new(1, -8, 0, 44),
Text = "",
ripple = false,
BackgroundColor3 = selected and blendColor(Theme.Accent, Theme.Field, 0.75) or Theme.Field,
}, partsRows)
Corner(btn, 9)
Make.label({
Text = host.Name,
Position = UDim2.fromOffset(10, 6),
Size = UDim2.new(1, -20, 0, 16),
Font = Enum.Font.GothamBold,
TextSize = 12,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
TextColor3 = selected and Theme.Accent or Theme.Text,
}, btn)
caption({
Text = string.format(
"%s · %s · %d m",
kindsText(acts),
host.Parent and host.Parent.Name or "-",
math.floor(item.dist + 0.5)
),
Position = UDim2.fromOffset(10, 24),
Size = UDim2.new(1, -20, 0, 14),
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd,
}, btn)
btn.MouseButton1Click:Connect(function()
PT.target = host
App.notify(T("Target: ", "Hedef: ") .. host.Name, "ok")
partsRefresh()
end)
end
Controls.buttonRow(partsActions, T("Pick a part in the world", "Dünyada parça seç"), armPick, "accent")
Controls.buttonRow(partsActions, T("Stop picking", "Seçimi durdur"), function()
disarmPick()
partsRefresh()
end)
Controls.buttonRow(partsActions, T("Part info", "Parça bilgisi"), function()
infoRefresh()
Pages.open("partinfo")
end)
Controls.buttonRow(partsActions, T("Teleport to part", "Parçaya ışınlan"), function()
runFeature("part_tp")
end)
Controls.buttonRow(partsActions, T("Use part", "Parçayı kullan"), function()
runFeature("part_fire")
end)
Controls.buttonRow(partsActions, T("Use ALL parts", "TÜM parçaları kullan"), function()
runFeature("part_all")
end)
Controls.buttonRow(partsActions, T("Multi teleport: start / stop", "Sırayla ışınlan: başlat / durdur"), function()
local f = Reg.byId.part_tour
if f then
f.set(not f.state)
end
end)
Controls.buttonRow(partsActions, T("Clear target", "Hedefi temizle"), function()
runFeature("part_clear")
partsRefresh()
end)
partsRefresh = function()
for _, child in ipairs(partsStatus:GetChildren()) do
if child:IsA("GuiObject") then
child:Destroy()
end
end
for _, child in ipairs(partsRows:GetChildren()) do
if child:IsA("GuiObject") then
child:Destroy()
end
end
local host = liveTarget()
if host then
Controls.infoRow(partsStatus, T("Selected: ", "Seçili: ") .. host.Name .. " · " .. (host.Parent and host.Parent.Name or "-"))
else
Controls.infoRow(partsStatus, T("No part selected.", "Seçili parça yok."))
end
if not scanning then
startScan()
end
local shown = 0
for _, item in ipairs(nearHosts()) do
if shown >= 25 then
break
end
local acts = actionsOf(item.host)
if next(acts) then
shown = shown + 1
partRow(item, acts)
else
PT.hosts[item.host] = nil
end
end
if shown == 0 then
Controls.infoRow(partsRows, T("No usable parts nearby.", "Yakında kullanılabilir parça yok."))
end
end
local infoPage = Pages.create("partinfo", T("{i:box}Part info", "{i:box}Parça bilgisi"))
local infoScroll = Pages.scroll(infoPage.body)
local infoGroup = Pages.group(infoScroll, 1)
infoRefresh = function()
for _, child in ipairs(infoGroup:GetChildren()) do
if child:IsA("GuiObject") then
child:Destroy()
end
end
local host = liveTarget()
if not host then
Controls.infoRow(infoGroup, T("No part selected.", "Seçili parça yok."))
return
end
local acts = actionsOf(host)
local root = Game.hrp()
local dist = root and (host.Position - root.Position).Magnitude or 0
local yes, no = T("Yes", "Evet"), T("No", "Hayır")
local lines = {
T("Name: ", "Ad: ") .. host.Name,
T("Class: ", "Sınıf: ") .. host.ClassName,
T("Parent: ", "Üst: ") .. (host.Parent and host.Parent.Name or "-"),
T("Path: ", "Yol: ") .. host:GetFullName(),
T("Actions: ", "İşlemler: ") .. (kindsText(acts) ~= "" and kindsText(acts) or "-"),
T("Distance: ", "Mesafe: ") .. string.format("%.1f studs", dist),
T("Size: ", "Boyut: ") .. string.format("%.1f x %.1f x %.1f", host.Size.X, host.Size.Y, host.Size.Z),
T("Anchored: ", "Sabit: ") .. (host.Anchored and yes or no),
T("CanCollide: ", "Çarpışma: ") .. (host.CanCollide and yes or no),
T("Transparency: ", "Saydamlık: ") .. string.format("%.2f", host.Transparency),
}
if acts.prompt then
lines[#lines + 1] = T("Prompt text: ", "Prompt yazısı: ") .. (acts.prompt.ActionText ~= "" and acts.prompt.ActionText or "-")
lines[#lines + 1] = T("Prompt range: ", "Prompt mesafesi: ") .. string.format("%.1f", acts.prompt.MaxActivationDistance)
end
if acts.click then
lines[#lines + 1] = T("Click range: ", "Tıklama mesafesi: ") .. string.format("%.1f", acts.click.MaxActivationDistance)
end
for _, line in ipairs(lines) do
Controls.infoRow(infoGroup, line)
end
end
Reg.addFeature({
id = "part_menu",
name = T("Part Target Menu", "Parça Hedefi Menüsü"),
cat = "target",
kind = "menu",
icon = "partpick",
desc = T("Nearby parts, picking and part info", "Yakın parçalar, seçim ve parça bilgisi"),
keywords = "parça hedef menü seç pick liste info bilgi target part",
run = function()
partsRefresh()
Pages.open("parts")
end,
})
Reg.addFeature({
id = "part_tp",
hidden = true,
name = T("Teleport to Part", "Parçaya Işınlan"),
cat = "target",
kind = "button",
icon = "parttp",
desc = T("Stand next to the selected part", "Seçili parçanın yanına git"),
keywords = "parça ışınlan teleport git target",
run = function()
local host = liveTarget()
if not host then
error(T("Pick a part first", "Önce bir parça seç"), 0)
end
local root = Game.hrp()
if not root then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
Game.setRootCF(root, host.CFrame * CFrame.new(0, 3, 3), nil, "target")
end,
})
local function useHost(host, noSeat, noTouch)
local acts = actionsOf(host)
local root = Game.hrp()
local used = {}
if acts.click and Caps.clickDetector then
if pcall(fireclickdetector, acts.click) then
used[#used + 1] = KIND_LABEL.click
end
end
if acts.prompt then
local ok = pcall(function()
if Caps.prompt then
fireproximityprompt(acts.prompt)
else
acts.prompt:InputHoldBegin()
task.wait(0.02)
acts.prompt:InputHoldEnd()
end
end)
if ok then
used[#used + 1] = KIND_LABEL.prompt
end
end
if acts.touch and not noTouch and root and type(firetouchinterest) == "function" then
local ok = pcall(function()
firetouchinterest(root, host, 0)
task.wait(0.05)
firetouchinterest(root, host, 1)
end)
if ok then
used[#used + 1] = KIND_LABEL.touch
end
end
if #used == 0 and acts.seat and root and not noSeat then
root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
Game.setRootCF(root, acts.seat.CFrame * CFrame.new(0, 3, 0), nil, "target")
used[#used + 1] = KIND_LABEL.seat
end
return used
end
Reg.addFeature({
id = "part_fire",
hidden = true,
name = T("Use Part Target", "Parça Hedefini Kullan"),
cat = "target",
kind = "button",
icon = "partfire",
desc = T("Clicks, prompts or touches the selected part once", "Seçili parçaya bir kez tıklar, prompt'a basar ya da dokunur"),
keywords = "parça kullan fire click prompt touch tıkla dokun target",
run = function()
local host = liveTarget()
if not host then
error(T("Pick a part first", "Önce bir parça seç"), 0)
end
local used = useHost(host)
if #used == 0 then
error(T("Nothing here can be used right now", "Bu parçada şu an kullanılabilir işlem yok"), 0)
end
App.notify(T("Used: ", "Kullanıldı: ") .. table.concat(used, ", "), "info")
end,
})
local autoFeature = Reg.loopFeature({
id = "part_auto",
name = T("Auto Use Part Target", "Parça Hedefini Otomatik Kullan"),
cat = "target",
icon = "partauto",
desc = T("Uses the selected part again and again", "Seçili parçayı tekrar tekrar kullanır"),
keywords = "otomatik parça hedef auto use loop tekrar",
}, function()
return PT.delay
end, function()
local host = liveTarget()
if host then
useHost(host)
end
end)
Reg.addOption(autoFeature, {
id = "pauto_delay",
name = T("Seconds between uses", "Kullanımlar arası saniye"),
kind = "number",
min = 0.1,
max = 60,
default = 1,
slider = false,
onChange = function(v)
PT.delay = v
end,
})
Reg.addFeature({
id = "part_clear",
hidden = true,
name = T("Clear Part Target", "Parça Hedefini Temizle"),
cat = "target",
kind = "button",
icon = "tool",
desc = T("Forgets the selected part", "Seçili parçayı unutur"),
keywords = "temizle clear reset parça target",
run = function()
PT.target = nil
App.notify(T("Target cleared", "Hedef temizlendi"), "info")
end,
})
do
local opt = { delay = 0, radius = 0, touch = true }
local token, busy = 0, false
local allF = Reg.addFeature({
id = "part_all",
hidden = true,
name = T("Use All Parts", "Tüm Parçaları Kullan"),
cat = "target",
kind = "button",
icon = "partfire",
desc = T("Uses every clickable, prompt and touch part (tap again to stop)", "Tüm tıklama, prompt ve dokunma parçalarını kullanır (durdurmak için tekrar bas)"),
keywords = "tüm hepsi parça kullan all parts use bulk",
run = function()
token = token + 1
if busy then
busy = false
App.notify(T("Stopped", "Durduruldu"), "info")
return
end
local list = collect(opt.radius)
if #list == 0 then
error(T("No usable parts found", "Kullanılabilir parça bulunamadı"), 0)
end
local mine = token
busy = true
App.notify(string.format(T("Using %d parts", "%d parça kullanılıyor"), #list), "info")
task.spawn(function()
for _, item in ipairs(list) do
if token ~= mine then
return
end
if item.host.Parent then
task.spawn(function()
pcall(useHost, item.host, true, not opt.touch)
end)
if opt.delay > 0 then
task.wait(opt.delay)
end
end
end
busy = false
end)
end,
})
Reg.addOption(allF, {
id = "pall_delay",
name = T("Seconds between parts (0 = at once)", "Parçalar arası saniye (0 = aynı anda)"),
kind = "number", min = 0, max = 10, default = 0, slider = false,
onChange = function(v)
opt.delay = v
end,
})
Reg.addOption(allF, {
id = "pall_radius",
name = T("Radius (0 = whole map)", "Yarıçap (0 = tüm harita)"),
kind = "number", min = 0, max = 100000, default = 0, slider = false,
onChange = function(v)
opt.radius = v
end,
})
Reg.addOption(allF, {
id = "pall_touch",
name = T("Include touch parts (can hurt you)", "Dokunma parçaları dahil (hasar verebilir)"),
kind = "bool", default = true,
onChange = function(v)
opt.touch = v
end,
})
onCleanup(function()
token = token + 1
end)
end
do
local opt = { delay = 0.5, radius = 0, use = true, touch = true, loop = false, back = true }
local token, origin = 0, nil
local tourF
tourF = Reg.addFeature({
id = "part_tour",
name = T("Multi Teleport to Parts", "Tüm Parçalara Sırayla Işınlan"),
cat = "target",
kind = "toggle",
icon = "parttp",
desc = T("Visits every usable part one after another", "Kullanılabilir tüm parçaları sırayla gezer"),
keywords = "multi tp tüm parça ışınlan tur sırayla all parts teleport",
run = function(state)
token = token + 1
if not state then
local root = Game.hrp()
Game.tpToken = Game.tpToken + 1 -- cancels a teleport that is still on its way to a part
if opt.back and origin and root then
local home = origin
task.spawn(Game.setRootCF, root, home, nil, "part") -- follows the Smooth teleport setting without freezing the button
end
origin = nil
return
end
local mine = token
local root = Game.hrp()
if not root then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
if #collect(opt.radius) == 0 then
error(T("No usable parts found", "Kullanılabilir parça bulunamadı"), 0)
end
origin = root.CFrame
task.spawn(function()
repeat
local visited = 0
for _, item in ipairs(collect(opt.radius)) do
if token ~= mine then
return
end
local me = Game.hrp()
if me and item.host.Parent and (opt.touch or item.kind ~= "touch") then
visited = visited + 1
me.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
Game.setRootCF(me, item.host.CFrame + Vector3.new(0, item.host.Size.Y / 2 + 3, 0), nil, "part")
task.wait(0.1)
if token ~= mine then
return
end
if opt.use then
pcall(useHost, item.host, true, not opt.touch)
end
task.wait(opt.delay)
end
end
task.wait(0.2)
until token ~= mine or not opt.loop or visited == 0
if token == mine then
tourF.set(false)
end
end)
end,
})
local function add(id, key, en, tr)
Reg.addOption(tourF, {
id = id,
name = T(en, tr),
kind = "bool",
default = opt[key],
onChange = function(v)
opt[key] = v
end,
})
end
Reg.addOption(tourF, {
id = "ptour_delay",
name = T("Seconds on each part", "Her parçada bekleme (saniye)"),
kind = "number", min = 0.1, max = 30, default = 0.5, slider = false,
onChange = function(v)
opt.delay = v
end,
})
Reg.addOption(tourF, {
id = "ptour_radius",
name = T("Radius (0 = whole map)", "Yarıçap (0 = tüm harita)"),
kind = "number", min = 0, max = 100000, default = 0, slider = false,
onChange = function(v)
opt.radius = v
end,
})
add("ptour_use", "use", "Use each part on arrival", "Varınca parçayı kullan")
add("ptour_touch", "touch", "Include touch parts (can hurt you)", "Dokunma parçaları dahil (hasar verebilir)")
add("ptour_repeat", "loop", "Repeat until turned off", "Kapatana kadar tekrarla")
add("ptour_back", "back", "Return to start when done", "Bitince başlangıca dön")
onCleanup(function()
token = token + 1
end)
end
local line, targetHL
local function ensureVisuals()
if not line then
line = New("Part", {
Name = "NovaTargetLine",
Anchored = true,
CanCollide = false,
CanQuery = false,
CanTouch = false,
CastShadow = false,
Material = Enum.Material.Neon,
Color = TARGET_COLOR,
Size = Vector3.new(0.12, 0.12, 1),
Transparency = 1,
}, workspace)
end
if not targetHL then
targetHL = New("Highlight", {
Name = "NovaTargetHL",
FillColor = TARGET_COLOR,
OutlineColor = TARGET_COLOR,
FillTransparency = 0.7,
DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
}, workspace)
end
end
local function hideVisuals()
if line then
line.Transparency = 1
end
if targetHL then
targetHL.Adornee = nil
end
end
local function lineStep()
local host = liveTarget()
local root = Game.hrp()
if not host or not root then
hideVisuals()
return
end
ensureVisuals()
local a = root.Position
local b = host.Position
local len = (b - a).Magnitude
if len < 0.1 then
hideVisuals()
return
end
line.Transparency = 0.2
line.Size = Vector3.new(0.12, 0.12, len)
line.CFrame = CFrame.lookAt(a:Lerp(b, 0.5), b)
targetHL.Adornee = host
end
Reg.loopFeature({
id = "part_line",
name = T("Part Line", "Parça Çizgisi"),
cat = "vis",
icon = "partline",
desc = T("A line and highlight to the selected part", "Seçili parçaya çizgi ve vurgu"),
keywords = "çizgi hedef line beam parça target görsel",
onStop = function()
if line then
pcall(function()
line:Destroy()
end)
line = nil
end
if targetHL then
pcall(function()
targetHL:Destroy()
end)
targetHL = nil
end
end,
}, 0.03, lineStep)
end
-- ─── VISUALS: DISTANCE MEASURE ───
ICON_DEFS.measure = { badge = "MES" }
do
local M = { a = nil, b = nil }
local folder = nil
local bag = newBag()
local function ensureFolder()
if not folder or not folder.Parent then
folder = New("Folder", { Name = "NovaMeasure" }, workspace)
end
return folder
end
local function removeFolder()
if folder then
pcall(function()
folder:Destroy()
end)
end
folder = nil
end
local function worldPoint(screenPos)
local cam = workspace.CurrentCamera
if not cam then
error(T("Camera not found", "Kamera bulunamadı"), 0)
end
local ray = cam:ScreenPointToRay(screenPos.X, screenPos.Y)
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = lp.Character and { lp.Character } or {}
local hit = workspace:Raycast(ray.Origin, ray.Direction * 2000, params)
if not hit then
error(T("Nothing to measure to at that point", "Bu noktaya ölçüm yapılamıyor"), 0)
end
return hit.Position
end
local function measureParts(parent, props)
local base = {
Anchored = true,
CanCollide = false,
CanQuery = false,
CanTouch = false,
CastShadow = false,
}
return New("Part", merge(base, props), parent)
end
local function draw()
removeFolder()
if not M.a then
return
end
local f = ensureFolder()
local marker = Color3.fromRGB(255, 200, 70)
measureParts(f, {
Name = "NovaMeasureA",
Shape = Enum.PartType.Ball,
Size = Vector3.new(0.5, 0.5, 0.5),
Material = Enum.Material.Neon,
Color = marker,
Position = M.a,
})
if not M.b then
return
end
local a, b = M.a, M.b
local mid = a:Lerp(b, 0.5)
local len = (b - a).Magnitude
local horiz = Vector3.new(b.X - a.X, 0, b.Z - a.Z).Magnitude
local vert = math.abs(b.Y - a.Y)
measureParts(f, {
Name = "NovaMeasureB",
Shape = Enum.PartType.Ball,
Size = Vector3.new(0.5, 0.5, 0.5),
Material = Enum.Material.Neon,
Color = marker,
Position = b,
})
measureParts(f, {
Name = "NovaMeasureLine",
Size = Vector3.new(0.1, 0.1, math.max(len, 0.1)),
Material = Enum.Material.Neon,
Color = marker,
CFrame = CFrame.lookAt(mid, b),
})
local anchor = measureParts(f, {
Name = "NovaMeasureLabel",
Size = Vector3.new(0.2, 0.2, 0.2),
Transparency = 1,
Position = mid,
})
local gui = New("BillboardGui", {
AlwaysOnTop = true,
Adornee = anchor,
Size = UDim2.fromOffset(300, 24),
}, anchor)
New("TextLabel", {
Size = UDim2.new(1, 0, 1, 0),
BackgroundTransparency = 1,
Font = Enum.Font.GothamBold,
TextSize = 13,
TextColor3 = Color3.new(1, 1, 1),
TextStrokeColor3 = Color3.new(0, 0, 0),
TextStrokeTransparency = 0.3,
Text = string.format(
T("%.1f studs · horizontal %.1f · vertical %.1f", "%.1f stud · yatay %.1f · dikey %.1f"),
len,
horiz,
vert
),
}, gui)
end
local function onTap(screenPos)
local p = worldPoint(screenPos)
if not M.a or M.b then
M.a = p
M.b = nil
draw()
App.notify(T("Point A marked. Tap the second spot.", "A noktası işaretlendi. İkinci yeri dokun."), "info")
else
M.b = p
draw()
App.notify(string.format(T("Distance: %.1f studs", "Mesafe: %.1f stud"), (M.b - M.a).Magnitude), "info")
end
end
Reg.addFeature({
id = "measure",
name = T("Distance Measure", "Mesafe Ölçer"),
cat = "vis",
icon = "measure",
desc = T("Tap two spots to see the distance; turn off to clear", "İki yere dokunup mesafeyi gör; kapatınca temizlenir"),
keywords = "mesafe ölç ölçer measure distance stud çizgi uzaklık",
run = function(state)
bag.clear()
if not state then
M.a = nil
M.b = nil
removeFolder()
return
end
bag.add(UserInputService.InputBegan:Connect(function(input, processed)
if processed then
return
end
if input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
return
end
guard(T("Measure", "Ölçüm"), onTap, Vector2.new(input.Position.X, input.Position.Y))
end))
App.notify(T("Tap the first spot", "İlk yeri dokun"), "info")
end,
})
onCleanup(removeFolder)
end
-- ─── VISUALS: LINE TO THE SELECTED PLAYER TARGET ───
do
local RED = Color3.fromRGB(255, 90, 90)
local line, hl
local function ensure()
if not line then
line = New("Part", {
Name = "NovaTargetPlayerLine",
Anchored = true,
CanCollide = false,
CanQuery = false,
CanTouch = false,
CastShadow = false,
Material = Enum.Material.Neon,
Color = RED,
Size = Vector3.new(0.12, 0.12, 1),
Transparency = 1,
}, workspace)
end
if not hl then
hl = New("Highlight", {
Name = "NovaTargetPlayerHL",
FillColor = RED,
OutlineColor = RED,
FillTransparency = 0.75,
DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
}, workspace)
end
end
local function hide()
if line then
line.Transparency = 1
end
if hl then
hl.Adornee = nil
end
end
local function step()
local t = Target.primary()
local root = Game.hrp()
if not t or not t.hrp or not t.hrp.Parent or not root then
hide()
return
end
ensure()
local a, b = root.Position, t.hrp.Position
local len = (b - a).Magnitude
if len < 0.1 then
hide()
return
end
line.Transparency = 0.25
line.Size = Vector3.new(0.12, 0.12, len)
line.CFrame = CFrame.lookAt(a:Lerp(b, 0.5), b)
hl.Adornee = t.plr.Character
end
Reg.loopFeature({
id = "target_line",
name = T("Player Target Line", "Oyuncu Hedef Çizgisi"),
cat = "vis",
icon = "partline",
desc = T("A red line from you to the selected player", "Seçili oyuncuya kırmızı çizgi"),
keywords = "çizgi hedef oyuncu line target player görsel",
onStop = function()
if line then
pcall(function()
line:Destroy()
end)
line = nil
end
if hl then
pcall(function()
hl:Destroy()
end)
hl = nil
end
end,
}, 0.05, step)
end
-- ─── VISUALS: ESP (one feature for players and usable parts) ───
do
local P = App.partESP
local PT = P.PT
PT.maxDist = 80
local cfg = {
players = true, parts = false,
name = true, dist = true, hp = false, bar = false,
chams = true, fill = 0.6, box = false, tracer = false, arrow = false,
color = Color3.fromRGB(255, 60, 60), teamColor = false, skipTeam = false,
maxDist = 0, partLimit = 0,
}
local HL_MAX = 29
local entries = {}
local gui, renderConn
local function ensureGui()
if not gui or not gui.Parent then
gui = New("ScreenGui", { Name = "NovaESP", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 900 }, pGui)
end
return gui
end
local function newFrame(parent, props)
props.BorderSizePixel = 0
props.Visible = false
return New("Frame", props, parent)
end
local function build(key, isPlayer)
local root = ensureGui()
local e = { key = key, isPlayer = isPlayer }
e.label = New("TextLabel", {
AnchorPoint = Vector2.new(0.5, 1),
Size = UDim2.fromOffset(320, 16),
BackgroundTransparency = 1,
Font = Enum.Font.GothamBold,
TextSize = 12,
TextStrokeColor3 = Color3.new(0, 0, 0),
TextStrokeTransparency = 0.3,
Text = "",
Visible = false,
}, root)
e.box = newFrame(root, { BackgroundTransparency = 1 })
e.stroke = New("UIStroke", { Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, e.box)
e.tracer = newFrame(root, { AnchorPoint = Vector2.new(0.5, 0.5) })
if isPlayer then
e.barBack = newFrame(root, { BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.4 })
e.barFill = newFrame(e.barBack, { AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1) })
e.barFill.Visible = true
e.arrow = New("TextLabel", {
AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.fromOffset(22, 22),
BackgroundTransparency = 1,
Font = Enum.Font.GothamBold,
TextSize = 18,
TextStrokeTransparency = 0.3,
Text = "▲",
Visible = false,
}, root)
end
return e
end
local function destroyEntry(key)
local e = entries[key]
if not e then
return
end
for _, obj in pairs({ e.label, e.box, e.tracer, e.barBack, e.arrow, e.hl }) do
pcall(function()
obj:Destroy()
end)
end
entries[key] = nil
end
local function clearAll()
for key in pairs(entries) do
destroyEntry(key)
end
end
local function wantedList()
local out = {}
local myHrp = Game.hrp()
if cfg.players then
local players = {}
for _, plr in ipairs(Target.resolve()) do
if plr ~= lp then
local hrp, hum = Game.alive(plr)
if hrp and plr.Character then
local d = myHrp and (hrp.Position - myHrp.Position).Magnitude or 0
if (cfg.maxDist <= 0 or d <= cfg.maxDist) and not (cfg.skipTeam and Game.sameTeam(plr)) then
players[#players + 1] = { key = plr.Character, isPlayer = true, plr = plr, hrp = hrp, hum = hum, dist = d }
end
end
end
end
table.sort(players, function(a, b)
return a.dist < b.dist
end)
out = players
end
if cfg.parts then
local count = 0
for _, item in ipairs(P.list()) do
if cfg.partLimit > 0 and count >= cfg.partLimit then
break
end
count = count + 1
item.key = item.host
out[#out + 1] = item
end
end
return out
end
local function colorFor(info)
if not info.isPlayer then
return P.colors[info.kind]
end
if cfg.teamColor and info.plr.Team then
return info.plr.TeamColor.Color
end
return cfg.color
end
local function screenRect(cam, cf, size)
local half = size / 2
local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
for sx = -1, 1, 2 do
for sy = -1, 1, 2 do
for sz = -1, 1, 2 do
local p = cam:WorldToViewportPoint(cf * Vector3.new(sx * half.X, sy * half.Y, sz * half.Z))
if p.Z <= 0 then
return nil
end
minX, minY = math.min(minX, p.X), math.min(minY, p.Y)
maxX, maxY = math.max(maxX, p.X), math.max(maxY, p.Y)
end
end
end
return minX, minY, maxX, maxY
end
local function labelText(info, d)
local bits = {}
if cfg.name then
if info.isPlayer then
bits[#bits + 1] = info.plr.Name
else
bits[#bits + 1] = (info.host == PT.target and "> " or "") .. info.host.Name .. " · " .. P.kindsText(info.acts)
local prompt = info.acts.prompt
if prompt and prompt.Parent and prompt.ActionText ~= "" then
bits[#bits + 1] = prompt.ActionText
end
end
end
if cfg.hp and info.isPlayer and info.hum then
bits[#bits + 1] = string.format("%d/%d", math.floor(info.hum.Health), math.floor(info.hum.MaxHealth))
end
if cfg.dist then
bits[#bits + 1] = string.format("[%d m]", math.floor(d + 0.5))
end
return table.concat(bits, "  ")
end
local function hide(e)
e.label.Visible = false
e.box.Visible = false
e.tracer.Visible = false
if e.isPlayer then
e.barBack.Visible = false
e.arrow.Visible = false
end
end
local function draw()
local cam = workspace.CurrentCamera
if not cam then
return
end
local vp = cam.ViewportSize
local myHrp = Game.hrp()
for _, e in pairs(entries) do
local info = e.info
local anchor = info and (info.isPlayer and info.hrp or info.host)
if not anchor or not anchor.Parent then
hide(e)
else
local pos = anchor.Position
local p = cam:WorldToViewportPoint(pos)
local onScreen = p.Z > 0 and p.X >= 0 and p.X <= vp.X and p.Y >= 0 and p.Y <= vp.Y
local color = colorFor(info)
if not onScreen then
hide(e)
if e.isPlayer and cfg.arrow then
local rel = cam.CFrame:PointToObjectSpace(pos)
local dir = Vector2.new(rel.X, -rel.Y)
dir = dir.Magnitude > 0.001 and dir.Unit or Vector2.new(0, 1)
local at = vp / 2 + dir * (math.min(vp.X, vp.Y) * 0.38)
e.arrow.Position = UDim2.fromOffset(at.X, at.Y)
e.arrow.Rotation = math.deg(math.atan2(dir.X, -dir.Y))
e.arrow.TextColor3 = color
e.arrow.Visible = true
end
else
local cf, size
if info.isPlayer then
cf, size = info.key:GetBoundingBox()
else
cf, size = info.host.CFrame, info.host.Size
end
local minX, minY, maxX, maxY = screenRect(cam, cf, size)
local cx = minX and (minX + maxX) / 2 or p.X
local top = minY or p.Y
local bottom = maxY or p.Y
if e.isPlayer then
e.arrow.Visible = false
end
local d = myHrp and (pos - myHrp.Position).Magnitude or info.dist
local text = labelText(info, d)
e.label.Text = text
e.label.TextColor3 = color
e.label.Position = UDim2.fromOffset(cx, top - 2)
e.label.Visible = text ~= ""
e.box.Visible = cfg.box and minX ~= nil
if e.box.Visible then
e.box.Position = UDim2.fromOffset(minX, minY)
e.box.Size = UDim2.fromOffset(math.max(maxX - minX, 4), math.max(maxY - minY, 4))
e.stroke.Color = color
end
if e.isPlayer then
local hum = info.hum
e.barBack.Visible = cfg.bar and minX ~= nil and hum ~= nil and hum.MaxHealth > 0
if e.barBack.Visible then
local ratio = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
e.barBack.Position = UDim2.fromOffset(minX - 6, minY)
e.barBack.Size = UDim2.fromOffset(3, math.max(maxY - minY, 4))
e.barFill.Size = UDim2.fromScale(1, ratio)
e.barFill.BackgroundColor3 = Color3.fromRGB(255, 60, 60):Lerp(Color3.fromRGB(70, 230, 90), ratio)
end
end
e.tracer.Visible = cfg.tracer
if cfg.tracer then
local from = Vector2.new(vp.X / 2, vp.Y)
local diff = Vector2.new(cx, bottom) - from
local mid = from + diff / 2
e.tracer.Position = UDim2.fromOffset(mid.X, mid.Y)
e.tracer.Size = UDim2.fromOffset(diff.Magnitude, 1)
e.tracer.Rotation = math.deg(math.atan2(diff.Y, diff.X))
e.tracer.BackgroundColor3 = color
end
end
end
end
end
local function step()
if not renderConn then
renderConn = RunService.RenderStepped:Connect(draw)
end
local seen = {}
local used = 0
for _, info in ipairs(wantedList()) do
local key = info.key
seen[key] = true
local e = entries[key]
if not e then
e = build(key, info.isPlayer == true)
entries[key] = e
end
e.info = info
if cfg.chams and used < HL_MAX then
used = used + 1
if not e.hl or not e.hl.Parent then
e.hl = New("Highlight", { Name = "NovaESPHL", Adornee = key, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop }, key)
end
local color = colorFor(info)
e.hl.FillColor = color
e.hl.OutlineColor = color
e.hl.FillTransparency = cfg.fill
elseif e.hl then
pcall(function()
e.hl:Destroy()
end)
e.hl = nil
end
end
for key in pairs(entries) do
if not seen[key] then
destroyEntry(key)
end
end
end
local function stop()
if renderConn then
renderConn:Disconnect()
renderConn = nil
end
clearAll()
P.stop()
end
local espF = Reg.loopFeature({
id = "esp",
name = "ESP",
cat = "vis",
icon = "esp",
desc = T("Players and usable parts: names, boxes, glow, tracers", "Oyuncular ve parçalar: isim, kutu, parlama, çizgi"),
keywords = "esp isim kutu box chams highlight parlama tracer çizgi can parça part oyuncu",
key = "K",
onStop = stop,
}, 0.2, step)
onCleanup(function()
stop()
if gui then
gui:Destroy()
gui = nil
end
end)
local function header(en, tr, adv)
local lbl = Controls.infoRow(espF.optHolder, T(en, tr))
lbl.Font = Enum.Font.GothamBold
if adv then
Reg.advRow(espF, lbl, false)
return
end
espF.rowCount = espF.rowCount + 1
lbl.LayoutOrder = espF.rowCount
end
local function bool(id, key, en, tr, adv)
Reg.addOption(espF, {
id = id,
adv = adv,
name = T(en, tr),
kind = "bool",
default = cfg[key],
onChange = function(v)
cfg[key] = v
end,
})
end
local function number(id, name, min, max, default, step2, apply)
Reg.addOption(espF, { id = id, adv = true, name = name, kind = "number", min = min, max = max, step = step2, default = default, slider = false, onChange = apply })
end
bool("esp_players", "players", "Show players", "Oyuncuları göster")
bool("esp_parts", "parts", "Show usable parts", "Kullanılabilir parçaları göster")
header("— Display (players and parts)", "— Görünüm (oyuncu ve parça)")
bool("esp_name", "name", "Name", "İsim")
bool("esp_dist", "dist", "Distance", "Mesafe")
bool("esp_chams", "chams", "Glow through walls (chams)", "Duvar arkası parlama (chams)")
number("chams_fill", T("Glow fill transparency", "Parlama saydamlığı"), 0, 1, 0.6, 0.05, function(v)
cfg.fill = v
end)
bool("esp_box", "box", "Box", "Kutu")
bool("esp_tracer", "tracer", "Tracer line from screen bottom", "Ekran altından çizgi", true)
header("— Players only", "— Sadece oyuncular", true)
bool("esp_hp", "hp", "Health text", "Can yazısı", true)
bool("esp_bar", "bar", "Health bar", "Can çubuğu", true)
bool("esp_arrow", "arrow", "Arrow for off-screen players", "Ekran dışı oyuncu oku", true)
Reg.addOption(espF, {
id = "esp_color",
name = T("Color", "Renk"),
kind = "choice",
default = "red",
choices = {
{ "red", Color3.fromRGB(255, 60, 60), T("Red", "Kırmızı") },
{ "green", Color3.fromRGB(60, 255, 90), T("Green", "Yeşil") },
{ "blue", Color3.fromRGB(70, 150, 255), T("Blue", "Mavi") },
{ "yellow", Color3.fromRGB(255, 220, 60), T("Yellow", "Sarı") },
{ "cyan", Color3.fromRGB(60, 240, 255), T("Cyan", "Camgöbeği") },
{ "pink", Color3.fromRGB(255, 90, 255), T("Pink", "Pembe") },
{ "white", Color3.fromRGB(255, 255, 255), T("White", "Beyaz") },
},
onChange = function(_, o)
cfg.color = o.data()
end,
})
bool("esp_teamcolor", "teamColor", "Use team color", "Takım rengini kullan", true)
bool("esp_team", "skipTeam", "Skip teammates", "Takım arkadaşını atla", true)
number("esp_max", T("Player max distance (0 = unlimited)", "Oyuncu maks. mesafe (0 = sınırsız)"), 0, 100000, 0, nil, function(v)
cfg.maxDist = v
end)
header("— Parts only", "— Sadece parçalar", true)
number("pesp_dist", T("Part max distance (0 = unlimited)", "Parça maks. mesafe (0 = sınırsız)"), 0, 100000, 80, nil, function(v)
PT.maxDist = v
end)
number("pesp_limit", T("Parts to show (0 = unlimited)", "Gösterilecek parça (0 = sınırsız)"), 0, 5000, 0, nil, function(v)
cfg.partLimit = v
end)
for _, row in ipairs({
{ "pesp_click", "click", "ClickDetector parts", "ClickDetector parçaları" },
{ "pesp_prompt", "prompt", "ProximityPrompt parts", "ProximityPrompt parçaları" },
{ "pesp_touch", "touch", "Touch parts", "Dokunma parçaları" },
{ "pesp_seat", "seat", "Seats", "Koltuklar" },
}) do
local kind = row[2]
Reg.addOption(espF, {
id = row[1],
adv = true,
name = T(row[3], row[4]),
kind = "bool",
default = true,
onChange = function(v)
PT.kinds[kind] = v
end,
})
end
end
-- ─── SERVER POSITION: where the server most likely has your character right now ───
do
local SP_BUF_MAX = 150
local SP_WARN_GAP = 3
local SP_PULL_GAP = 0.5
local SP_COLORS = {
{ "cyan", Color3.fromRGB(60, 240, 255), T("Cyan", "Camgöbeği") },
{ "red", Color3.fromRGB(255, 60, 60), T("Red", "Kırmızı") },
{ "green", Color3.fromRGB(60, 255, 90), T("Green", "Yeşil") },
{ "yellow", Color3.fromRGB(255, 220, 60), T("Yellow", "Sarı") },
{ "white", Color3.fromRGB(245, 245, 245), T("White", "Beyaz") },
}
local spSource, spManualMs = "auto", 100
local spColor = SP_COLORS[1][2]
local spTrans, spSize, spTextOnly = 0.5, 2.5, false
local spWarnStud, spPullOn, spJump = 6, true, 25
local spBuf, spLastHrp = {}, nil
local spGhost, spLabel = nil, nil
local spPing, spPingAt = nil, -1
local spWarnAt, spPullAt = -math.huge, -math.huge
local spPulls = {}
local function spDestroyGhost()
if spGhost then
pcall(function()
spGhost:Destroy()
end)
end
spGhost, spLabel = nil, nil
end
local function spEnsureGhost()
if spGhost and spGhost.Parent then
return spGhost, spLabel
end
spGhost = New("Part", {
Name = "NovaServerGhost",
Shape = Enum.PartType.Ball,
Anchored = true,
CanCollide = false,
CanQuery = false,
CanTouch = false,
CastShadow = false,
Material = Enum.Material.ForceField,
Size = Vector3.new(spSize, spSize, spSize),
Color = spColor,
Transparency = spTrans,
}, workspace)
local gui = New("BillboardGui", {
Name = "NovaServerLabel",
Adornee = spGhost,
AlwaysOnTop = true,
Size = UDim2.fromOffset(230, 22),
StudsOffset = Vector3.new(0, spSize * 0.5 + 1.5, 0),
}, spGhost)
spLabel = New("TextLabel", {
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.fromRGB(12, 12, 16),
BackgroundTransparency = 0.35,
TextColor3 = Color3.new(1, 1, 1),
Font = Enum.Font.GothamMedium,
TextSize = 12,
Text = "",
}, gui)
return spGhost, spLabel
end
local function spDelay(now)
if spSource == "manual" then
return spManualMs / 1000
end
if now - spPingAt >= 0.5 then
spPingAt = now
spPing = readPing()
end
return (spPing or 100) / 1000
end
local function spPosAt(target)
local buf = spBuf
if #buf == 0 then
return nil
end
if target <= buf[1].t then
return buf[1].p
end
for i = #buf - 1, 1, -1 do
local a = buf[i]
if a.t <= target then
local b = buf[i + 1]
local span = b.t - a.t
if span <= 0 then
return a.p
end
local k = math.clamp((target - a.t) / span, 0, 1)
return Vector3.new(
a.p.X + (b.p.X - a.p.X) * k,
a.p.Y + (b.p.Y - a.p.Y) * k,
a.p.Z + (b.p.Z - a.p.Z) * k
)
end
end
return buf[1].p
end
local function spRecordPull(now, jump)
spPulls[#spPulls + 1] = { at = now, jump = jump }
while #spPulls > 10 do
table.remove(spPulls, 1)
end
if now - spPullAt >= SP_PULL_GAP then
spPullAt = now
App.notify(
string.format(
T("Server may have pulled you back (%d-stud jump)", "Sunucu seni geri çekmiş olabilir (%d stud sıçrama)"),
math.floor(jump + 0.5)
),
"warn"
)
end
end
local spLoop = Reg.loopFeature({
id = "server_pos",
name = T("Server position", "Sunucudaki konum"),
cat = "vis",
icon = "chams",
desc = T(
"Ghost where the server probably has you (estimate, based on ping)",
"Sunucunun büyük ihtimalle seni gördüğü yer (tahmini, pinge göre)"
),
keywords = "sunucu server konum position ghost hayalet ping gecikme geri çekme rubber lag",
onStop = function()
spDestroyGhost()
spBuf, spLastHrp, spPulls = {}, nil, {}
end,
}, 0.03, function()
local hrp = Game.hrp()
if not hrp then
spDestroyGhost()
return
end
local now = os.clock()
local pos = hrp.Position
if spLastHrp ~= hrp then
spBuf, spLastHrp = {}, hrp
end
local last = spBuf[#spBuf]
if spPullOn and last and last.tp == Game.tpToken then
local jump = (pos - last.p).Magnitude
if jump > spJump then
spRecordPull(now, jump)
end
end
spBuf[#spBuf + 1] = { t = now, p = pos, tp = Game.tpToken }
while #spBuf > SP_BUF_MAX do
table.remove(spBuf, 1)
end
local delay = spDelay(now)
local samplePos = spPosAt(now - delay)
local ghost, label = spEnsureGhost()
ghost.Size = Vector3.new(spSize, spSize, spSize)
ghost.Color = spColor
ghost.Transparency = spTextOnly and 1 or spTrans
ghost.Position = samplePos
local dist = (samplePos - pos).Magnitude
local text = string.format(
T("~%d studs behind · %dms", "~%d stud geride · %dms"),
math.floor(dist + 0.5),
math.floor(delay * 1000 + 0.5)
)
if #spPulls > 0 then
text = text .. string.format("  ·  %s %d", T("pulls", "geri çekme"), #spPulls)
end
label.Text = text
if dist > spWarnStud and now - spWarnAt >= SP_WARN_GAP then
spWarnAt = now
App.notify(
string.format(T("Server sees you %d studs behind", "Sunucu seni %d stud geride görüyor"), math.floor(dist + 0.5)),
"warn"
)
end
end)
Reg.addOption(spLoop, {
id = "sp_src",
name = T("Delay source", "Gecikme kaynağı"),
kind = "choice",
default = "auto",
choices = {
{ "auto", nil, T("Auto (ping)", "Otomatik (ping)") },
{ "manual", nil, T("Manual", "Elle") },
},
onChange = function(v)
spSource = v
end,
})
Reg.addOption(spLoop, {
id = "sp_delay",
name = T("Manual delay (ms)", "Elle gecikme (ms)"),
kind = "number",
min = 0,
max = 500,
step = 5,
default = 100,
onChange = function(v)
spManualMs = v
end,
})
Reg.addOption(spLoop, {
id = "sp_color",
name = T("Color", "Renk"),
kind = "choice",
default = "cyan",
choices = SP_COLORS,
onChange = function(_, o)
local c = o.data()
if c then
spColor = c
end
end,
})
Reg.addOption(spLoop, {
id = "sp_trans",
adv = true,
name = T("Transparency", "Saydamlık"),
kind = "number",
min = 0,
max = 1,
step = 0.05,
default = 0.5,
onChange = function(v)
spTrans = v
end,
})
Reg.addOption(spLoop, {
id = "sp_size",
adv = true,
name = T("Size (studs)", "Boyut (stud)"),
kind = "number",
min = 1,
max = 6,
step = 0.5,
default = 2.5,
onChange = function(v)
spSize = v
end,
})
Reg.addOption(spLoop, {
id = "sp_textonly",
adv = true,
name = T("Text only (no ghost)", "Sadece yazı (hayalet yok)"),
kind = "bool",
default = false,
onChange = function(v)
spTextOnly = v
end,
})
Reg.addOption(spLoop, {
id = "sp_warn",
adv = true,
name = T("Distance warning (studs)", "Uzaklık uyarısı (stud)"),
kind = "number",
min = 0,
max = 50,
step = 1,
default = 6,
onChange = function(v)
spWarnStud = v
end,
})
Reg.addOption(spLoop, {
id = "sp_pull",
adv = true,
name = T("Pull-back detection", "Geri çekme algılama"),
kind = "bool",
default = true,
onChange = function(v)
spPullOn = v
end,
})
Reg.addOption(spLoop, {
id = "sp_jump",
adv = true,
name = T("Pull-back jump (studs)", "Geri çekme sıçraması (stud)"),
kind = "number",
min = 5,
max = 80,
step = 1,
default = 25,
onChange = function(v)
spJump = v
end,
})
end
-- ─── VISUALS: LIGHTING, FPS BOOSTER, CAMERA ───
-- ─── FullBright: removes darkness and fog while on ───
do
local fb = { bright = 2, clock = 14 }
local saved = nil
local savedAtmo = nil
local function apply()
if not saved then
saved = {}
for _, prop in ipairs({ "Ambient", "OutdoorAmbient", "Brightness", "ClockTime", "FogEnd", "GlobalShadows" }) do
saved[prop] = Lighting[prop]
end
local atmo = Lighting:FindFirstChildOfClass("Atmosphere")
if atmo then
savedAtmo = { obj = atmo, density = atmo.Density, haze = atmo.Haze }
end
end
local want = {
Ambient = Color3.fromRGB(255, 255, 255),
OutdoorAmbient = Color3.fromRGB(255, 255, 255),
Brightness = fb.bright,
ClockTime = fb.clock,
FogEnd = 100000,
GlobalShadows = false,
}
for prop, value in pairs(want) do
if Lighting[prop] ~= value then
Lighting[prop] = value
end
end
if savedAtmo and savedAtmo.obj.Parent then
savedAtmo.obj.Density = 0
savedAtmo.obj.Haze = 0
end
end
local function restore()
if saved then
for prop, value in pairs(saved) do
pcall(function()
Lighting[prop] = value
end)
end
saved = nil
end
if savedAtmo and savedAtmo.obj.Parent then
savedAtmo.obj.Density = savedAtmo.density
savedAtmo.obj.Haze = savedAtmo.haze
end
savedAtmo = nil
end
local f = Reg.loopFeature({
id = "fullbright",
name = "FullBright",
cat = "vis",
icon = "lght",
desc = T("Removes darkness and fog", "Karanlığı ve sisi kaldırır"),
keywords = "aydınlık karanlık gece sis fog dark",
key = "L",
onStop = restore,
}, 0.5, apply)
Reg.addOption(f, {
id = "fb_bright",
name = T("Brightness", "Parlaklık"),
kind = "number",
min = 0.5,
max = 6,
step = 0.25,
default = 2,
onChange = function(v)
fb.bright = v
end,
})
Reg.addOption(f, {
id = "fb_clock",
name = T("Clock (0-24)", "Saat (0-24)"),
kind = "number",
min = 0,
max = 24,
step = 0.5,
default = 14,
onChange = function(v)
fb.clock = v
end,
})
end
-- ─── Mobile FPS booster: switches effects off, fully reversible ───
do
local orig = setmetatable({}, { __mode = "k" })
local mode = "light"
local boosterOn = false
local token = 0
local addedBag = newBag()
local savedShadows, savedQuality = nil, nil
local function remember(obj, props)
if orig[obj] == nil then
local s = {}
for _, prop in ipairs(props) do
s[prop] = obj[prop]
end
orig[obj] = s
end
end
local function optimize(obj)
if
obj:IsA("ParticleEmitter")
or obj:IsA("Trail")
or obj:IsA("Beam")
or obj:IsA("Smoke")
or obj:IsA("Fire")
or obj:IsA("Sparkles")
or obj:IsA("PostEffect")
then
remember(obj, { "Enabled" })
obj.Enabled = false
elseif mode == "strong" then
if obj:IsA("Decal") then
remember(obj, { "Transparency" })
obj.Transparency = 1
elseif obj:IsA("BasePart") and not obj:IsA("Terrain") then
remember(obj, { "Material", "Reflectance", "CastShadow" })
obj.Material = Enum.Material.SmoothPlastic
obj.Reflectance = 0
obj.CastShadow = false
end
end
end
local function restoreAll()
for inst, props in pairs(orig) do
for prop, value in pairs(props) do
pcall(function()
inst[prop] = value
end)
end
end
table.clear(orig)
if savedShadows ~= nil then
Lighting.GlobalShadows = savedShadows
savedShadows = nil
end
if savedQuality ~= nil then
pcall(function()
settings().Rendering.QualityLevel = savedQuality
end)
savedQuality = nil
end
end
local function stop()
token = token + 1
addedBag.clear()
restoreAll()
end
local function start()
token = token + 1
local mine = token
addedBag.clear()
if savedShadows == nil then
savedShadows = Lighting.GlobalShadows
end
Lighting.GlobalShadows = false
if savedQuality == nil then
pcall(function()
savedQuality = settings().Rendering.QualityLevel
settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)
end
addedBag.add(workspace.DescendantAdded:Connect(function(obj)
if boosterOn then
optimize(obj)
end
end))
for _, obj in ipairs(Lighting:GetChildren()) do
optimize(obj)
end
local count = 0
for _, obj in ipairs(workspace:GetDescendants()) do
if mine ~= token then
return
end
optimize(obj)
count = count + 1
if count % 400 == 0 then
task.wait()
end
end
end
onCleanup(function()
boosterOn = false
stop()
end)
local f = Reg.addFeature({
id = "fpsboost",
name = T("Mobile FPS Booster", "Mobil FPS Artırıcı"),
cat = "vis",
icon = "fpsboost",
desc = T("Turns off effects, boosts FPS", "Efektleri kapatır, FPS artırır"),
keywords = "fps artır performans grafik boost performance",
run = function(state)
boosterOn = state
if state then
start()
else
stop()
end
end,
})
Reg.addOption(f, {
id = "fps_mode",
name = T("Level (applied while on)", "Seviye (açıkken uygulanır)"),
kind = "choice",
default = "light",
choices = {
{ "light", nil, T("Light", "Hafif") },
{ "strong", nil, T("Strong", "Güçlü") },
},
onChange = function(v)
mode = v
if boosterOn then
stop()
boosterOn = true
task.spawn(start)
end
end,
})
end
-- ─── Camera: field of view ───
do
local fov = 90
local savedFov = nil
local f = Reg.loopFeature({
id = "fov",
name = "FOV",
cat = "vis",
icon = "fov",
desc = T("Camera field of view", "Kamera görüş açısı"),
keywords = "fov görüş açısı kamera zoom camera",
onStop = function()
local cam = workspace.CurrentCamera
if cam and savedFov then
cam.FieldOfView = savedFov
end
savedFov = nil
end,
}, 0.1, function()
local cam = workspace.CurrentCamera
if cam then
if savedFov == nil then
savedFov = cam.FieldOfView
end
if cam.FieldOfView ~= fov then
cam.FieldOfView = fov
end
end
end)
Reg.addOption(f, {
id = "fov_val",
name = T("Field of view (30-120)", "Görüş açısı (30-120)"),
kind = "number",
min = 30,
max = 120,
default = 90,
onChange = function(v)
fov = v
end,
})
end
-- ─── Camera: unlimited zoom ───
do
local savedZoom = nil
local zoomMax = 100000
local zoomF = Reg.addFeature({
id = "zoom",
name = T("Unlimited Zoom", "Sınırsız Zoom"),
cat = "vis",
icon = "zoom",
desc = T("Removes the camera distance limit", "Kamera uzaklık sınırını kaldırır"),
keywords = "zoom uzaklık kamera distance",
run = function(state)
if state then
savedZoom = { max = lp.CameraMaxZoomDistance, min = lp.CameraMinZoomDistance }
lp.CameraMaxZoomDistance = zoomMax
lp.CameraMinZoomDistance = 0
elseif savedZoom then
lp.CameraMaxZoomDistance = savedZoom.max
lp.CameraMinZoomDistance = savedZoom.min
savedZoom = nil
end
end,
})
Reg.addOption(zoomF, {
id = "zoom_max",
name = T("Max distance", "Maks. mesafe"),
kind = "number",
min = 20,
max = 100000,
step = 100,
default = 100000,
onChange = function(v)
zoomMax = v
if savedZoom then
lp.CameraMaxZoomDistance = v
end
end,
})
end
-- ─── Freecam: detaches the camera from the character so it can fly freely ───
do
local fc = { speed = 60, sens = 4 }
local PITCH_LIMIT = 1.4
local on = false
local saved = nil
local links = {}
local yaw, pitch = 0, 0
local pos = Vector3.new()
local lift = 0
local glide = nil
local prevView = nil
local mouseLook = false
local lookTouch = nil
local rightTouches = {}
local fcF
local function link(conn)
links[#links + 1] = conn
return conn
end
local function dropLinks()
for _, c in ipairs(links) do
pcall(function()
c:Disconnect()
end)
end
links = {}
end
local function anglesOf(cf)
local look = cf.LookVector
return math.atan2(-look.X, -look.Z), math.asin(math.clamp(look.Y, -1, 1))
end
local function viewOf(y, p)
return CFrame.new(pos) * CFrame.Angles(0, y, 0) * CFrame.Angles(p, 0, 0)
end
local function lerpAngle(a, b, t)
local d = (b - a) % (2 * math.pi)
if d > math.pi then
d = d - 2 * math.pi
end
return a + d * t
end
local function rightTouchCount()
local n = 0
for _ in pairs(rightTouches) do
n = n + 1
end
return n
end
local function turn(delta)
glide = nil
yaw = yaw - delta.X * 0.005 * fc.sens
pitch = math.clamp(pitch - delta.Y * 0.005 * fc.sens, -PITCH_LIMIT, PITCH_LIMIT)
end
local function glideTo(cf, duration)
local ty, tp = anglesOf(cf)
glide = {
fromPos = pos,
toPos = cf.Position,
fromYaw = yaw,
toYaw = ty,
fromPitch = pitch,
toPitch = math.clamp(tp, -PITCH_LIMIT, PITCH_LIMIT),
t = 0,
dur = math.max(0.2, duration or 0.8),
}
end
local function stopCam()
on = false
dropLinks()
glide, prevView = nil, nil
mouseLook, lookTouch, lift = false, nil, 0
rightTouches = {}
local cam = workspace.CurrentCamera
if cam then
cam.CameraType = (saved and saved.type) or Enum.CameraType.Custom
local hum = Game.hum()
if hum then
cam.CameraSubject = hum
elseif saved and saved.subject and saved.subject.Parent then
cam.CameraSubject = saved.subject
end
end
Game.wantAnchor("freecam", false, Game.hrp())
if saved and saved.hrp and saved.hrp.Parent and next(Game.anchorReasons) == nil and Game.moveCount == 0 then
saved.hrp.Anchored = saved.anchored
end
saved = nil
end
local function startCam()
local cam = workspace.CurrentCamera
local hrp = Game.hrp()
if not cam or not hrp or not Game.hum() then
error(T("Freecam needs a character", "Serbest kamera için karakter gerekli"), 0)
end
dropLinks()
saved = { type = cam.CameraType, subject = cam.CameraSubject, hrp = hrp, anchored = hrp.Anchored }
yaw, pitch = anglesOf(cam.CFrame)
pitch = math.clamp(pitch, -PITCH_LIMIT, PITCH_LIMIT)
pos = cam.CFrame.Position
lift, glide, prevView = 0, nil, nil
Game.wantAnchor("freecam", Game.custom().freecamStill ~= false, hrp)
cam.CameraType = Enum.CameraType.Scriptable
on = true
link(lp.CharacterAdded:Connect(function(char)
local root = char:WaitForChild("HumanoidRootPart", 10)
if on and root and saved then
saved.hrp = root
saved.anchored = false
Game.wantAnchor("freecam", Game.custom().freecamStill ~= false, root)
end
end))
link(RunService.RenderStepped:Connect(function(dt)
local c = workspace.CurrentCamera
if not on or not c then
return
end
local look = CFrame.Angles(0, yaw, 0) * CFrame.Angles(pitch, 0, 0)
local move = Vector3.zero
if App.isMobile then
local hum = Game.hum()
local stick = hum and hum.MoveDirection or Vector3.zero
local flatForward = Vector3.new(look.LookVector.X, 0, look.LookVector.Z)
if stick.Magnitude > 0.01 and flatForward.Magnitude > 0.001 then
local forwardAmount = stick:Dot(flatForward.Unit)
local sideAmount = stick:Dot(look.RightVector)
move = look.LookVector * forwardAmount + look.RightVector * sideAmount
end
else
local dir = Vector3.zero
if UserInputService:IsKeyDown(Enum.KeyCode.W) then
dir = dir + look.LookVector
end
if UserInputService:IsKeyDown(Enum.KeyCode.S) then
dir = dir - look.LookVector
end
if UserInputService:IsKeyDown(Enum.KeyCode.D) then
dir = dir + look.RightVector
end
if UserInputService:IsKeyDown(Enum.KeyCode.A) then
dir = dir - look.RightVector
end
if UserInputService:IsKeyDown(Enum.KeyCode.E) or UserInputService:IsKeyDown(Enum.KeyCode.Space) then
dir = dir + Vector3.yAxis
end
if UserInputService:IsKeyDown(Enum.KeyCode.Q) or UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
dir = dir - Vector3.yAxis
end
if dir.Magnitude > 0.01 then
move = dir.Unit
end
end
local height = lift
lift = 0
if glide and (move.Magnitude > 0.01 or height ~= 0) then
glide = nil
end
if glide then
glide.t = glide.t + dt
local a = math.min(glide.t / glide.dur, 1)
local e = 1 - (1 - a) ^ 3
pos = glide.fromPos:Lerp(glide.toPos, e)
yaw = lerpAngle(glide.fromYaw, glide.toYaw, e)
pitch = glide.fromPitch + (glide.toPitch - glide.fromPitch) * e
if a >= 1 then
glide = nil
end
else
pos = pos + move * (fc.speed * dt) + Vector3.new(0, height, 0)
end
c.CFrame = CFrame.new(pos) * CFrame.Angles(0, yaw, 0) * CFrame.Angles(pitch, 0, 0)
end))
link(UserInputService.InputBegan:Connect(function(input, gp)
if gp or not on then
return
end
if input.UserInputType == Enum.UserInputType.MouseButton2 then
mouseLook = true
elseif input.UserInputType == Enum.UserInputType.Touch and App.isMobile then
local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1, 1)
if input.Position.X > vp.X / 2 then
rightTouches[input] = true
if lookTouch == nil then
lookTouch = input
end
end
end
end))
link(UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton2 then
mouseLook = false
elseif input.UserInputType == Enum.UserInputType.Touch and rightTouches[input] then
rightTouches[input] = nil
if input == lookTouch then
lookTouch = nil
for other in pairs(rightTouches) do
lookTouch = other
break
end
end
end
end))
link(UserInputService.InputChanged:Connect(function(input)
if not on then
return
end
if input.UserInputType == Enum.UserInputType.MouseWheel then
if not (App.overWindow and App.overWindow()) then
lift = lift + input.Position.Z * 3 * (fc.speed / 60)
end
elseif input.UserInputType == Enum.UserInputType.MouseMovement then
if mouseLook then
turn(input.Delta)
end
elseif input.UserInputType == Enum.UserInputType.Touch and rightTouches[input] then
if rightTouchCount() >= 2 then
lift = lift - input.Delta.Y * 0.05 * (fc.speed / 60)
elseif input == lookTouch then
turn(input.Delta)
end
end
end))
end
onCleanup(function()
if on or saved then
stopCam()
end
end)
fcF = Reg.addFeature({
id = "freecam",
name = T("Freecam", "Serbest kamera"),
cat = "vis",
icon = "freecam",
desc = T("Fly the camera around freely", "Kamerayı serbestçe uçur"),
keywords = "freecam serbest kamera fly camera uç",
run = function(state)
if state then
startCam()
else
stopCam()
end
end,
})
Reg.addOption(fcF, {
id = "fc_speed",
name = T("Speed", "Hız"),
kind = "number",
min = 10,
max = 300,
step = 5,
default = 60,
onChange = function(v)
fc.speed = v
end,
})
Reg.addOption(fcF, {
id = "fc_sens",
name = T("Look sensitivity", "Bakış hassasiyeti"),
kind = "number",
min = 1,
max = 10,
step = 0.5,
default = 4,
onChange = function(v)
fc.sens = v
end,
})
Core.freecam = {
isOn = function()
return on
end,
position = function()
if on then
return pos
end
return nil
end,
view = function()
if on then
return viewOf(yaw, pitch)
end
return nil
end,
toggle = function(state)
fcF.set(state == true)
end,
preview = function(cf)
if not on then
fcF.set(true)
end
if not on then
error(T("Freecam needs a character", "Serbest kamera için karakter gerekli"), 0)
end
if not prevView then
prevView = viewOf(yaw, pitch)
end
glideTo(cf, 0.9)
end,
back = function()
if not on then
error(T("Turn on freecam first", "Önce serbest kamerayı aç"), 0)
end
if not prevView then
error(T("No earlier view to go back to", "Dönülecek önceki görünüm yok"), 0)
end
glideTo(prevView, 0.9)
prevView = nil
end,
}
end
Loader.step(5, Loader.text("Loading features...", "Özellikler yükleniyor..."))
ICON_DEFS.clicker = { badge = "CLK" }
ICON_DEFS.instant = { badge = "INS" }
ICON_DEFS.prompt = { badge = "PRM" }
ICON_DEFS.equip = { badge = "EQP" }
ICON_DEFS.btools = { badge = "BTL" }
ICON_DEFS.undo = { badge = "UND" }
ICON_DEFS.tptool = { badge = "TPT" }
ICON_DEFS.afk = { badge = "AFK" }
ICON_DEFS.cp = { badge = "CHK" }
ICON_DEFS.cpsave = { badge = "SAV" }
ICON_DEFS.cplast = { badge = "LST" }
ICON_DEFS.cpmark = { badge = "MRK" }
ICON_DEFS.cpresp = { badge = "RSP" }
ICON_DEFS.mapcfg = { badge = "MCF" }
ICON_DEFS.invis = { badge = "INV" }
ICON_DEFS.nocol = { badge = "NOC" }
ICON_DEFS.dmg = { badge = "DMG" }
ICON_DEFS.rejoin = { badge = "RJN" }
ICON_DEFS.srvhop = { badge = "HOP" }
ICON_DEFS.srvinfo = { badge = "SRV" }
ICON_DEFS.fpscap = { badge = "CAP" }
ICON_DEFS.resetchar = { badge = "RST" }
ICON_DEFS.leave = { badge = "EXT" }
-- ─── TOOLS ───
-- ─── Auto clicker: keeps using the held tool ───
do
local delay = 0.1
local f = Reg.loopFeature({
id = "autoclicker",
name = T("Auto Tool Use", "Otomatik Alet Kullanımı"),
cat = "tool",
icon = "clicker",
desc = T("Keeps using the held tool", "Eldeki aleti sürekli kullanır"),
keywords = "otomatik tıkla alet kullan click tool",
}, function()
return delay
end, function()
local char = lp.Character
local tool = char and char:FindFirstChildOfClass("Tool")
if tool then
tool:Activate()
end
end)
Reg.addOption(f, {
id = "click_delay",
name = T("Delay (sec)", "Gecikme (sn)"),
kind = "number",
min = 0.03,
max = 5,
step = 0.01,
default = 0.1,
onChange = function(v)
delay = v
end,
})
end
-- ─── Server browser: every public server of this game, sorting, join, and finding a player ───
do
local SV = { list = {}, busy = false, found = nil, last = nil, limit = 20 }
local SHOW_STEP = 20
local refreshLoop = newLoop("ServerBrowser")
local SV_DEFAULTS = { sort = "players_asc", pages = 3, hideFull = true, autoRefresh = "off" }
for k, v in pairs(SV_DEFAULTS) do
if Store.data.servers[k] == nil then
Store.data.servers[k] = v
end
end
local function settings()
return Store.data.servers
end
local function setSetting(key, value)
settings()[key] = value
Store.queue()
end
local function httpRequest(opts)
local req = request or http_request or (syn and syn.request)
if type(req) ~= "function" then
return nil, T("This executor cannot make web requests", "Bu executor web isteği yapamıyor")
end
local ok, res = pcall(req, opts)
if not ok or type(res) ~= "table" then
return nil, T("The request failed", "İstek başarısız oldu")
end
if res.StatusCode == 429 then
return nil, T("Too many requests, wait a moment", "Çok fazla istek, biraz bekle")
end
if type(res.StatusCode) == "number" and (res.StatusCode < 200 or res.StatusCode >= 300) then
return nil, string.format(T("Server answered %d", "Sunucu %d yanıtı verdi"), res.StatusCode)
end
return res.Body
end
local SORTS = {
players_asc = function(a, b)
return a.playing < b.playing
end,
players_desc = function(a, b)
return a.playing > b.playing
end,
free_desc = function(a, b)
return (a.maxPlayers - a.playing) > (b.maxPlayers - b.playing)
end,
ping_asc = function(a, b)
return (a.ping or 9999) < (b.ping or 9999)
end,
fps_desc = function(a, b)
return (a.fps or 0) > (b.fps or 0)
end,
}
local function fetch(pages)
local out, cursor = {}, nil
for _ = 1, pages do
local url = string.format("https://games.roblox.com/v1/games/%.0f/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
if cursor then
url = url .. "&cursor=" .. HttpService:UrlEncode(cursor)
end
local body, err = httpRequest({ Url = url, Method = "GET" })
if not body then
if #out > 0 then
break
end
return nil, err
end
local ok, data = pcall(function()
return HttpService:JSONDecode(body)
end)
if not ok or type(data) ~= "table" then
return nil, T("The server list could not be read", "Sunucu listesi okunamadı")
end
for _, s in ipairs(data.data or {}) do
out[#out + 1] = s
end
cursor = data.nextPageCursor
if not cursor then
break
end
task.wait(0.4)
end
return out
end
local function rememberJoin(jobId)
local s = settings()
local fresh = { { id = jobId, at = os.date("%d.%m %H:%M") } }
for _, e in ipairs(type(s.recent) == "table" and s.recent or {}) do
if type(e) == "table" and e.id ~= jobId and #fresh < 6 then
fresh[#fresh + 1] = e
end
end
s.recent = fresh
Store.queue()
end
local function joinServer(jobId)
if jobId == game.JobId then
error(T("You are already in this server", "Zaten bu sunucudasın"), 0)
end
rememberJoin(jobId)
App.logEvent("server", T("Joining server: ", "Sunucuya katılınıyor: ") .. string.sub(tostring(jobId), 1, 8))
TeleportService:TeleportToPlaceInstance(game.PlaceId, jobId, lp)
App.notify(T("Joining the server...", "Sunucuya katılınıyor..."), "info")
end
function SV.paint()
if SV.status then
if SV.busy then
SV.status.Text = T("Loading servers...", "Sunucular yükleniyor...")
elseif SV.last then
SV.status.Text = string.format(T("%d servers  ·  updated %s", "%d sunucu  ·  güncellendi %s"), #SV.list, SV.last)
else
SV.status.Text = T("Press Refresh to load the servers", "Sunucuları yüklemek için Yenile'ye bas")
end
end
end
function SV.rebuildList()
local holder = SV.listGroup
if not holder then
return
end
for _, child in ipairs(holder:GetChildren()) do
if child:IsA("GuiObject") then
child:Destroy()
end
end
local recent = settings().recent
if type(recent) == "table" and #recent > 0 then
caption({
Text = T("Recently joined", "Son girilenler"),
Size = UDim2.new(1, -12, 0, 18),
TextSize = 10,
LayoutOrder = -20,
}, holder)
for i, e in ipairs(recent) do
if type(e) == "table" and type(e.id) == "string" then
local row = New("Frame", { LayoutOrder = -19 + i, Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1 }, holder)
local card = New("Frame", { Size = UDim2.new(1, 0, 1, -4), BorderSizePixel = 0 }, row)
Theme.bind(card, "BackgroundColor3", "Card")
Corner(card, 10)
caption({
Text = string.format("%s  ·  %s", string.sub(e.id, 1, 8), tostring(e.at or "")),
Size = UDim2.new(1, -110, 1, 0),
Position = UDim2.fromOffset(10, 0),
TextSize = 11,
}, card)
local here = e.id == game.JobId
local again = Make.button({
Size = UDim2.fromOffset(92, 28),
Position = UDim2.new(1, -98, 0.5, -14),
Text = here and T("Here", "Burada") or T("Join", "Katıl"),
TextSize = 12,
ripple = false,
}, card)
Corner(again, 8)
if not here then
again.MouseButton1Click:Connect(function()
guard(T("Join", "Katıl"), joinServer, e.id)
end)
end
end
end
end
local shown = {}
for _, s in ipairs(SV.list) do
if not (settings().hideFull and s.playing >= s.maxPlayers) then
shown[#shown + 1] = s
end
end
local favs = settings().favs
if type(favs) ~= "table" then
favs = {}
settings().favs = favs
end
local byOrder = SORTS[settings().sort] or SORTS.players_asc
table.sort(shown, function(a, b)
local fa, fb = favs[a.id] == true, favs[b.id] == true
if fa ~= fb then
return fa
end
return byOrder(a, b)
end)
if #shown == 0 then
caption({
Text = SV.last and T("No servers match the filters.", "Filtrelere uyan sunucu yok.") or T("No servers loaded yet.", "Henüz sunucu yüklenmedi."),
Size = UDim2.new(1, -12, 0, 30),
TextSize = 11,
LayoutOrder = 0,
}, holder)
return
end
local visible = math.min(#shown, SV.limit)
caption({
Text = string.format(T("Showing %d of %d", "%d / %d gösteriliyor"), visible, #shown),
Size = UDim2.new(1, -12, 0, 18),
TextSize = 10,
LayoutOrder = 0,
}, holder)
for i = 1, visible do
local s = shown[i]
local row = New("Frame", { LayoutOrder = i, Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1 }, holder)
local isHere = s.id == game.JobId
caption({
Text = string.format(T("%d / %d players%s", "%d / %d oyuncu%s"), s.playing, s.maxPlayers, isHere and T("  ·  this server", "  ·  bu sunucu") or ""),
Size = UDim2.new(1, -150, 0, 18),
Position = UDim2.fromOffset(4, 2),
TextSize = 12,
}, row)
caption({
Text = string.format(T("ping %.0f ms  ·  FPS %.0f  ·  %s", "ping %.0f ms  ·  FPS %.0f  ·  %s"), s.ping or 0, s.fps or 0, string.sub(s.id, 1, 8)),
Size = UDim2.new(1, -150, 0, 16),
Position = UDim2.fromOffset(4, 22),
TextSize = 10,
}, row)
local join = Make.button({
Size = UDim2.fromOffset(92, 30),
Position = UDim2.new(1, -96, 0, 10),
Text = isHere and T("Here", "Burada") or T("Join", "Katıl"),
TextSize = 12,
ripple = false,
}, row)
Corner(join, 8)
local starred = favs[s.id] == true
local star = Make.button({
Size = UDim2.fromOffset(34, 30),
Position = UDim2.new(1, -140, 0, 10),
Text = starred and "{i:star_on|Star}" or "{i:star|Dim}",
TextSize = 16,
TextColor3 = starred and Theme.Star or Theme.Dim,
ripple = false,
}, row)
Corner(star, 8)
star.MouseButton1Click:Connect(function()
favs[s.id] = (not starred) and true or nil
Store.queue()
SV.rebuildList()
end)
if not isHere then
join.MouseButton1Click:Connect(function()
guard(T("Join", "Katıl"), joinServer, s.id)
end)
end
end
local left = #shown - visible
if left > 0 then
local _, moreRow = Controls.buttonRow(holder, string.format(T("Show %d more", "%d tane daha göster"), math.min(SHOW_STEP, left)), function()
SV.limit = SV.limit + SHOW_STEP
SV.rebuildList()
end)
moreRow.LayoutOrder = visible + 1
end
end
function SV.refresh()
if SV.busy then
return
end
SV.busy = true
SV.paint()
task.spawn(function()
local okFetch, list, err = pcall(fetch, math.max(1, math.floor(tonumber(settings().pages) or 3)))
if not okFetch then
list, err = nil, list
end
SV.busy = false
if list then
SV.list = list
SV.last = os.date("%H:%M:%S")
SV.limit = SHOW_STEP
SV.rebuildList()
else
App.notify(err or T("Could not load the servers", "Sunucular yüklenemedi"), "err")
end
SV.paint()
end)
end
function SV.applyAutoRefresh()
refreshLoop.stop()
local choice = settings().autoRefresh
if choice ~= "off" then
refreshLoop.start(tonumber(choice) or 60, function()
SV.refresh()
end)
end
end
function SV.search(name)
name = trim(name or "")
if name == "" then
error(T("Type a username first", "Önce bir kullanıcı adı yaz"), 0)
end
local lower = string.lower(name)
if string.lower(lp.Name) == lower then
SV.showResult(lp.Name, { state = T("This is you", "Bu sensin"), gameId = game.JobId })
return
end
for _, plr in ipairs(Players:GetPlayers()) do
if string.lower(plr.Name) == lower then
SV.showResult(plr.Name, { state = T("In this server", "Bu sunucuda"), gameId = game.JobId })
return
end
end
local okFriends, friends = pcall(function()
return lp:GetFriendsOnline(200)
end)
if okFriends and type(friends) == "table" then
for _, fr in ipairs(friends) do
local fname = fr.UserName or fr.Username or ""
if string.lower(fname) == lower then
local gameId = fr.GameId or ""
local here = gameId ~= "" and gameId == game.JobId
local sameGame = fr.PlaceId == game.PlaceId
local state
if here then
state = T("Friend, in this server", "Arkadaş, bu sunucuda")
elseif sameGame and gameId ~= "" then
state = T("Friend, in this game (another server)", "Arkadaş, bu oyunda (başka sunucu)")
elseif fr.PlaceId and fr.PlaceId ~= 0 then
state = T("Friend, playing another game", "Arkadaş, başka bir oyunda")
else
state = T("Friend, online (not in a game)", "Arkadaş, çevrimiçi (oyunda değil)")
end
SV.showResult(fname, { state = state, gameId = gameId, joinable = sameGame and gameId ~= "" and not here })
return
end
end
end
SV.showResult(name, { state = T("Searching...", "Aranıyor...") })
task.spawn(function()
local ok, userId = pcall(function()
return Players:GetUserIdFromNameAsync(name)
end)
if not ok then
SV.showResult(name, { state = T("No user with that name", "Bu adla kullanıcı yok") })
return
end
local body, err = httpRequest({
Url = "https://presence.roblox.com/v1/presence/users",
Method = "POST",
Headers = { ["Content-Type"] = "application/json" },
Body = HttpService:JSONEncode({ userIds = { userId } }),
})
if not body then
local msg = tostring(err or "")
if string.find(msg, "401") or string.find(msg, "403") then
msg = T("Not visible from here. Only online friends and players in this server can be found.", "Buradan görünmüyor. Yalnızca çevrimiçi arkadaşlar ve bu sunucudaki oyuncular bulunabilir.")
end
SV.showResult(name, { state = msg })
return
end
local decoded, data = pcall(function()
return HttpService:JSONDecode(body)
end)
local presence = decoded and type(data) == "table" and data.userPresences and data.userPresences[1]
if not presence then
SV.showResult(name, { state = T("Presence is not available", "Çevrimiçi durum alınamadı") })
return
end
local gameId = presence.gameId or ""
SV.showResult(name, {
state = presence.userPresenceType == 2 and T("In a game", "Bir oyunda") or T("Not in a game", "Oyunda değil"),
gameId = gameId,
joinable = presence.placeId == game.PlaceId and gameId ~= "" and gameId ~= game.JobId,
})
end)
end
function SV.showResult(title, info)
local holder = SV.resultGroup
if not holder then
return
end
for _, child in ipairs(holder:GetChildren()) do
if child:IsA("GuiObject") then
child:Destroy()
end
end
caption({ Text = title, Size = UDim2.new(1, -12, 0, 20), TextSize = 12, TextWrapped = true }, holder)
caption({ Text = info.state or "", Size = UDim2.new(1, -12, 0, 30), TextSize = 11, TextWrapped = true }, holder)
if info.gameId and info.gameId ~= "" then
caption({ Text = T("Server id: ", "Sunucu id: ") .. string.sub(info.gameId, 1, 8), Size = UDim2.new(1, -12, 0, 16), TextSize = 10 }, holder)
end
if info.joinable then
Controls.buttonRow(holder, T("Join their server", "Onun sunucusuna katıl"), function()
guard(T("Join", "Katıl"), joinServer, info.gameId)
end, "accent")
end
end
local page = Pages.create("servers", T("{i:srvhop}Servers", "{i:srvhop}Sunucular"))
local sc = Pages.scroll(page.body)
Pages.title(sc, T("  STATUS", "  DURUM"), 1)
local gTop = Pages.group(sc, 2)
SV.status = caption({ Size = UDim2.new(1, -12, 0, 20), Position = UDim2.fromOffset(6, 0), TextSize = 11, TextWrapped = true, LayoutOrder = 1 }, gTop)
local _, refreshRow = Controls.buttonRow(gTop, T("{i:refresh}Refresh", "{i:refresh}Yenile"), function()
guard(T("Refresh", "Yenile"), SV.refresh)
end, "accent")
refreshRow.LayoutOrder = 2
local function actionRow(order, text, fn)
local _, row = Controls.buttonRow(gTop, text, fn)
row.LayoutOrder = order
end
actionRow(3, T("{i:refresh}Rejoin this server", "{i:refresh}Bu sunucuya yeniden gir"), function()
Reg.run("rejoin")
end)
actionRow(4, T("{i:srvhop}Server hop", "{i:srvhop}Sunucu değiştir"), function()
Reg.run("serverhop")
end)
actionRow(5, T("{i:link}Copy join code", "{i:link}Katılma kodunu kopyala"), function()
Reg.run("copy_join")
end)
actionRow(6, T("{i:link}Join by Job ID", "{i:link}Job ID ile katıl"), function()
Pages.open("joinid")
end)
Pages.title(sc, T("  SETTINGS", "  AYARLAR"), 3)
local gSet = Pages.group(sc, 4)
local sortCtl = Controls.choiceRow(gSet, {
name = T("Sort by", "Sırala"),
choices = {
{ "players_asc", nil, T("Fewest players", "En az oyuncu") },
{ "players_desc", nil, T("Most players", "En çok oyuncu") },
{ "free_desc", nil, T("Most free slots", "En çok boş yer") },
{ "ping_asc", nil, T("Lowest ping", "En düşük ping") },
{ "fps_desc", nil, T("Highest FPS", "En yüksek FPS") },
},
value = settings().sort,
default = "players_asc",
onChange = function(id)
setSetting("sort", id)
SV.limit = SHOW_STEP
SV.rebuildList()
end,
})
sortCtl.row.LayoutOrder = 1
local pagesCtl = Controls.numberRow(gSet, {
name = T("Pages to load (100 each)", "Yüklenecek sayfa (her biri 100)"),
min = 1,
max = 10,
step = 1,
slider = false,
value = settings().pages,
default = 3,
onChange = function(v)
setSetting("pages", math.floor(v))
end,
})
pagesCtl.row.LayoutOrder = 2
local hideCtl = Controls.boolRow(gSet, {
name = T("Hide full servers", "Dolu sunucuları gizle"),
value = settings().hideFull,
onChange = function(v)
setSetting("hideFull", v)
SV.limit = SHOW_STEP
SV.rebuildList()
end,
})
hideCtl.row.LayoutOrder = 3
local autoCtl = Controls.choiceRow(gSet, {
name = T("Auto refresh", "Otomatik yenile"),
choices = {
{ "off", nil, T("Off", "Kapalı") },
{ "30", nil, T("Every 30 s", "30 sn'de bir") },
{ "60", nil, T("Every 60 s", "60 sn'de bir") },
},
value = settings().autoRefresh,
default = "off",
onChange = function(id)
setSetting("autoRefresh", id)
SV.applyAutoRefresh()
end,
})
autoCtl.row.LayoutOrder = 4
local infoLbl = Controls.infoRow(gSet, T("Roblox only lists which players are online and where if they allow it. Joining uses the server id.", "Roblox, oyuncuların çevrimiçi durumunu ve yerini yalnızca izin verirlerse gösterir. Katılma sunucu id'siyle yapılır."))
infoLbl.LayoutOrder = 5
Pages.title(sc, T("  FIND A PLAYER", "  OYUNCU BUL"), 5)
local gFind = Pages.group(sc, 6)
local nameHolder = New("Frame", { Size = UDim2.new(1, -8, 0, 28), BorderSizePixel = 0, LayoutOrder = 1 }, gFind)
Theme.bind(nameHolder, "BackgroundColor3", "Field")
Corner(nameHolder, 7)
local nameBox = Make.input({
Size = UDim2.new(1, -14, 1, 0),
Position = UDim2.fromOffset(7, 0),
BackgroundTransparency = 1,
PlaceholderText = T("Username", "Kullanıcı adı"),
TextSize = 12,
}, nameHolder)
local _, findRow = Controls.buttonRow(gFind, T("{i:search}Find", "{i:search}Ara"), function()
guard(T("Find", "Ara"), function()
SV.search(nameBox.Text)
end)
end)
findRow.LayoutOrder = 2
SV.resultGroup = Pages.group(sc, 7)
Pages.title(sc, T("  SERVERS LIST", "  SUNUCU LİSTESİ"), 8)
SV.listGroup = Pages.group(sc, 9)
page.onShow = function()
SV.paint()
SV.rebuildList()
end
-- ─── Join by Job ID: paste a server id and join that server ───
local joinPage = Pages.create("joinid", T("{i:link}Join by ID", "{i:link}ID ile katıl"))
local joinSc = Pages.scroll(joinPage.body)
local JOB_ID_PATTERN = "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$"
Pages.title(joinSc, T("  JOB ID", "  JOB ID"), 1)
local gJoin = Pages.group(joinSc, 2)
local joinField = New("Frame", { LayoutOrder = 0, Size = UDim2.new(1, -8, 0, 32), BorderSizePixel = 0 }, gJoin)
Theme.bind(joinField, "BackgroundColor3", "Field")
Corner(joinField, 7)
local jobBox = Make.input({
Size = UDim2.new(1, -14, 1, 0),
Position = UDim2.fromOffset(7, 0),
BackgroundTransparency = 1,
PlaceholderText = T("Paste the Job ID here", "Job ID'yi buraya yapıştır"),
TextSize = 12,
}, joinField)
caption({
Text = T("A Job ID looks like 8-4-4-4-12 characters. Joining leaves your current server.", "Job ID 8-4-4-4-12 karakterlik bir koddur. Katılınca şu anki sunucundan çıkarsın."),
Size = UDim2.new(1, -12, 0, 30),
Position = UDim2.fromOffset(6, 0),
TextSize = 11,
TextWrapped = true,
}, gJoin)
Controls.buttonRow(gJoin, T("{i:link}Join", "{i:link}Katıl"), function()
guard(T("Join", "Katıl"), function()
local id = string.lower(trim(jobBox.Text or ""))
if id == "" then
error(T("Paste a Job ID first", "Önce bir Job ID yapıştır"), 0)
end
if not string.match(id, JOB_ID_PATTERN) then
error(T("That is not a valid Job ID", "Geçerli bir Job ID değil"), 0)
end
joinServer(id)
end)
end, "accent")
Pages.title(joinSc, T("  THIS SERVER", "  BU SUNUCU"), 3)
local gHere = Pages.group(joinSc, 4)
caption({
Text = T("Current Job ID: ", "Bu sunucunun Job ID'si: ") .. tostring(game.JobId),
Size = UDim2.new(1, -12, 0, 30),
Position = UDim2.fromOffset(6, 0),
TextSize = 10,
TextWrapped = true,
}, gHere)
Controls.buttonRow(gHere, T("Copy this server's Job ID", "Bu sunucunun Job ID'sini kopyala"), function()
guard(T("Copy", "Kopyala"), function()
if not copyText(tostring(game.JobId)) then
error(T("No clipboard on this executor", "Bu çalıştırıcıda pano yok"), 0)
end
App.notify(T("Job ID copied", "Job ID kopyalandı"), "ok")
end)
end)
Pages.title(joinSc, T("  RECENT JOINS", "  SON KATILIMLAR"), 5)
local gRecent = Pages.group(joinSc, 6)
local function rebuildRecent()
for _, child in ipairs(gRecent:GetChildren()) do
if child:IsA("GuiObject") then
child:Destroy()
end
end
local recent = settings().recent
if type(recent) ~= "table" or #recent == 0 then
caption({ Text = T("No recent joins yet", "Henüz katılım yok"), Size = UDim2.new(1, -12, 0, 24), TextSize = 11 }, gRecent)
return
end
for i, e in ipairs(recent) do
if type(e) == "table" and type(e.id) == "string" then
local row = New("Frame", { LayoutOrder = i, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, gRecent)
caption({
Text = string.sub(e.id, 1, 8) .. "…  ·  " .. tostring(e.at or ""),
Size = UDim2.new(1, -96, 1, 0),
Position = UDim2.fromOffset(4, 0),
TextSize = 11,
}, row)
local again = Make.button({
Size = UDim2.fromOffset(88, 26),
Position = UDim2.new(1, -92, 0, 2),
Text = T("Join", "Katıl"),
TextSize = 11,
ripple = false,
}, row)
Corner(again, 7)
again.MouseButton1Click:Connect(function()
guard(T("Join", "Katıl"), joinServer, e.id)
end)
end
end
end
joinPage.onShow = function()
rebuildRecent()
end
ICON_DEFS.servers = { badge = "SRV" }
Reg.addFeature({
id = "servers",
name = T("Servers", "Sunucular"),
cat = "sys",
kind = "menu",
icon = "servers",
desc = T("Servers, rejoin, hop, join by ID, find a player", "Sunucular, yeniden gir, değiştir, ID ile katıl, oyuncu bul"),
keywords = "sunucu server liste list katıl join bul find oyuncu player",
run = function()
Pages.open("servers")
end,
})
SV.applyAutoRefresh()
App.onWipe("servers", function()
SV.list = {}
SV.found = nil
SV.last = nil
SV.rebuildList()
SV.paint()
end)
onCleanup(function()
refreshLoop.stop()
end)
end
-- ─── Auto clicker: PC clicks at the cursor or at saved points; phones press only buttons under the points ───
do
local CL = { running = false, done = 0, index = 1, picker = nil }
local clickLoop = newLoop("AutoClicker")
local COUNT_PRESETS = { 0, 5, 10, 25, 50, 100, 500 }
local presetBtns = {}
local presetRow = nil
local countCtl = nil
local CL_DEFAULTS = { interval = 0.1, button = "left", count = 0, jitter = 0, mode = "cursor", fab = false }
for k, v in pairs(CL_DEFAULTS) do
if Store.data.clicker[k] == nil then
Store.data.clicker[k] = v
end
end
if type(Store.data.clicker.points) ~= "table" then
Store.data.clicker.points = {}
end
local function settings()
return Store.data.clicker
end
local function set(key, value)
settings()[key] = value
Store.queue()
end
local function modeNow()
if App.isMobile then
return "points"
end
return settings().mode
end
local function buttonNow()
if App.isMobile then
return "left"
end
return settings().button
end
local function paintPresets()
for n, b in pairs(presetBtns) do
local on = settings().count == n
b.BackgroundColor3 = on and Theme.Accent or Theme.Field
b.TextColor3 = on and Theme.Header or Theme.Text
end
end
local function addPoint(x, y)
local pts = settings().points
pts[#pts + 1] = { x = math.floor(x), y = math.floor(y) }
Store.queue()
return #pts
end
local function mouseClick(at, button)
local b = button == "right" and 1 or 0
local sent = pcall(function()
local vim = game:GetService("VirtualInputManager")
if Game.custom().clickerMoveFirst ~= false then
vim:SendMouseMoveEvent(at.X, at.Y, game)
task.wait(0.03)
end
vim:SendMouseButtonEvent(at.X, at.Y, b, true, game, 0)
vim:SendMouseButtonEvent(at.X, at.Y, b, false, game, 0)
end)
if not sent then
sent = pcall(function()
local vu = game:GetService("VirtualUser")
if button == "right" then
vu:ClickButton2(at)
else
vu:ClickButton1(at)
end
end)
end
return sent
end
local function uiButtonNear(p)
local inset = game:GetService("GuiService"):GetGuiInset()
for _, at in ipairs({ p, Vector2.new(p.X, p.Y + inset.Y) }) do
local ok, objs = pcall(function()
return pGui:GetGuiObjectsAtPosition(at.X, at.Y)
end)
if ok and type(objs) == "table" then
for _, obj in ipairs(objs) do
if obj:IsA("GuiButton") and obj.Visible and obj.Active then
return obj
end
end
end
end
return nil
end
local function worldButtonAt(p)
local cam = workspace.CurrentCamera
if not cam then
return nil
end
local ray = cam:ViewportPointToRay(p.X, p.Y)
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = lp.Character and { lp.Character } or {}
local hit = workspace:Raycast(ray.Origin, ray.Direction * 1000, params)
if not hit then
return nil
end
local part = hit.Instance
return part:FindFirstChildWhichIsA("ClickDetector") or (part.Parent and part.Parent:FindFirstChildWhichIsA("ClickDetector"))
end
local function jittered(p, jitter)
if jitter <= 0 then
return p
end
return Vector2.new(p.X + math.random(-jitter, jitter), p.Y + math.random(-jitter, jitter))
end
local function clickAt(p, button)
if not App.isMobile then
return mouseClick(p, button)
end
local ui = uiButtonNear(p)
if ui then
return (pcall(firesignal, ui.MouseButton1Click))
end
local cd = worldButtonAt(p)
if cd and typeof(fireclickdetector) == "function" then
return (pcall(fireclickdetector, cd))
end
return false
end
function CL.paint()
if CL.status then
if CL.running then
CL.status.Text = string.format(T("Running  ·  %d clicks", "Çalışıyor  ·  %d tıklama"), CL.done)
else
CL.status.Text = string.format(T("Stopped  ·  %d points saved", "Durdu  ·  %d kayıtlı nokta"), #settings().points)
end
end
if CL.button then
CL.button.Text = CL.running and T("{i:stop}Stop", "{i:stop}Durdur") or T("{i:play}Start", "{i:play}Başlat")
end
paintPresets()
if CL.fabText then
CL.fabText()
end
end
function CL.stop()
if not CL.running then
return
end
CL.running = false
clickLoop.stop()
CL.paint()
end
local lastTouch = nil
track(UserInputService.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.Touch then
lastTouch = Vector2.new(input.Position.X, input.Position.Y)
end
end))
local function cursorTarget()
if App.isMobile then
if lastTouch then
return lastTouch
end
local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(640, 360)
return Vector2.new(vp.X / 2, vp.Y / 2)
end
return UserInputService:GetMouseLocation()
end
local function tick()
if not CL.running then
return
end
local s = settings()
if s.count > 0 and CL.done >= s.count then
CL.stop()
App.notify(string.format(T("Auto clicker finished: %d clicks", "Otomatik tıklayıcı bitti: %d tıklama"), CL.done), "ok")
return
end
local target
if modeNow() == "points" then
if #s.points == 0 then
CL.stop()
App.notify(T("No points saved", "Kayıtlı nokta yok"), "warn")
return
end
if CL.index > #s.points then
CL.index = 1
end
local pt = s.points[CL.index]
CL.index = CL.index % #s.points + 1
target = Vector2.new(pt.x, pt.y)
else
target = cursorTarget()
end
if clickAt(jittered(target, math.floor(s.jitter)), buttonNow()) then
CL.done = CL.done + 1
CL.paint()
elseif not CL.missed then
CL.missed = true
App.notify((App.isMobile and T("Nothing clickable here. On phones only buttons get clicked.", "Burada tıklanacak bir şey yok. Telefonda sadece düğmelere tıklanır.") or T("The click could not be sent on this computer.", "Bu bilgisayarda tıklama gönderilemedi.")), "warn")
end
end
function CL.start()
if CL.running then
return
end
if modeNow() == "points" and #settings().points == 0 then
error(T("Add at least one point first", "Önce en az bir nokta ekle"), 0)
end
if App.isMobile and typeof(firesignal) ~= "function" then
error(T("This executor can't press buttons, so the auto clicker can't run on phones", "Bu executor düğmelere basamıyor, otomatik tıklayıcı telefonda çalışamaz"), 0)
end
CL.running, CL.done, CL.index, CL.missed = true, 0, 1, false
clickLoop.start(function()
return settings().interval
end, tick)
CL.paint()
if App.isMobile then
App.setWindow(false)
App.notify(T("Running. Open the N button to stop.", "Çalışıyor. Durdurmak için N düğmesini aç."), "info")
end
end
function CL.rebuildPoints()
local holder = CL.pointsGroup
if not holder then
return
end
for _, child in ipairs(holder:GetChildren()) do
if child:IsA("GuiObject") then
child:Destroy()
end
end
local pts = settings().points
if #pts == 0 then
caption({
Text = T("No points yet. Pick them on the screen or type X and Y below.", "Henüz nokta yok. Ekrandan seç ya da aşağıya X ve Y yaz."),
Size = UDim2.new(1, -12, 0, 34),
TextWrapped = true,
TextTruncate = Enum.TextTruncate.None,
TextYAlignment = Enum.TextYAlignment.Center,
TextSize = 10,
LayoutOrder = 1,
}, holder)
return
end
for i, pt in ipairs(pts) do
local row = New("Frame", { LayoutOrder = i, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, holder)
caption({
Text = string.format("#%d   %d, %d", i, pt.x, pt.y),
Size = UDim2.new(1, -44, 1, 0),
Position = UDim2.fromOffset(4, 0),
TextSize = 12,
}, row)
local del = Make.button({
Size = UDim2.fromOffset(34, 26),
Position = UDim2.new(1, -38, 0, 2),
Text = "{i:close}",
TextSize = 12,
ripple = false,
}, row)
Corner(del, 7)
del.MouseButton1Click:Connect(function()
table.remove(settings().points, i)
Store.queue()
CL.rebuildPoints()
CL.paint()
end)
end
end
local function stopPicker()
local gui = CL.picker
if gui then
CL.picker = nil
pcall(function()
gui:Destroy()
end)
end
end
local function startPicker()
if CL.picker then
return
end
local gui = New("ScreenGui", {
Name = "NovaClickPicker",
ResetOnSpawn = false,
IgnoreGuiInset = true,
DisplayOrder = 2000,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, pGui)
CL.picker = gui
App.setWindow(false)
local catcher = New("TextButton", {
Name = "Catcher",
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 0.45,
AutoButtonColor = false,
Text = "",
ZIndex = 1,
}, gui)
local hint = New("TextLabel", {
Size = UDim2.new(1, -24, 0, 44),
Position = UDim2.fromOffset(12, 12),
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 0.3,
Font = Enum.Font.GothamBold,
TextSize = 14,
TextColor3 = Color3.new(1, 1, 1),
TextWrapped = true,
Text = T("Tap the spots where the clicks should go", "Tıklamaların gideceği yerlere dokun"),
ZIndex = 3,
}, gui)
Corner(hint, 10)
local doneBtn = New("TextButton", {
Name = "Done",
Size = UDim2.fromOffset(170, 44),
AnchorPoint = Vector2.new(0.5, 1),
Position = UDim2.new(0.5, 0, 1, -28),
BackgroundColor3 = Theme.Accent,
Font = Enum.Font.GothamBold,
TextSize = 15,
TextColor3 = Theme.Header,
Text = T("Done", "Bitti"),
AutoButtonColor = true,
ZIndex = 5,
}, gui)
Corner(doneBtn, 10)
local count = 0
catcher.InputBegan:Connect(function(input)
if not isPress(input) then
return
end
count = count + 1
local n = addPoint(input.Position.X, input.Position.Y)
local marker = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromOffset(input.Position.X, input.Position.Y),
Size = UDim2.fromOffset(28, 28),
BackgroundColor3 = Theme.Accent,
BorderSizePixel = 0,
ZIndex = 3,
}, gui)
Corner(marker, 14)
New("TextLabel", {
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
Font = Enum.Font.GothamBold,
TextSize = 12,
TextColor3 = Theme.Header,
Text = tostring(n),
ZIndex = 4,
}, marker)
hint.Text = string.format(T("%d added  ·  keep tapping or press Done", "%d eklendi  ·  dokunmaya devam et ya da Bitti'ye bas"), count)
end)
doneBtn.MouseButton1Click:Connect(function()
stopPicker()
CL.rebuildPoints()
CL.paint()
App.setWindow(true)
end)
end
local function manualRow(group)
local row = Make.frame({ Name = "ManualPoint", Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 3 }, group)
local xBox = Make.input({
Name = "X",
Size = UDim2.new(0.3, -8, 0, 26),
Position = UDim2.new(0, 6, 0, 4),
PlaceholderText = "X",
TextSize = 12,
TextXAlignment = Enum.TextXAlignment.Center,
}, row)
Corner(xBox, 7)
local yBox = Make.input({
Name = "Y",
Size = UDim2.new(0.3, -8, 0, 26),
Position = UDim2.new(0.3, 4, 0, 4),
PlaceholderText = "Y",
TextSize = 12,
TextXAlignment = Enum.TextXAlignment.Center,
}, row)
Corner(yBox, 7)
local add = Make.button({
Name = "AddXY",
Size = UDim2.new(0.4, -10, 0, 26),
Position = UDim2.new(0.6, 4, 0, 4),
Text = T("{i:plus}Add", "{i:plus}Ekle"),
TextSize = 12,
ripple = false,
}, row)
Corner(add, 7)
add.MouseButton1Click:Connect(function()
local x, y = tonumber(xBox.Text), tonumber(yBox.Text)
if not x or not y then
App.notify(T("Type both X and Y as numbers", "X ve Y için sayı yaz"), "err")
return
end
addPoint(x, y)
xBox.Text, yBox.Text = "", ""
CL.rebuildPoints()
CL.paint()
end)
return row
end
local function buildClickerPage()
local page = Pages.create("clicker", T("{i:clicker}Auto clicker", "{i:clicker}Otomatik tıklayıcı"))
local sc = Pages.scroll(page.body)
Pages.title(sc, T("  CONTROL", "  KONTROL"), 1)
local gCtl = Pages.group(sc, 2)
CL.status = caption({
Size = UDim2.new(1, -12, 0, 30),
Position = UDim2.fromOffset(6, 0),
TextWrapped = true,
TextTruncate = Enum.TextTruncate.None,
TextYAlignment = Enum.TextYAlignment.Center,
TextSize = 11,
LayoutOrder = 1,
}, gCtl)
local startBtn, startRow = Controls.buttonRow(gCtl, T("{i:play}Start", "{i:play}Başlat"), function()
guard(T("Auto clicker", "Otomatik tıklayıcı"), function()
if CL.running then
CL.stop()
else
CL.start()
end
end)
end, "accent")
startRow.LayoutOrder = 2
CL.button = startBtn
Pages.title(sc, T("  SETTINGS", "  AYARLAR"), 3)
local gSet = Pages.group(sc, 4)
if App.isMobile then
local noCursor = Controls.infoRow(gSet, T("Phones click only buttons: a screen button or a world button (ClickDetector) under the point. Empty spots are skipped, and walk and jump are not touched.", "Telefonda sadece düğmelere tıklanır: noktanın altındaki ekran düğmesi ya da dünya düğmesi (ClickDetector). Boş yerler atlanır, yürüme ve zıplama etkilenmez."))
noCursor.LayoutOrder = 1
else
local modeCtl = Controls.choiceRow(gSet, {
name = T("Click at", "Tıklama yeri"),
choices = {
{ "cursor", nil, T("Cursor position", "İmleç konumu") },
{ "points", nil, T("Saved points", "Kayıtlı noktalar") },
},
value = settings().mode,
default = "cursor",
onChange = function(id)
set("mode", id)
end,
})
modeCtl.row.LayoutOrder = 1
local buttonCtl = Controls.choiceRow(gSet, {
name = T("Mouse button", "Fare tuşu"),
choices = {
{ "left", nil, T("Left", "Sol") },
{ "right", nil, T("Right", "Sağ") },
},
value = settings().button,
default = "left",
onChange = function(id)
set("button", id)
end,
})
buttonCtl.row.LayoutOrder = 2
end
if App.isMobile then
local fabCtl = Controls.boolRow(gSet, {
name = T("Show start button on screen", "Ekranda başlat düğmesini göster"),
value = settings().fab == true,
onChange = function(v)
set("fab", v)
CL.setFab(v)
end,
})
fabCtl.row.LayoutOrder = 2
end
local intervalCtl = Controls.numberRow(gSet, {
name = T("Interval (s)", "Aralık (sn)"),
min = 0.01,
max = 5,
step = 0.01,
value = settings().interval,
default = 0.1,
onChange = function(v)
set("interval", v)
end,
})
intervalCtl.row.LayoutOrder = 3
countCtl = Controls.numberRow(gSet, {
name = T("Clicks (0 = forever)", "Tıklama sayısı (0 = sonsuz)"),
min = 0,
max = 100000,
step = 1,
slider = false,
value = settings().count,
default = 0,
onChange = function(v)
set("count", math.floor(v))
paintPresets()
end,
})
countCtl.row.LayoutOrder = 4
presetRow = Make.frame({ Name = "CountPresets", Size = UDim2.new(1, 0, 0, 32), LayoutOrder = 5 }, gSet)
for i, n in ipairs(COUNT_PRESETS) do
local b = Make.button({
Name = "Preset" .. tostring(n),
Size = UDim2.new(1 / #COUNT_PRESETS, -6, 0, 26),
Position = UDim2.new((i - 1) / #COUNT_PRESETS, 3, 0, 3),
Text = n == 0 and "∞" or tostring(n),
TextSize = 12,
ripple = false,
}, presetRow)
Corner(b, 7)
presetBtns[n] = b
b.MouseButton1Click:Connect(function()
countCtl.set(n)
paintPresets()
end)
end
Theme.listen(function()
if not alive(presetRow) then
return false
end
paintPresets()
return true
end, presetRow)
local jitterCtl = Controls.numberRow(gSet, {
name = T("Random offset (px)", "Rastgele sapma (px)"),
min = 0,
max = 50,
step = 1,
value = settings().jitter,
default = 0,
onChange = function(v)
set("jitter", math.floor(v))
end,
})
jitterCtl.row.LayoutOrder = 6
paintPresets()
Pages.title(sc, T("  POINTS", "  NOKTALAR"), 5)
local gPts = Pages.group(sc, 6)
local _, pickRow = Controls.buttonRow(gPts, T("{i:prompt}Pick points on the screen", "{i:prompt}Ekrandan nokta seç"), function()
guard(T("Pick points", "Nokta seç"), startPicker)
end, "accent")
pickRow.LayoutOrder = 1
if not App.isMobile then
local _, cursorRow = Controls.buttonRow(gPts, T("{i:plus}Add cursor position", "{i:plus}İmleç konumunu ekle"), function()
guard(T("Add point", "Nokta ekle"), function()
local m = cursorTarget()
addPoint(m.X, m.Y)
CL.rebuildPoints()
CL.paint()
end)
end)
cursorRow.LayoutOrder = 2
end
manualRow(gPts)
CL.pointsGroup = Pages.group(sc, 7)
local gClear = Pages.group(sc, 8)
local clearBtn, clearRow = Controls.buttonRow(gClear, T("{i:trash}Delete all points", "{i:trash}Tüm noktaları sil"), function() end)
clearRow.LayoutOrder = 1
Pages.armed(clearBtn, T("Delete all", "Hepsini sil"), function()
table.clear(settings().points)
Store.queue()
CL.rebuildPoints()
CL.paint()
end)
page.onShow = function()
CL.rebuildPoints()
CL.paint()
end
end
buildClickerPage()
Reg.addFeature({
id = "clicker",
name = T("Auto Clicker", "Otomatik Tıklayıcı"),
cat = "tool",
kind = "menu",
icon = "clicker",
desc = T("Clicks at the cursor or at saved points", "İmleçte veya kayıtlı noktalarda tıklar"),
keywords = "auto clicker otomatik tıklayıcı tıkla click nokta point",
run = function()
Pages.open("clicker")
end,
})
local fabGui = nil
function CL.setFab(enabled)
if fabGui then
fabGui:Destroy()
fabGui = nil
CL.fabText = nil
end
if not enabled or not App.isMobile then
return
end
fabGui = New("ScreenGui", {
Name = "NovaClickFab",
ResetOnSpawn = false,
IgnoreGuiInset = true,
DisplayOrder = 930,
}, pGui)
local fab = New("TextButton", {
Name = "Fab",
AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -10, 0.5, 40),
Size = UDim2.fromOffset(52, 52),
BackgroundColor3 = Theme.Header,
AutoButtonColor = false,
Font = Enum.Font.GothamBlack,
TextSize = 18,
TextColor3 = Theme.Accent,
Text = "{i:play}",
}, fabGui)
Corner(fab, 26)
Stroke(fab, Theme.Accent, 2, 0.2)
fab.MouseButton1Click:Connect(function()
guard(T("Auto clicker", "Otomatik tıklayıcı"), function()
if CL.running then
CL.stop()
else
CL.start()
end
end)
end)
CL.fabText = function()
fab.Text = CL.running and "{i:stop}" or "{i:play}"
end
CL.fabText()
end
CL.setFab(settings().fab == true)
App.onWipe("clicker", function()
App.stopClicker()
CL.rebuildPoints()
CL.paint()
end)
App.stopClicker = function()
stopPicker()
CL.stop()
end
onCleanup(function()
CL.stop()
stopPicker()
CL.setFab(false)
end)
end
-- ─── Customize: options for each section, opened from the button at the top of Settings ───
do
local page = Pages.create("customize", T("{i:espcfg}Customize", "{i:espcfg}Özelleştir"))
local sc = Pages.scroll(page.body)
local MODES = {
{ "default", nil, T("Default", "Varsayılan") },
{ "instant", nil, T("Instant", "Anında") },
{ "smooth", nil, T("Smooth", "Yumuşak") },
}
local TP_KINDS = {
{ "target", T("Target", "Hedef") },
{ "checkpoint", T("Checkpoint", "Checkpoint") },
{ "death", T("Death point", "Ölüm noktası") },
{ "coord", T("Coordinates", "Koordinat") },
{ "spawn", T("Spawn", "Doğuş noktası") },
{ "part", T("Parts (multi teleport)", "Parçalar (sırayla ışınlan)") },
{ "tool", T("Teleport tool", "Işınlanma aleti") },
}
local function setCustom(key, value)
Game.custom()[key] = value
Store.queue()
end
Pages.title(sc, T("  MOVEMENT", "  HAREKET"), 1)
local gMove = Pages.group(sc, 2)
Controls.choiceRow(gMove, {
name = T("Anchoring", "Sabitleme"),
choices = {
{ "auto", nil, T("Auto: still on request, free while moving", "Otomatik: istenince sabit, hareketteyken serbest") },
{ "free", nil, T("Never anchor", "Hiçbir zaman sabitleme") },
},
value = Game.custom().anchorMode,
default = "auto",
onChange = function(id)
setCustom("anchorMode", id)
Game.syncAnchor()
end,
})
Pages.title(sc, T("  TELEPORT", "  IŞINLANMA"), 3)
local gTp = Pages.group(sc, 4)
for _, kind in ipairs(TP_KINDS) do
Controls.choiceRow(gTp, {
name = kind[2],
choices = MODES,
value = Game.custom().tpKind[kind[1]],
default = "default",
onChange = function(id)
Game.custom().tpKind[kind[1]] = id
Store.queue()
end,
})
end
Controls.boolRow(gTp, {
name = T("Keep my facing direction", "Baktığım yönü koru"),
value = Game.custom().tpKeepFacing == true,
onChange = function(v)
setCustom("tpKeepFacing", v)
end,
})
Controls.numberRow(gTp, {
name = T("Land higher (studs)", "Daha yüksekten in (stud)"),
min = 0,
max = 20,
step = 1,
value = tonumber(Game.custom().tpLift) or 0,
default = 0,
onChange = function(v)
setCustom("tpLift", v)
end,
})
Controls.boolRow(gTp, {
name = T("Stop momentum after teleport", "Işınlanınca hızı sıfırla"),
value = Game.custom().tpStopMomentum ~= false,
onChange = function(v)
setCustom("tpStopMomentum", v)
end,
})
Controls.boolRow(gTp, {
name = T("Show a message after each teleport", "Her ışınlanmadan sonra mesaj göster"),
value = Game.custom().tpNotify == true,
onChange = function(v)
setCustom("tpNotify", v)
end,
})
Pages.title(sc, T("  VISUALS", "  GÖRSEL"), 5)
local gVis = Pages.group(sc, 6)
Controls.boolRow(gVis, {
name = T("Freecam keeps the character still", "Serbest kamerada karakter sabit kalsın"),
value = Game.custom().freecamStill ~= false,
onChange = function(v)
setCustom("freecamStill", v)
end,
})
Controls.infoRow(sc, T("Applies the next time freecam is turned on.", "Bir sonraki serbest kamera açışında uygulanır."))
Pages.title(sc, T("  TARGET", "  HEDEF"), 7)
local gTgt = Pages.group(sc, 8)
Controls.boolRow(gTgt, {
name = T("Warn when the target dies", "Hedef ölünce uyar"),
value = Game.custom().alertDeath ~= false,
onChange = function(v)
setCustom("alertDeath", v)
end,
})
Controls.boolRow(gTgt, {
name = T("Warn when the target leaves the game", "Hedef oyundan çıkınca uyar"),
value = Game.custom().alertLeave ~= false,
onChange = function(v)
setCustom("alertLeave", v)
end,
})
Controls.boolRow(gTgt, {
name = T("Tell me when the target respawns", "Hedef yeniden doğunca haber ver"),
value = Game.custom().alertRespawn == true,
onChange = function(v)
setCustom("alertRespawn", v)
end,
})
Pages.title(sc, T("  TOOLS", "  ARAÇLAR"), 9)
local gTools = Pages.group(sc, 10)
Controls.boolRow(gTools, {
name = T("Auto clicker moves the mouse first", "Otomatik tıklayıcı önce fareyi taşısın"),
value = Game.custom().clickerMoveFirst ~= false,
onChange = function(v)
setCustom("clickerMoveFirst", v)
end,
})
Pages.title(sc, T("  SYSTEM", "  SİSTEM"), 11)
local gSys = Pages.group(sc, 12)
Controls.boolRow(gSys, {
name = T("Tap Unload twice to confirm", "Kapatmak için iki kez dokun"),
value = Game.custom().confirmUnload ~= false,
onChange = function(v)
setCustom("confirmUnload", v)
end,
})
Controls.infoRow(gSys, T("Sound, notifications and the log are in Settings > Notifications. The rejoin delay is in the Auto Rejoin card.", "Ses, bildirim ve günlük Ayarlar > Bildirimler bölümünde. Yeniden katılma gecikmesi Otomatik Yeniden Katıl kartında."))
end
-- ─── No ragdoll: the character does not fall limp after a hit or a fall ───
do
local conn = nil
local current = nil
local STATES = { Enum.HumanoidStateType.Ragdoll, Enum.HumanoidStateType.FallingDown }
local function setStates(hum, enabled)
for _, st in ipairs(STATES) do
pcall(function()
hum:SetStateEnabled(st, enabled)
end)
end
end
Reg.addFeature({
id = "no_ragdoll",
name = T("No Ragdoll", "Ragdoll engeli"),
cat = "move",
kind = "toggle",
icon = "walk",
desc = T("Stops falling limp after hits or falls", "Darbe veya düşmede yere yığılmayı engeller"),
keywords = "ragdoll sersem düşme stun fall yığılma",
run = function(state)
if conn then
conn:Disconnect()
conn = nil
end
if current and current.Parent then
setStates(current, true)
end
current = nil
if not state then
return
end
local function apply(hum)
setStates(hum, false)
current = hum
end
if lp.Character then
local hum = lp.Character:FindFirstChildOfClass("Humanoid")
if hum then
apply(hum)
end
end
conn = lp.CharacterAdded:Connect(function(char)
local hum = char:WaitForChild("Humanoid", 5)
if hum then
apply(hum)
end
end)
end,
})
end
-- ─── Crosshair: a dot in the middle of the screen ───
do
local gui = nil
local dot = nil
local sizeValue = 6
local f = Reg.addFeature({
id = "crosshair",
name = T("Crosshair", "Nişangah"),
cat = "vis",
kind = "toggle",
icon = "box",
desc = T("A dot in the middle of the screen", "Ekranın ortasında bir nokta"),
keywords = "nişangah crosshair hedef nokta",
run = function(state)
if gui then
gui:Destroy()
gui = nil
dot = nil
end
if not state then
return
end
gui = New("ScreenGui", { Name = "NovaCrosshair", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 700 }, pGui)
dot = New("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(sizeValue, sizeValue),
BackgroundColor3 = Color3.fromRGB(255, 255, 255),
BorderSizePixel = 0,
}, gui)
Corner(dot, 50)
end,
})
Reg.addOption(f, {
id = "crosshair_size",
name = T("Size (px)", "Boyut (px)"),
kind = "number",
min = 2,
max = 30,
step = 1,
default = 6,
onChange = function(v)
sizeValue = v
if dot then
dot.Size = UDim2.fromOffset(v, v)
end
end,
})
end
-- ─── Auto rejoin: after a disconnect error the same server is joined again ───
do
local delayValue = 5
local lastTry = 0
local conn = nil
local f = Reg.addFeature({
id = "auto_rejoin",
name = T("Auto Rejoin", "Otomatik yeniden katıl"),
cat = "sys",
kind = "toggle",
icon = "rejoin",
desc = T("Joins the same server again after a disconnect", "Bağlantı koptuğunda aynı sunucuya yeniden girer"),
keywords = "rejoin reconnect yeniden bağlan kick koptu",
run = function(state)
if conn then
conn:Disconnect()
conn = nil
end
if not state then
return
end
local GuiService = game:GetService("GuiService")
conn = GuiService.ErrorMessageChanged:Connect(function(msg)
if msg == nil or msg == "" then
return
end
if os.clock() - lastTry < 30 then
return
end
lastTry = os.clock()
App.notify(string.format(T("Disconnected, rejoining in %.0f s", "Bağlantı koptu, %.0f sn sonra yeniden girilecek"), delayValue), "warn")
App.logEvent("server", T("Auto rejoin: disconnected", "Otomatik yeniden giriş: bağlantı koptu"))
local mine = conn
task.delay(delayValue, function()
if conn ~= mine then
return
end
pcall(function()
TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, lp)
end)
end)
end)
end,
})
Reg.addOption(f, {
id = "rejoin_delay",
name = T("Delay (sec)", "Gecikme (sn)"),
kind = "number",
min = 1,
max = 60,
step = 1,
default = 5,
onChange = function(v)
delayValue = v
end,
})
end
-- ─── Instant interact: removes the hold time of proximity prompts ───
do
local originals = setmetatable({}, { __mode = "k" })
local bag = newBag()
local function makeInstant(obj)
if obj:IsA("ProximityPrompt") and obj.HoldDuration ~= 0 then
if originals[obj] == nil then
originals[obj] = obj.HoldDuration
end
obj.HoldDuration = 0
end
end
Reg.addFeature({
id = "instant_interact",
name = T("Instant Interact", "Anında Etkileşim"),
cat = "tool",
icon = "instant",
desc = T("Removes the hold duration", "Basılı tutma süresini sıfırlar"),
keywords = "bekleme süresi sıfır prompt hold instant",
run = function(state)
bag.clear()
if state then
local first = bag.add(ProximityPromptService.PromptShown:Connect(makeInstant))
bag.add(workspace.DescendantAdded:Connect(makeInstant))
local count = 0
for _, obj in ipairs(workspace:GetDescendants()) do
if bag.list[1] ~= first then
return
end
makeInstant(obj)
count = count + 1
if count % 500 == 0 then
task.wait()
end
end
else
for prompt, old in pairs(originals) do
if prompt.Parent then
prompt.HoldDuration = old
end
end
table.clear(originals)
end
end,
})
end
-- ─── Auto proximity interact: presses nearby prompts for you ───
do
local delay, extra = 0.25, 2
local prompts = {}
local bag = newBag()
local scanned = false
local function collect(obj)
if obj:IsA("ProximityPrompt") then
prompts[obj] = true
end
end
local function promptPosition(prompt)
local parent = prompt.Parent
if not parent then
return nil
end
if parent:IsA("BasePart") then
return parent.Position
elseif parent:IsA("Attachment") then
return parent.WorldPosition
elseif parent:IsA("Model") then
return parent:GetPivot().Position
end
local part = parent:FindFirstChildWhichIsA("BasePart")
return part and part.Position or nil
end
local function fire(prompt)
if Caps.prompt then
fireproximityprompt(prompt)
else
prompt:InputHoldBegin()
task.wait(0.02)
prompt:InputHoldEnd()
end
end
local loop
local f
f, loop = Reg.loopFeature({
id = "auto_prompt",
name = T("Auto Proximity Interact", "Otomatik Yakın Etkileşim"),
cat = "tool",
icon = "prompt",
desc = T("Automatically presses nearby prompts", "Yakındaki prompt'lara otomatik basar"),
keywords = "yakındaki prompt otomatik bas etkileşim e tuşu interact",
onStop = function()
bag.clear()
table.clear(prompts)
scanned = false
end,
}, function()
return delay
end, function()
local mine = loop.token
if not scanned then
scanned = true
bag.add(workspace.DescendantAdded:Connect(collect))
bag.add(workspace.DescendantRemoving:Connect(function(obj)
prompts[obj] = nil
end))
local count = 0
for _, obj in ipairs(workspace:GetDescendants()) do
if loop.token ~= mine then
return
end
collect(obj)
count = count + 1
if count % 500 == 0 then
task.wait()
end
end
end
local hrp = Game.hrp()
if not hrp then
return
end
local snapshot = {}
for prompt in pairs(prompts) do
snapshot[#snapshot + 1] = prompt
end
for _, prompt in ipairs(snapshot) do
if loop.token ~= mine then
return
end
if prompt.Parent and prompt.Enabled then
local pos = promptPosition(prompt)
if pos and (pos - hrp.Position).Magnitude <= prompt.MaxActivationDistance + extra then
pcall(fire, prompt)
end
end
end
end)
Reg.addOption(f, {
id = "ap_delay",
name = T("Delay (sec)", "Gecikme (sn)"),
kind = "number",
min = 0.05,
max = 5,
step = 0.05,
default = 0.25,
onChange = function(v)
delay = v
end,
})
Reg.addOption(f, {
id = "ap_range",
name = T("Extra range (studs)", "Ek menzil (stud)"),
kind = "number",
min = 0,
max = 100,
default = 2,
onChange = function(v)
extra = v
end,
})
end
-- ─── Auto-equip: equips a tool when your hands are empty ───
do
local nameFilter = ""
local f = Reg.loopFeature({
id = "auto_equip",
name = T("Auto-Equip Tool", "Otomatik Alet Kuşan"),
cat = "tool",
icon = "equip",
desc = T("Equips a tool when your hands are empty", "Elin boşsa aleti otomatik kuşanır"),
keywords = "alet otomatik kuşan equip tool",
}, 0.3, function()
local char = lp.Character
local hum = Game.hum()
local backpack = Game.backpack()
if char and hum and hum.Health > 0 and backpack and not char:FindFirstChildOfClass("Tool") then
for _, tool in ipairs(backpack:GetChildren()) do
if tool:IsA("Tool") and (nameFilter == "" or contains(fold(tool.Name), nameFilter)) then
hum:EquipTool(tool)
break
end
end
end
end)
Reg.addOption(f, {
id = "ae_name",
name = T("Tool name (empty = any)", "Alet adı (boş = herhangi)"),
kind = "text",
default = "",
placeholder = T("e.g. sword", "ör. kılıç"),
onChange = function(v)
nameFilter = fold(trim(v))
end,
})
end
-- ─── BTools: delete the part you click, and undo it ───
do
local deleted = {}
local function moveSafely(part, parent)
local ok, err = pcall(function()
part.Parent = parent
end)
if ok then
return true
end
return false, (tostring(err):gsub("^.-:%d+: ", ""))
end
local TOOL_NAME = "Break Tool"
local toolBag = newBag()
onCleanup(function()
Game.removeTool(TOOL_NAME)
end)
local function pushDeleted(part, parent)
deleted[#deleted + 1] = { part = part, parent = parent }
if #deleted > 100 then
table.remove(deleted, 1)
end
end
Reg.addFeature({
id = "btools",
name = T("BTools (Delete)", "BTools (Sil)"),
cat = "tool",
kind = "button",
icon = "btools",
desc = T("Removes the part you click", "Tıkladığın parçayı kaldırır"),
keywords = "parça sil kır btools delete remove",
run = function()
local char = lp.Character
local bp = Game.backpack()
if not bp then
error(T("Inventory not found", "Envanter bulunamadı"), 0)
end
if (char and char:FindFirstChild(TOOL_NAME)) or bp:FindFirstChild(TOOL_NAME) then
App.notify(T("BTools is already in your inventory", "BTools zaten envanterinde"), "info")
return
end
local mouse = lp:GetMouse()
local tool = New("Tool", { Name = TOOL_NAME, RequiresHandle = false, CanBeDropped = false })
toolBag.add(tool.Activated:Connect(function()
local target = mouse.Target
if not target or target:IsA("Terrain") then
return
end
if lp.Character and target:IsDescendantOf(lp.Character) then
return
end
local oldParent = target.Parent
if moveSafely(target, nil) then
pushDeleted(target, oldParent)
else
App.notify(T("This part cannot be removed (it belongs to someone else or is locked)", "Bu parça kaldırılamadı (başkasına ait ya da kilitli)"), "warn")
end
end))
tool.Parent = bp
App.notify(T("BTools added to inventory", "BTools envanterine eklendi"), "ok")
end,
})
local undoMode = "last"
local undoCard = Reg.addFeature({
id = "undo_delete",
name = T("Undo Delete", "Silineni Geri Al"),
cat = "tool",
kind = "button",
icon = "undo",
desc = T("Restores deleted parts (the last one or all of them)", "Silinen parçaları geri getirir (sonuncuyu ya da hepsini)"),
keywords = "btools geri al undo restore hepsi all",
run = function()
if undoMode == "all" then
local n = 0
for i = #deleted, 1, -1 do
local item = deleted[i]
if item.part and item.parent and moveSafely(item.part, item.parent) then
n = n + 1
end
deleted[i] = nil
end
if n > 0 then
App.notify(string.format(T("%d parts restored", "%d parça geri getirildi"), n), "ok")
else
App.notify(T("No part to restore", "Geri alınacak parça yok"), "info")
end
return
end
local last = table.remove(deleted)
if last and last.part and last.parent then
if moveSafely(last.part, last.parent) then
App.notify(string.format(T("Part restored (%d left)", "Parça geri getirildi (%d kaldı)"), #deleted), "ok")
else
deleted[#deleted + 1] = last
App.notify(T("This part cannot be restored (it belongs to someone else or is locked)", "Bu parça geri getirilemedi (başkasına ait ya da kilitli)"), "warn")
end
else
App.notify(T("No part to restore", "Geri alınacak parça yok"), "info")
end
end,
})
Reg.addOption(undoCard, {
id = "undo_mode",
name = T("Restore", "Geri getir"),
kind = "choice",
default = "last",
choices = {
{ "last", nil, T("Last part", "Son parça") },
{ "all", nil, T("All parts", "Tüm parçalar") },
},
onChange = function(v)
undoMode = v
end,
})
end
-- ─── Teleport tool, copy position, anti-AFK ───
do
local NAME = "NovaHub_Teleporter"
local toolBag = newBag()
onCleanup(function()
Game.removeTool(NAME)
end)
Reg.addFeature({
id = "tp_tool",
name = T("Teleport Tool", "Işınlanma Aleti"),
cat = "tool",
kind = "button",
icon = "tptool",
desc = T("Teleports to where you click", "Tıkladığın yere ışınlanır"),
keywords = "teleport tool tıkla ışınlan click",
run = function()
local char = lp.Character
local bp = Game.backpack()
if not bp then
error(T("Inventory not found", "Envanter bulunamadı"), 0)
end
if (char and char:FindFirstChild(NAME)) or bp:FindFirstChild(NAME) then
App.notify(T("Tool is already in your inventory", "Alet zaten envanterinde"), "info")
return
end
local mouse = lp:GetMouse()
local tool = New("Tool", { Name = NAME, RequiresHandle = false, CanBeDropped = false })
toolBag.add(tool.Activated:Connect(function()
local c = lp.Character
local hrp = c and c:FindFirstChild("HumanoidRootPart")
local target = mouse.Target
if not hrp or not target or target:IsDescendantOf(c) then
return
end
Game.setRootCF(hrp, CFrame.new(mouse.Hit.Position + Vector3.new(0, 3.5, 0)), nil, "tool")
end))
tool.Parent = bp
App.notify(T("Teleport tool added", "Işınlanma aleti eklendi"), "ok")
end,
})
Reg.addFeature({
id = "copy_pos",
name = T("Copy Position", "Konumu Kopyala"),
cat = "tool",
kind = "button",
icon = "copy",
desc = T("Copies X, Y, Z (the camera while freecam is on)", "X, Y, Z koordinatını alır (freecam açıkken kamera)"),
keywords = "koordinat pozisyon kopyala position copy",
run = function()
local camPos = Core.freecam.position()
local p = camPos
if not p then
local hrp = Game.hrp()
if not hrp then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
p = hrp.Position
end
local text = string.format("%.1f, %.1f, %.1f", p.X, p.Y, p.Z)
if copyText(text) then
App.notify((camPos and T("Camera copied: ", "Kamera kopyalandı: ") or T("Copied: ", "Kopyalandı: ")) .. text, "ok")
else
App.notify(T("No clipboard · position: ", "Pano yok · konum: ") .. text, "warn")
end
end,
})
local afkBag = newBag()
Reg.addFeature({
id = "antiafk",
name = "Anti-AFK",
cat = "tool",
icon = "afk",
desc = T("Prevents being kicked for idling", "Boşta kalma atılmasını engeller"),
keywords = "afk atılma idle kick",
run = function(state)
afkBag.clear()
if not state then
return
end
afkBag.add(lp.Idled:Connect(function()
pcall(function()
local vu = game:GetService("VirtualUser")
vu:CaptureController()
vu:ClickButton2(Vector2.new(0, 0))
end)
end))
end,
})
end
-- ─── CHECKPOINTS (saved per game, in their own file) ───
do
local function cutText(s, n)
local ok, pos = pcall(utf8.offset, s, n + 1)
if ok then
if pos then
return string.sub(s, 1, pos - 1)
end
return s
end
return string.sub(s, 1, n)
end
local CP = {
file = "NovaHub_CP_" .. tostring(game.PlaceId) .. ".json",
cps = {},
counter = 0,
sortMode = "time",
cursor = 0,
respawnReturn = false,
markersOn = false,
markerFolder = nil,
savePending = false,
rowFrames = {},
rowConns = {},
}
-- ─── Saving and loading (one file per game) ───
function CP.writeNow()
local list = {}
for _, cp in ipairs(CP.cps) do
list[#list + 1] = { id = cp.id, name = cp.name, src = cp.src, c = { cp.cf:GetComponents() } }
end
pcall(writefile, CP.file, HttpService:JSONEncode({ counter = CP.counter, list = list }))
end
function CP.save()
if not Caps.files or CP.savePending then
return
end
CP.savePending = true
task.delay(1, function()
CP.savePending = false
CP.writeNow()
end)
end
function CP.load()
if not Caps.files then
return
end
local data = readJson(CP.file)
if type(data) ~= "table" or type(data.list) ~= "table" then
return
end
CP.counter = tonumber(data.counter) or 0
for _, item in ipairs(data.list) do
if type(item) == "table" and type(item.c) == "table" and #item.c == 12 and type(item.name) == "string" then
local ok, cf = pcall(function()
return CFrame.new(table.unpack(item.c))
end)
if ok then
local id = tonumber(item.id) or (#CP.cps + 1)
CP.cps[#CP.cps + 1] = { id = id, name = cutText(item.name, 28), cf = cf, src = item.src == "cam" and "cam" or "char" }
if id > CP.counter then
CP.counter = id
end
end
end
end
end
-- ─── Markers in the world ───
function CP.syncMarkers()
if CP.markerFolder then
CP.markerFolder:Destroy()
CP.markerFolder = nil
end
if not CP.markersOn then
return
end
CP.markerFolder = New("Folder", { Name = "NovaCP" }, workspace)
for _, cp in ipairs(CP.cps) do
local part = New("Part", {
Name = "Marker",
Anchored = true,
CanCollide = false,
CanQuery = false,
CanTouch = false,
Transparency = 1,
Size = Vector3.new(1, 1, 1),
CFrame = cp.cf,
}, CP.markerFolder)
local gui = New("BillboardGui", {
Adornee = part,
AlwaysOnTop = true,
Size = UDim2.fromOffset(150, 22),
StudsOffset = Vector3.new(0, 3, 0),
}, part)
local lbl = Make.label({
Size = UDim2.new(1, 0, 1, 0),
Text = cp.name,
TextXAlignment = Enum.TextXAlignment.Center,
Font = Enum.Font.GothamBold,
TextColor3 = Theme.Accent,
TextStrokeTransparency = 0.4,
}, gui)
Theme.bind(lbl, "TextColor3", "Accent")
end
end
-- ─── Actions ───
function CP.teleportTo(cp)
local hrp = Game.hrp()
if not hrp then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
hrp.AssemblyLinearVelocity = Vector3.new()
Game.setRootCF(hrp, cp.cf + Vector3.new(0, 3, 0), nil, "checkpoint")
end
function CP.currentCF(cp)
if cp.src == "cam" then
local view = Core.freecam.view()
if not view then
error(T("Turn on freecam to update this spot", "Bu konumu güncellemek için serbest kamerayı aç"), 0)
end
return view
end
local hrp = Game.hrp()
if not hrp then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
return hrp.CFrame
end
function CP.teleportToCamera()
local view = Core.freecam.view()
if not view then
error(T("Turn on freecam first", "Önce serbest kamerayı aç"), 0)
end
local hrp = Game.hrp()
if not hrp then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
hrp.AssemblyLinearVelocity = Vector3.new()
Game.setRootCF(hrp, CFrame.new(view.Position + Vector3.new(0, 3, 0)) * (hrp.CFrame - hrp.Position), nil, "checkpoint")
App.notify(T("Character moved to the camera", "Karakter kameraya taşındı"), "ok")
end
function CP.preview(cp)
local target
if cp.src == "cam" then
target = cp.cf
else
local p = cp.cf.Position
target = CFrame.lookAt(p + Vector3.new(0, 9, 16), p)
end
Core.freecam.preview(target)
CP.paintCam()
App.notify(T("Previewing: ", "Önizleniyor: ") .. cp.name, "info")
end
function CP.paintCam()
if not CP.camStatus then
return
end
local view = Core.freecam.view()
if view then
local p = view.Position
CP.camStatus.Text = string.format(
T("Freecam on  ·  camera at %.0f, %.0f, %.0f", "Serbest kamera açık  ·  kamera %.0f, %.0f, %.0f"),
p.X, p.Y, p.Z
)
else
CP.camStatus.Text = T(
"Freecam is off. Turn it on to save camera views or preview spots.",
"Serbest kamera kapalı. Kamera konumu kaydetmek veya önizlemek için aç."
)
end
end
function CP.changed()
CP.save()
CP.rebuild()
CP.syncMarkers()
end
function CP.add(name, src)
local cf
if src == "cam" then
cf = Core.freecam.view()
if not cf then
error(T("Turn on freecam first", "Önce serbest kamerayı aç"), 0)
end
else
local hrp = Game.hrp()
if not hrp then
error(T("Could not get position: no character", "Konum alınamadı: karakter yok"), 0)
end
cf = hrp.CFrame
end
CP.counter = CP.counter + 1
local p = cf.Position
name = trim(name)
if name == "" then
name = string.format("%s %d (%d, %d, %d)", src == "cam" and "CAM" or "CP", CP.counter, math.floor(p.X), math.floor(p.Y), math.floor(p.Z))
end
name = cutText(name, 28)
CP.cps[#CP.cps + 1] = { id = CP.counter, name = name, cf = cf, src = src == "cam" and "cam" or "char" }
CP.cursor = #CP.cps
CP.changed()
App.notify(T("Saved: ", "Kaydedildi: ") .. name, "ok")
end
function CP.label(cp)
return (cp.src == "cam" and "[cam]  " or "") .. cp.name
end
function CP.remove(cp)
for i, item in ipairs(CP.cps) do
if item == cp then
table.remove(CP.cps, i)
if i <= CP.cursor then
CP.cursor = CP.cursor - 1
end
break
end
end
CP.cursor = clamp(CP.cursor, 0, #CP.cps)
CP.changed()
end
function CP.step(delta)
if #CP.cps == 0 then
error(T("No checkpoints yet", "Henüz checkpoint yok"), 0)
end
if CP.cursor < 1 or CP.cursor > #CP.cps then
CP.cursor = delta > 0 and 0 or 1
end
CP.cursor = ((CP.cursor - 1 + delta) % #CP.cps) + 1
local cp = CP.cps[CP.cursor]
CP.teleportTo(cp)
App.notify(string.format("%s  (%d/%d)", cp.name, CP.cursor, #CP.cps), "info")
end
function CP.nearest()
local hrp = Game.hrp()
if not hrp then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
if #CP.cps == 0 then
error(T("No checkpoints yet", "Henüz checkpoint yok"), 0)
end
local bestIndex, bestDist = 1, math.huge
for i, cp in ipairs(CP.cps) do
local d = (cp.cf.Position - hrp.Position).Magnitude
if d < bestDist then
bestIndex, bestDist = i, d
end
end
CP.cursor = bestIndex
CP.teleportTo(CP.cps[bestIndex])
App.notify(string.format("%s  (%d m)", CP.cps[bestIndex].name, math.floor(bestDist + 0.5)), "info")
end
function CP.ordered()
local list = {}
for _, cp in ipairs(CP.cps) do
list[#list + 1] = cp
end
local hrp = Game.hrp()
if CP.sortMode == "dist" and hrp then
local pos = hrp.Position
table.sort(list, function(x, y)
return (x.cf.Position - pos).Magnitude < (y.cf.Position - pos).Magnitude
end)
end
return list
end
onCleanup(function()
if CP.savePending then
CP.writeNow()
end
CP.markersOn = false
CP.syncMarkers()
end)
-- ─── Page ───
local page = Pages.create("checkpoints", T("{i:pin}Checkpoints", "{i:pin}Checkpoint'ler"))
do
local addRow = Make.frame({
Size = UDim2.new(1, -16, 0, 34),
Position = UDim2.fromOffset(8, 4),
}, page.body)
local nameHolder = New("Frame", {
Size = UDim2.new(1, -112, 1, 0),
BorderSizePixel = 0,
}, addRow)
Theme.bind(nameHolder, "BackgroundColor3", "Field")
Corner(nameHolder, 8)
Stroke(nameHolder, Theme.Stroke, 1, 0.3)
local nameBox = Make.input({
Size = UDim2.new(1, -14, 1, 0),
Position = UDim2.fromOffset(7, 0),
BackgroundTransparency = 1,
PlaceholderText = T("Name (auto if empty)", "İsim (boşsa otomatik)"),
TextSize = 12,
}, nameHolder)
local addBtn = Make.button({
Size = UDim2.fromOffset(104, 34),
Position = UDim2.new(1, -104, 0, 0),
Text = T("{i:plus}Save", "{i:plus}Kaydet"),
TextSize = 13,
BackgroundColor3 = Theme.Accent,
TextColor3 = Theme.Header,
ripple = false,
}, addRow)
Theme.bind(addBtn, "BackgroundColor3", "Accent")
Theme.bind(addBtn, "TextColor3", "Header")
Corner(addBtn, 8)
track(addBtn.MouseButton1Click:Connect(function()
guard(T("Checkpoint", "Checkpoint"), function()
CP.add(nameBox.Text)
nameBox.Text = ""
end)
end))
page.addAction("{i:plus}", function()
CP.add("")
end, "accent", 34)
end
CP.scroll = Pages.scroll(page.body, {
Name = "CheckpointList",
Position = UDim2.fromOffset(0, 44),
Size = UDim2.new(1, 0, 1, -44),
})
do
local grid = New("Frame", {
Name = "Toolbar",
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
BackgroundTransparency = 1,
LayoutOrder = 1,
}, CP.scroll)
New("UIGridLayout", {
CellSize = UDim2.new(0.5, -3, 0, 30),
CellPadding = UDim2.fromOffset(6, 6),
SortOrder = Enum.SortOrder.LayoutOrder,
}, grid)
local function gridButton(order, text, onClick)
local b = Make.button({ Text = text, TextSize = 11, LayoutOrder = order }, grid)
Corner(b, 8)
Stroke(b, Theme.Stroke, 1, 0.4)
track(b.MouseButton1Click:Connect(function()
guard(text, onClick)
end))
return b
end
gridButton(1, T("{i:locate}Go to nearest", "{i:locate}En yakına git"), CP.nearest)
CP.sortBtn = gridButton(2, T("{i:sort}Order: added", "{i:sort}Sıra: eklenme"), function()
CP.sortMode = CP.sortMode == "time" and "dist" or "time"
CP.rebuild()
end)
gridButton(3, T("{i:prev}Previous", "{i:prev}Önceki"), function()
CP.step(-1)
end)
gridButton(4, T("{i:next}Next", "{i:next}Sonraki"), function()
CP.step(1)
end)
gridButton(5, T("{i:cplast}Go to last", "{i:cplast}Sonuncuya git"), function()
Reg.run("cp_last")
end)
Pages.title(CP.scroll, T("  FREECAM", "  SERBEST KAMERA"), 2)
local camGroup = Pages.group(CP.scroll, 3)
CP.camStatus = caption({
Size = UDim2.new(1, -12, 0, 30),
Position = UDim2.fromOffset(6, 0),
TextWrapped = true,
TextTruncate = Enum.TextTruncate.None,
TextYAlignment = Enum.TextYAlignment.Center,
TextSize = 10,
}, camGroup)
local function camAction(fn)
return function()
fn()
CP.paintCam()
end
end
Controls.buttonRow(camGroup, T("{i:plus}Save camera view", "{i:plus}Kamera konumunu kaydet"), camAction(function()
CP.add("", "cam")
end), "accent")
Controls.buttonRow(camGroup, T("{i:target}Bring character to camera", "{i:target}Karakteri kameraya ışınla"), camAction(CP.teleportToCamera))
Controls.buttonRow(camGroup, T("{i:eye}Back to the earlier view", "{i:eye}Önceki görünüme dön"), camAction(function()
Core.freecam.back()
end))
Controls.buttonRow(camGroup, T("{i:freecam}Freecam on / off", "{i:freecam}Serbest kamera aç / kapat"), camAction(function()
Core.freecam.toggle(not Core.freecam.isOn())
end))
CP.countLabel = caption({
Size = UDim2.new(1, 0, 0, 18),
Font = Enum.Font.GothamBold,
TextSize = 10,
LayoutOrder = 8,
}, CP.scroll)
CP.emptyLabel = caption({
Size = UDim2.new(1, 0, 0, 50),
Text = T("No checkpoints yet.\nUse + Save above to add your current position.", "Henüz checkpoint yok.\nYukarıdaki + Kaydet ile bulunduğun konumu ekle."),
TextXAlignment = Enum.TextXAlignment.Center,
TextWrapped = true,
TextTruncate = Enum.TextTruncate.None,
LayoutOrder = 9,
Visible = false,
}, CP.scroll)
CP.switches = {}
Pages.title(CP.scroll, T("  OPTIONS", "  SEÇENEKLER"), 6)
local optGroup = Pages.group(CP.scroll, 7)
for _, def in ipairs({
{ "cp_markers", T("Show markers in the world", "Dünyada işaretçileri göster") },
{ "cp_respawn", T("Return to last spot on respawn", "Respawn'da son konuma dön") },
}) do
CP.switches[def[1]] = Controls.boolRow(optGroup, {
name = def[2],
value = false,
onChange = function(v)
local f = Reg.byId[def[1]]
if f then
f.set(v)
end
end,
})
end
end
-- ─── List rows ───
function CP.buildRow(cp, order)
local function hook(signal, fn)
CP.rowConns[#CP.rowConns + 1] = signal:Connect(fn)
end
local row = New("Frame", {
Name = "CP_" .. tostring(cp.id),
Size = UDim2.new(1, 0, 0, 40),
BorderSizePixel = 0,
LayoutOrder = 10 + order,
}, CP.scroll)
Theme.bind(row, "BackgroundColor3", "Card")
Alpha.bind(row, 0.5)
Corner(row, 10)
Stroke(row, Theme.Stroke, 1, 0.3)
local nameBtn = Make.button({
Size = UDim2.new(1, -151, 0, 30),
Position = UDim2.fromOffset(5, 5),
Text = CP.label(cp),
TextXAlignment = Enum.TextXAlignment.Left,
BackgroundColor3 = Theme.Field,
TextSize = 11,
ripple = false,
}, row)
Theme.bind(nameBtn, "BackgroundColor3", "Field")
Corner(nameBtn, 8)
Pad(nameBtn, 8, 0, 4, 0)
local renameBox = Make.input({
Size = nameBtn.Size,
Position = nameBtn.Position,
BackgroundColor3 = Theme.Field,
TextColor3 = Theme.Accent,
Font = Enum.Font.GothamBold,
TextSize = 11,
Visible = false,
}, row)
Corner(renameBox, 8)
Pad(renameBox, 8, 0, 4, 0)
local tpBtn = Make.button({
Size = UDim2.fromOffset(34, 30),
Position = UDim2.new(1, -107, 0, 5),
Text = "TP",
TextSize = 11,
BackgroundColor3 = Theme.Field,
ripple = false,
}, row)
Theme.bind(tpBtn, "BackgroundColor3", "Field")
Theme.bind(tpBtn, "TextColor3", "Accent")
Corner(tpBtn, 8)
local previewBtn = Make.button({
Size = UDim2.fromOffset(30, 30),
Position = UDim2.new(1, -141, 0, 5),
Text = T("View", "Bak"),
TextSize = 11,
BackgroundColor3 = Theme.Field,
ripple = false,
}, row)
Theme.bind(previewBtn, "BackgroundColor3", "Field")
Corner(previewBtn, 8)
local updBtn = Make.button({
Size = UDim2.fromOffset(30, 30),
Position = UDim2.new(1, -69, 0, 5),
Text = "{i:refresh}",
TextSize = 14,
BackgroundColor3 = Theme.Field,
ripple = false,
}, row)
Theme.bind(updBtn, "BackgroundColor3", "Field")
Corner(updBtn, 8)
local delBtn = Make.button({
Size = UDim2.fromOffset(30, 30),
Position = UDim2.new(1, -35, 0, 5),
Text = "{i:close}",
TextSize = 12,
BackgroundColor3 = Theme.Field,
ripple = false,
}, row)
Theme.bind(delBtn, "BackgroundColor3", "Field")
Theme.bind(delBtn, "TextColor3", "Danger")
Corner(delBtn, 8)
hook(nameBtn.MouseButton1Click, function()
renameBox.Text = cp.name
nameBtn.Visible = false
renameBox.Visible = true
renameBox:CaptureFocus()
end)
hook(renameBox.FocusLost, function()
local cleaned = cutText(trim(renameBox.Text), 28)
if cleaned ~= "" and cleaned ~= cp.name then
cp.name = cleaned
CP.save()
CP.syncMarkers()
end
nameBtn.Text = CP.label(cp)
renameBox.Visible = false
nameBtn.Visible = true
end)
hook(tpBtn.MouseButton1Click, function()
guard(T("Teleport", "Işınlan"), function()
for i, item in ipairs(CP.cps) do
if item == cp then
CP.cursor = i
end
end
CP.teleportTo(cp)
end)
end)
hook(previewBtn.MouseButton1Click, function()
guard(T("Preview", "Önizle"), function()
CP.preview(cp)
end)
end)
hook(updBtn.MouseButton1Click, function()
guard(T("Update position", "Konumu güncelle"), function()
cp.cf = CP.currentCF(cp)
CP.save()
CP.syncMarkers()
CP.paintCam()
App.notify(T("Position updated: ", "Konum güncellendi: ") .. cp.name, "ok")
end)
end)
local armed = false
hook(delBtn.MouseButton1Click, function()
if not armed then
armed = true
delBtn.Text = "?"
delBtn.BackgroundColor3 = Theme.Danger
delBtn.TextColor3 = Color3.new(1, 1, 1)
task.delay(2, function()
if armed and delBtn.Parent then
armed = false
delBtn.Text = "{i:close}"
delBtn.BackgroundColor3 = Theme.Field
delBtn.TextColor3 = Theme.Danger
end
end)
return
end
armed = false
CP.remove(cp)
end)
return row
end
function CP.rebuild()
if CP.switches then
for id, ctl in pairs(CP.switches) do
local f = Reg.byId[id]
if f then
ctl.set(f.state, true)
end
end
end
for _, c in ipairs(CP.rowConns) do
c:Disconnect()
end
table.clear(CP.rowConns)
for _, frame in ipairs(CP.rowFrames) do
frame:Destroy()
end
table.clear(CP.rowFrames)
for i, cp in ipairs(CP.ordered()) do
CP.rowFrames[#CP.rowFrames + 1] = CP.buildRow(cp, i)
end
CP.sortBtn.Text = CP.sortMode == "time" and T("{i:sort}Order: added", "{i:sort}Sıra: eklenme")
or T("{i:sort}Order: distance", "{i:sort}Sıra: yakınlık")
CP.countLabel.Text = string.format(T("  SAVED (%d)", "  KAYITLAR (%d)"), #CP.cps)
CP.emptyLabel.Visible = #CP.cps == 0
CP.paintCam()
page.titleLabel.Text = string.format(T("{i:pin}Checkpoints  (%d)", "{i:pin}Checkpoint'ler  (%d)"), #CP.cps)
end
page.onShow = CP.rebuild
do
local footerGroup = Make.frame({
Size = UDim2.new(1, 0, 0, 0),
AutomaticSize = Enum.AutomaticSize.Y,
LayoutOrder = 100000,
}, CP.scroll)
List(footerGroup, 4)
Controls.buttonRow(footerGroup, T("{i:copy}Copy list to clipboard", "{i:copy}Listeyi panoya kopyala"), function()
if #CP.cps == 0 then
error(T("No checkpoints yet", "Henüz checkpoint yok"), 0)
end
local lines = {}
for _, cp in ipairs(CP.cps) do
local p = cp.cf.Position
lines[#lines + 1] = string.format("%s: %.1f, %.1f, %.1f", cp.name, p.X, p.Y, p.Z)
end
if copyText(table.concat(lines, "\n")) then
App.notify(string.format(T("%d checkpoints copied", "%d checkpoint kopyalandı"), #CP.cps), "ok")
else
App.notify(T("No clipboard in this environment", "Bu ortamda pano yok"), "err")
end
end)
local clearBtn = Controls.buttonRow(footerGroup, T("{i:trash}Delete all", "{i:trash}Hepsini sil"), nil)
Pages.armed(clearBtn, T("Delete everything", "Hepsi silinsin"), function()
local n = #CP.cps
table.clear(CP.cps)
CP.cursor = 0
CP.changed()
App.notify(string.format(T("%d checkpoints deleted", "%d checkpoint silindi"), n), "ok")
end)
end
CP.load()
CP.rebuild()
App.onWipe("checkpoints", function()
table.clear(CP.cps)
CP.cursor = 0
CP.counter = 0
CP.changed()
end)
-- ─── Feature cards ───
Reg.addFeature({
id = "checkpoints",
name = T("Checkpoints", "Checkpoint'ler"),
cat = "tool",
kind = "menu",
icon = "cp",
desc = T("Save locations and teleport", "Konumları kaydet ve ışınlan"),
keywords = "kayıtlı konum kaydet ışınlan checkpoint cp save",
run = function()
Pages.open("checkpoints")
end,
})
Reg.addFeature({
id = "cp_save",
hidden = true,
name = T("Save Current Position", "Konumu Checkpoint Yap"),
cat = "tool",
kind = "button",
icon = "cpsave",
desc = T("Save where you are with one tap", "Bulunduğun yeri tek dokunuşla kaydet"),
keywords = "ekle kaydet checkpoint cp konum save",
run = function()
CP.add("")
end,
})
Reg.addFeature({
id = "cp_last",
hidden = true,
name = T("Go to Last Checkpoint", "Son Checkpoint'e Git"),
cat = "tool",
kind = "button",
icon = "cplast",
desc = T("Teleport to the most recently added spot", "En son eklenen konuma ışınlan"),
keywords = "son konum ışınlan checkpoint last",
key = "H",
run = function()
local last = CP.cps[#CP.cps]
if not last then
error(T("Add a checkpoint first", "Önce bir checkpoint ekle"), 0)
end
CP.cursor = #CP.cps
CP.teleportTo(last)
end,
})
Reg.addFeature({
id = "cp_markers",
hidden = true,
name = T("Checkpoint Markers", "Checkpoint İşaretçileri"),
cat = "tool",
icon = "cpmark",
desc = T("Show saved spots in the world", "Kayıtlı konumları dünyada göster"),
keywords = "işaretçi etiket checkpoint göster marker",
run = function(state)
CP.markersOn = state
CP.syncMarkers()
end,
})
Reg.addFeature({
id = "cp_respawn",
hidden = true,
name = T("Return to Last CP on Respawn", "Respawn'da Son CP'ye Dön"),
cat = "tool",
icon = "cpresp",
desc = T("Automatically return to the last spot after dying", "Öldüğünde son konuma otomatik dön"),
keywords = "respawn öldüğünde dön otomatik respawn",
run = function(state)
CP.respawnReturn = state
end,
})
Game.onCharacter(function(char)
if not CP.respawnReturn or #CP.cps == 0 then
return
end
local hrp = char:WaitForChild("HumanoidRootPart", 5)
if not hrp then
return
end
task.wait(0.25)
local last = CP.cps[#CP.cps]
if CP.respawnReturn and last and hrp.Parent then
Game.setRootCF(hrp, last.cf + Vector3.new(0, 3, 0), nil, "checkpoint")
end
end)
end
-- ─── MAP SCANNERS (invisible / no-collide / damage) ───
do
local radius = 0
local customKey = ""
local settingsF = Reg.addFeature({
id = "map_settings",
name = T("Scan Settings", "Tarama Ayarları"),
cat = "map",
kind = "group",
icon = "mapcfg",
desc = T("Radius · keyword", "Yarıçap · anahtar kelime"),
keywords = "yarıçap tarama ayar anahtar kelime radius scan",
})
Reg.addOption(settingsF, {
id = "map_radius",
name = T("Radius (0 = whole map)", "Yarıçap (0 = tüm harita)"),
kind = "number",
min = 0,
max = 5000,
default = 0,
onChange = function(v)
radius = v
end,
})
Reg.addOption(settingsF, {
id = "map_key",
name = T("Extra damage keyword", "Ek hasar kelimesi"),
kind = "text",
default = "",
placeholder = T("e.g. lava", "ör. lava"),
onChange = function(v)
customKey = fold(trim(v))
end,
})
local function isCharacterPart(part)
local model = part:FindFirstAncestorOfClass("Model")
while model do
if Players:GetPlayerFromCharacter(model) then
return true
end
model = model:FindFirstAncestorOfClass("Model")
end
return false
end
local function newScanner(cfg)
local S = { boxes = {}, enabled = false }
local bag = newBag()
local loop = newLoop(cfg.label)
S.loop = loop
local function removeBox(part)
local box = S.boxes[part]
if box then
if box.Parent then
box:Destroy()
end
S.boxes[part] = nil
end
end
local function outsideRadius(part)
if radius <= 0 then
return false
end
local hrp = Game.hrp()
return hrp == nil or (part.Position - hrp.Position).Magnitude > radius
end
local function sync(part)
if not S.enabled then
return
end
if part.Parent and part.Parent.Name == "NovaCP" then
removeBox(part)
return
end
if not part:IsA("BasePart") or part:IsA("Terrain") or not part.Parent or outsideRadius(part) then
removeBox(part)
return
end
local ok, hit = pcall(function()
return not isCharacterPart(part) and cfg.test(part)
end)
if ok and hit then
local box = S.boxes[part]
if not box or not box.Parent then
box = New("BoxHandleAdornment", {
Name = cfg.boxName,
Adornee = part,
Color3 = cfg.color,
Transparency = cfg.transparency,
AlwaysOnTop = true,
ZIndex = cfg.zIndex,
}, part)
S.boxes[part] = box
end
box.Size = part.Size + Vector3.new(0.08, 0.08, 0.08)
else
removeBox(part)
end
end
local function scanOnce()
local mine = loop.token
local hrp = Game.hrp()
if radius > 0 and not hrp then
return
end
if radius > 0 and hrp then
local parts = workspace:GetPartBoundsInRadius(hrp.Position, radius, OverlapParams.new())
local seen = {}
for i, part in ipairs(parts) do
if loop.token ~= mine then
return
end
seen[part] = true
sync(part)
if i % 300 == 0 then
task.wait()
end
end
local stale = {}
for part in pairs(S.boxes) do
if not seen[part] then
stale[#stale + 1] = part
end
end
for _, part in ipairs(stale) do
removeBox(part)
end
else
for i, obj in ipairs(workspace:GetDescendants()) do
if loop.token ~= mine then
return
end
if obj:IsA("BasePart") then
sync(obj)
end
if i % 300 == 0 then
task.wait()
end
end
end
end
function S.setState(state)
S.enabled = state
loop.stop()
bag.clear()
local all = {}
for part in pairs(S.boxes) do
all[#all + 1] = part
end
for _, part in ipairs(all) do
removeBox(part)
end
if not state then
return
end
bag.add(workspace.DescendantAdded:Connect(function(obj)
if S.enabled and obj:IsA("BasePart") then
task.defer(sync, obj)
end
end))
bag.add(workspace.DescendantRemoving:Connect(function(obj)
removeBox(obj)
end))
loop.start(cfg.interval, scanOnce)
end
onCleanup(function()
S.setState(false)
end)
return S
end
local function scannerFeature(def, cfg)
local S = newScanner(cfg)
def.run = function(state)
S.setState(state)
end
local f = Reg.addFeature(def)
S.loop.onFail = function()
f.set(false)
end
return f
end
scannerFeature({
id = "map_invis",
name = T("Invisible Parts", "Görünmez Parçalar"),
cat = "map",
icon = "invis",
desc = T("Shows transparent parts with a box", "Şeffaf parçaları kutuyla gösterir"),
keywords = "invisible görünmez şeffaf parça transparent",
}, {
label = T("Invisible parts", "Görünmez parçalar"),
boxName = "NovaInvisBox",
color = Color3.fromRGB(0, 220, 255),
transparency = 0.65,
zIndex = 5,
interval = 3,
test = function(part)
return part.Transparency >= 0.5
end,
})
scannerFeature({
id = "map_nocollide",
name = T("No-Collide Parts", "Çarpışmasız Parçalar"),
cat = "map",
icon = "nocol",
desc = T("Shows parts you can walk through", "İçinden geçilebilen parçaları gösterir"),
keywords = "no collide geçilebilir çarpışmasız collide",
}, {
label = T("No-collide parts", "Çarpışmasız parçalar"),
boxName = "NovaNoCollideBox",
color = Color3.fromRGB(255, 170, 0),
transparency = 0.68,
zIndex = 5,
interval = 3,
test = function(part)
return part.CanCollide == false
end,
})
local DAMAGE_KEYS = { "damage", "dmg", "kill", "lethal", "harm", "hurt" }
local function hasDamageKey(name)
local text = fold(name)
for _, key in ipairs(DAMAGE_KEYS) do
if contains(text, key) then
return true
end
end
return customKey ~= "" and contains(text, customKey)
end
local function hasStructuralDamage(part)
for attrName, attrVal in pairs(part:GetAttributes()) do
if hasDamageKey(attrName) and ((type(attrVal) == "number" and attrVal > 0) or attrVal == true) then
return true
end
end
if #part:GetChildren() == 0 then
return false
end
local hasTouch = part:FindFirstChildOfClass("TouchTransmitter") ~= nil
local hasScript = false
for _, desc in ipairs(part:GetDescendants()) do
if desc:IsA("NumberValue") or desc:IsA("IntValue") then
if hasDamageKey(desc.Name) and desc.Value > 0 then
return true
end
elseif desc:IsA("BoolValue") then
if hasDamageKey(desc.Name) and desc.Value then
return true
end
elseif desc:IsA("Script") or desc:IsA("LocalScript") or desc:IsA("ModuleScript") then
hasScript = true
end
end
return hasTouch and hasScript
end
scannerFeature({
id = "map_damage",
name = T("Damage Detection (Beta)", "Hasar Tespiti (Beta)"),
cat = "map",
icon = "dmg",
desc = T("Marks parts that may be dangerous", "Tehlikeli olabilecek parçaları işaretler"),
keywords = "damage tehlikeli parça lav hasar kill lava",
}, {
label = T("Damage detection", "Hasar tespiti"),
boxName = "NovaDamageBox",
color = Color3.fromRGB(255, 30, 70),
transparency = 0.58,
zIndex = 6,
interval = 8,
test = function(part)
return part.CanTouch ~= false and hasStructuralDamage(part)
end,
})
end
-- ─── SYSTEM (rejoin, server hop, info, FPS limit, reset, leave) ───
do
Reg.addFeature({
id = "rejoin",
hidden = true,
name = T("Rejoin", "Yeniden Gir"),
cat = "sys",
kind = "button",
icon = "rejoin",
desc = T("Reconnect to the same server", "Aynı sunucuya yeniden bağlan"),
keywords = "yeniden gir bağlan rejoin reconnect",
run = function()
App.notify(T("Reconnecting...", "Yeniden bağlanılıyor..."), "info")
App.logEvent("server", T("Rejoin", "Yeniden giriş"))
if #Players:GetPlayers() <= 1 then
TeleportService:Teleport(game.PlaceId, lp)
else
TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, lp)
end
end,
})
local hopMode = "random"
Reg.addFeature({
id = "serverhop",
hidden = true,
name = T("Server Hop", "Sunucu Değiştir"),
cat = "sys",
kind = "button",
icon = "srvhop",
desc = T("Switch to another server", "Başka bir sunucuya geç"),
keywords = "sunucu değiştir hop server switch",
run = function()
App.notify(T("Searching for a server...", "Sunucu aranıyor..."), "info")
local url = string.format(
"https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100",
game.PlaceId
)
local body = httpGet(url)
local candidates = {}
if body then
local ok, data = pcall(function()
return HttpService:JSONDecode(body)
end)
if ok and type(data) == "table" and type(data.data) == "table" then
for _, server in ipairs(data.data) do
if
type(server) == "table"
and server.id ~= game.JobId
and type(server.playing) == "number"
and type(server.maxPlayers) == "number"
and server.playing < server.maxPlayers - 1
then
candidates[#candidates + 1] = server
end
end
end
end
if #candidates == 0 then
App.notify(T("No suitable server found, joining a new one", "Uygun sunucu bulunamadı, yeni sunucuya geçiliyor"), "warn")
TeleportService:Teleport(game.PlaceId, lp)
return
end
local pick
if hopMode == "lowpop" then
table.sort(candidates, function(x, y)
return x.playing < y.playing
end)
pick = candidates[1]
else
pick = candidates[math.random(1, #candidates)]
end
App.logEvent("server", T("Server hop: ", "Sunucu değiştirme: ") .. string.sub(tostring(pick.id), 1, 8))
TeleportService:TeleportToPlaceInstance(game.PlaceId, pick.id, lp)
end,
})
Reg.addOption(Reg.byId.servers, {
id = "hop_mode",
name = T("Server choice", "Sunucu seçimi"),
kind = "choice",
default = "random",
choices = {
{ "random", nil, T("Random", "Rastgele") },
{ "lowpop", nil, T("Least crowded", "Az kalabalık") },
},
onChange = function(v)
hopMode = v
end,
})
Reg.addFeature({
id = "copy_join",
hidden = true,
name = T("Server Info", "Sunucu Bilgisi"),
cat = "sys",
kind = "button",
icon = "srvinfo",
desc = T("Copies the join code to clipboard", "Katılma kodunu panoya kopyalar"),
keywords = "jobid placeid sunucu kod kopyala katıl join code",
run = function()
local code = string.format(
'game:GetService("TeleportService"):TeleportToPlaceInstance(%d, "%s", game.Players.LocalPlayer)',
game.PlaceId,
tostring(game.JobId)
)
if copyText(code) then
App.notify(T("Join code copied", "Katılma kodu kopyalandı"), "ok")
else
App.notify("PlaceId " .. tostring(game.PlaceId) .. T(" · No clipboard", " · Pano yok"), "warn")
end
end,
})
local capValue = 144
local capFeature = Reg.addFeature({
id = "fpscap",
name = T("FPS Limit", "FPS Sınırı"),
cat = "sys",
icon = "fpscap",
desc = T("Changes the game's FPS cap", "Oyunun FPS sınırını değiştirir"),
keywords = "fps limit sınır cap",
run = function(state)
Game.requireCap(Caps.fpsCap, T("This environment does not support setfpscap", "Bu ortam setfpscap desteklemiyor"))
setfpscap(state and capValue or 0)
end,
})
Reg.addOption(capFeature, {
id = "fps_cap",
name = T("Limit (FPS)", "Sınır (FPS)"),
kind = "number",
min = 10,
max = 360,
default = 144,
onChange = function(v)
capValue = v
if capFeature.state and Caps.fpsCap then
setfpscap(capValue)
end
end,
})
onCleanup(function()
if Caps.fpsCap and capFeature.state then
pcall(setfpscap, 0)
end
end)
-- ─── Reset character and leave game ───
local keepSpot = false
local leaveMode = "close"
local spotConn = nil
local function stopWaiting()
if spotConn then
spotConn:Disconnect()
spotConn = nil
end
end
onCleanup(stopWaiting)
local function armedCard(f, hint, action)
if f.armedUntil and os.clock() < f.armedUntil then
f.armedUntil = nil
f.descLabel.Text = f.desc
Reg.paint(f)
action()
return
end
local deadline = os.clock() + 3
f.armedUntil = deadline
f.descLabel.Text = "! " .. hint
f.stroke.Color = Theme.Danger
f.stroke.Transparency = 0.05
f.title.TextColor3 = Theme.Danger
f.iconBox.BackgroundColor3 = Theme.Danger:Lerp(Theme.Field, 0.75)
App.notify(hint, "warn")
task.delay(3, function()
if f.armedUntil == deadline then
f.armedUntil = nil
f.descLabel.Text = f.desc
Reg.paint(f)
end
end)
end
local function isGone(char, hum)
return lp.Character ~= char or not char.Parent or hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead
end
local function killCharacter(char, hum)
local methods = {
function()
hum.Health = 0
end,
function()
hum:ChangeState(Enum.HumanoidStateType.Dead)
end,
function()
char:BreakJoints()
end,
function()
local head = char:FindFirstChild("Head")
if head then
head:Destroy()
end
end,
}
for _, method in ipairs(methods) do
pcall(method)
task.wait(0.3)
if isGone(char, hum) then
return true
end
end
return false
end
local function waitForRespawn(spot)
stopWaiting()
local conn
conn = lp.CharacterAdded:Connect(function(newChar)
if spotConn ~= conn then
return
end
stopWaiting()
local newHrp = newChar:WaitForChild("HumanoidRootPart", 5)
if newHrp then
task.wait(0.25)
if newHrp.Parent then
Game.setRootCF(newHrp, spot)
App.notify(T("Back at the same spot", "Aynı konuma dönüldü"), "ok")
end
end
end)
spotConn = conn
task.delay(Players.RespawnTime + 10, function()
if spotConn == conn then
stopWaiting()
end
end)
end
local function leaveGame()
if Store.data.autosave and Caps.files then
pcall(Core.snapshot)
Store.write()
end
App.notify(T("Leaving the game...", "Oyundan çıkılıyor..."), "info")
task.wait(0.4)
if leaveMode == "close" then
local ok = pcall(function()
game:Shutdown()
end)
if ok then
task.wait(2)
end
end
lp:Kick("\n" .. APP_NAME .. ": " .. T("You left the game", "Oyundan ayrıldın"))
end
local reset = Reg.addFeature({
id = "reset_char",
name = T("Reset Character", "Karakteri Sıfırla"),
cat = "sys",
kind = "button",
icon = "resetchar",
desc = T("Respawns your character", "Karakterini yeniden doğurur"),
keywords = "sıfırla karakter öl yeniden doğ respawn reset kill die",
run = function()
local char, hum = lp.Character, Game.hum()
if not char or not hum or hum.Health <= 0 then
App.notify(T("No living character to reset", "Sıfırlanacak canlı karakter yok"), "warn")
return
end
local hrp = Game.hrp()
if keepSpot and hrp then
waitForRespawn(hrp.CFrame)
end
if killCharacter(char, hum) then
App.notify(T("Character reset", "Karakter sıfırlandı"), "ok")
else
stopWaiting()
App.notify(T("The game blocked the reset", "Oyun sıfırlamayı engelledi"), "err")
end
end,
})
Reg.addOption(reset, {
id = "reset_keep_spot",
name = T("Respawn at the same spot", "Aynı konumda doğ"),
kind = "bool",
default = false,
onChange = function(v)
keepSpot = v
end,
})
local leave = Reg.addFeature({
id = "leave_game",
name = T("Leave Game", "Oyundan Çık"),
cat = "sys",
kind = "button",
icon = "leave",
desc = T("Leaves the game (tap twice)", "Oyundan çıkar (iki kez dokun)"),
keywords = "çık ayrıl oyundan çık kapat leave quit exit disconnect close",
run = function(_, card)
armedCard(card, T("Tap again to leave the game", "Çıkmak için tekrar dokun"), leaveGame)
end,
})
Reg.addOption(leave, {
id = "leave_mode",
name = T("Leave method", "Çıkış yöntemi"),
kind = "choice",
default = "close",
choices = {
{ "close", nil, T("Close Roblox", "Roblox'u kapat") },
{ "menu", nil, T("Back to menu", "Menüye dön") },
},
onChange = function(v)
leaveMode = v
end,
})
end
-- ─── Stats HUD: FPS, ping, session time and (optionally) position in a corner ───
do
local Hud = { label = nil, frames = 0, acc = 0, fps = 0, ping = true, pos = false, corner = "tr" }
local bag = newBag()
local function readPing()
local ok, value = pcall(function()
return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
end)
if ok and type(value) == "number" then
return math.floor(value + 0.5)
end
return nil
end
local function hudText()
local parts = { "FPS " .. (Hud.fps > 0 and tostring(Hud.fps) or "--") }
if Hud.ping then
local p = readPing()
parts[#parts + 1] = p and (tostring(p) .. " ms") or "-- ms"
end
parts[#parts + 1] = Session.uptime()
local out = table.concat(parts, "  ·  ")
if Hud.pos then
local hrp = Game.hrp()
if hrp then
local p = hrp.Position
out = out .. string.format("\nXYZ  %d, %d, %d", math.floor(p.X + 0.5), math.floor(p.Y + 0.5), math.floor(p.Z + 0.5))
end
end
return out
end
local function refresh()
if Hud.label and alive(Hud.label) then
Hud.label.Text = hudText()
end
end
local function place()
local lbl = Hud.label
if not (lbl and alive(lbl)) then
return
end
local right = Hud.corner == "tr" or Hud.corner == "br"
local bottom = Hud.corner == "br" or Hud.corner == "bl"
lbl.AnchorPoint = Vector2.new(right and 1 or 0, bottom and 1 or 0)
lbl.Position = UDim2.new(right and 1 or 0, right and -10 or 10, bottom and 1 or 0, bottom and -10 or 46)
lbl.TextXAlignment = right and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
end
local function build()
if Hud.label and alive(Hud.label) then
return
end
local lbl = New("TextLabel", {
Name = "StatsHud",
AutomaticSize = Enum.AutomaticSize.XY,
Size = UDim2.fromOffset(0, 0),
BackgroundTransparency = 0.35,
BorderSizePixel = 0,
Font = Enum.Font.GothamMedium,
TextSize = 13,
Text = "",
ZIndex = 60,
}, Gui)
Theme.bind(lbl, "BackgroundColor3", "Bg")
Theme.bind(lbl, "TextColor3", "Text")
Corner(lbl, 8)
New("UIPadding", {
PaddingLeft = UDim.new(0, 8),
PaddingRight = UDim.new(0, 8),
PaddingTop = UDim.new(0, 4),
PaddingBottom = UDim.new(0, 4),
}, lbl)
Hud.label = lbl
place()
end
local function stopHud()
bag.clear()
if Hud.label then
pcall(function()
Hud.label:Destroy()
end)
Hud.label = nil
end
end
local function startHud()
stopHud()
build()
Hud.frames, Hud.acc = 0, 0
refresh()
bag.add(RunService.Heartbeat:Connect(function(dt)
Hud.frames = Hud.frames + 1
Hud.acc = Hud.acc + dt
if Hud.acc >= 0.5 then
Hud.fps = math.floor(Hud.frames / Hud.acc + 0.5)
Hud.frames, Hud.acc = 0, 0
refresh()
end
end))
end
onCleanup(stopHud)
local hudFeature = Reg.addFeature({
id = "hud",
name = T("Stats HUD", "Durum Paneli"),
cat = "sys",
icon = "hud",
desc = T("FPS, ping and session time on screen", "Ekranda FPS, ping ve oturum süresi"),
keywords = "fps ping hud panel durum performans süre stats overlay",
run = function(state)
if state then
startHud()
else
stopHud()
end
end,
})
Reg.addOption(hudFeature, {
id = "hud_ping",
name = T("Show ping", "Ping göster"),
kind = "bool",
default = true,
onChange = function(v)
Hud.ping = v
refresh()
end,
})
Reg.addOption(hudFeature, {
id = "hud_pos",
name = T("Show position (XYZ)", "Konumu göster (XYZ)"),
kind = "bool",
default = false,
onChange = function(v)
Hud.pos = v
refresh()
end,
})
Reg.addOption(hudFeature, {
id = "hud_corner",
name = T("Corner", "Köşe"),
kind = "choice",
default = "tr",
choices = {
{ "tr", nil, T("Top right", "Sağ üst") },
{ "tl", nil, T("Top left", "Sol üst") },
{ "br", nil, T("Bottom right", "Sağ alt") },
{ "bl", nil, T("Bottom left", "Sol alt") },
},
onChange = function(v)
Hud.corner = v
place()
end,
})
end
-- ─── Event log page: newest first, options, copy and clear ───
do
local ev = App.events
local page = Pages.create("eventlog", T("{i:history}Event log", "{i:history}Etkinlik günlüğü"))
local sc = Pages.scroll(page.body)
Pages.title(sc, T("  OPTIONS", "  SEÇENEKLER"), 1)
local gOpt = Pages.group(sc, 2)
local function opt(key, en, tr)
Controls.boolRow(gOpt, {
name = T(en, tr),
value = ev.opt[key],
onChange = function(v)
ev.opt[key] = v
end,
})
end
opt("features", "Feature toggles", "Özellik açma/kapama")
opt("teleports", "Named teleports", "Işınlanmalar")
opt("servers", "Server changes", "Sunucu değişiklikleri")
opt("players", "Players joining and leaving", "Oyuncu giriş ve çıkışları")
Pages.title(sc, T("  EVENTS", "  OLAYLAR"), 3)
local gList = Pages.group(sc, 4)
local SHOWN = 80
local function render()
for _, child in ipairs(gList:GetChildren()) do
if child:IsA("GuiObject") then
child:Destroy()
end
end
local items = ev.items
if #items == 0 then
Controls.infoRow(gList, T("No events yet.", "Henüz olay yok."))
return
end
for i = #items, math.max(1, #items - SHOWN + 1), -1 do
local e = items[i]
Controls.infoRow(gList, "[" .. e.at .. "] " .. e.text)
end
end
Pages.title(sc, T("  ACTIONS", "  İŞLEMLER"), 5)
local gAct = Pages.group(sc, 6)
Controls.buttonRow(gAct, T("Refresh", "Yenile"), render, "accent")
Controls.buttonRow(gAct, T("Copy all", "Hepsini kopyala"), function()
local lines = {}
for _, e in ipairs(ev.items) do
lines[#lines + 1] = "[" .. e.at .. "] " .. e.text
end
if #lines == 0 then
App.notify(T("Nothing to copy", "Kopyalanacak bir şey yok"), "warn")
elseif copyText(table.concat(lines, "\n")) then
App.notify(T("Log copied", "Günlük kopyalandı"), "ok")
else
App.notify(T("Copy is not supported here", "Bu ortamda kopyalama desteklenmiyor"), "err")
end
end)
local clearBtn = Controls.buttonRow(gAct, T("Clear", "Temizle"), nil, "danger")
Pages.armed(clearBtn, T("Clear the log", "Günlüğü temizle"), function()
ev.items = {}
render()
App.notify(T("Log cleared", "Günlük temizlendi"), "info")
end)
Reg.addFeature({
id = "event_log",
name = T("Event log", "Etkinlik günlüğü"),
cat = "sys",
kind = "menu",
icon = "alerts",
desc = T("Joins, toggles, teleports and server changes, copyable", "Girişler, açmalar, ışınlanmalar ve sunucu değişiklikleri, kopyalanabilir"),
keywords = "etkinlik günlük log olay event kayıt history geçmiş",
run = function()
render()
Pages.open("eventlog")
end,
})
track(Players.PlayerAdded:Connect(function(plr)
if plr ~= lp then
App.logEvent("player", T("Joined: ", "Girdi: ") .. plr.Name)
end
end))
track(Players.PlayerRemoving:Connect(function(plr)
if plr ~= lp then
App.logEvent("player", T("Left: ", "Çıktı: ") .. plr.Name)
end
end))
end
-- ─── Join / leave alerts ───
do
local A = { leave = true, friendsOnly = false, on = false }
local bag = newBag()
local function announce(plr, joined)
if plr == lp or not A.on then
return
end
if not joined and not A.leave then
return
end
local function post()
if not A.on then
return
end
local who = plr.DisplayName ~= plr.Name and (plr.DisplayName .. " (@" .. plr.Name .. ")") or plr.Name
if joined then
App.notify(string.format(T("%s joined", "%s katıldı"), who), "info")
else
App.notify(string.format(T("%s left", "%s ayrıldı"), who), "info")
end
end
if A.friendsOnly then
task.spawn(function()
local ok, isFriend = pcall(function()
return lp:IsFriendsWith(plr.UserId)
end)
if ok and isFriend == true then
post()
end
end)
else
post()
end
end
local alertsFeature = Reg.addFeature({
id = "alerts",
name = T("Join / Leave Alerts", "Giriş / Çıkış Bildirimi"),
cat = "sys",
icon = "alerts",
desc = T("Notifies when players join or leave", "Oyuncu girince veya çıkınca haber verir"),
keywords = "bildirim oyuncu giriş çıkış katıl ayrıl alert join leave notify",
run = function(state)
A.on = state
bag.clear()
if state then
bag.add(Players.PlayerAdded:Connect(function(plr)
announce(plr, true)
end))
bag.add(Players.PlayerRemoving:Connect(function(plr)
announce(plr, false)
end))
end
end,
})
Reg.addOption(alertsFeature, {
id = "alerts_leave",
name = T("Also alert on leave", "Çıkışı da bildir"),
kind = "bool",
default = true,
onChange = function(v)
A.leave = v
end,
})
Reg.addOption(alertsFeature, {
id = "alerts_friends",
name = T("Friends only", "Sadece arkadaşlar"),
kind = "bool",
default = false,
onChange = function(v)
A.friendsOnly = v
end,
})
onCleanup(function()
A.on = false
end)
end
-- ─── Back to death point ───
do
local D = { cf = nil }
local bag = newBag()
Game.onCharacter(function(char)
local hum = char:WaitForChild("Humanoid", 10)
if not hum then
return
end
bag.clear()
bag.add(hum.Died:Connect(function()
local hrp = char:FindFirstChild("HumanoidRootPart")
if hrp then
D.cf = hrp.CFrame
end
end))
end)
Reg.addFeature({
id = "deathpt",
name = T("Back to Death Point", "Ölüm Noktasına Dön"),
cat = "move",
kind = "button",
icon = "deathpt",
desc = T("Teleports to where you last died", "En son öldüğün yere ışınlar"),
keywords = "ölüm nokta geri dön death point back respawn",
run = function()
if not D.cf then
error(T("No death recorded yet", "Henüz kayıtlı bir ölüm yok"), 0)
end
local hrp = Game.hrp()
if not hrp then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
Game.setRootCF(hrp, D.cf + Vector3.new(0, 3, 0), nil, "death")
hrp.AssemblyLinearVelocity = Vector3.new()
App.notify(T("Returned to your last death point", "Son ölüm noktana dönüldü"), "ok")
end,
})
end
-- ─── Go to coordinates and teleport to spawn ───
do
local coordText = ""
local function parseXYZ(text)
local nums = {}
for token in string.gmatch(tostring(text or ""), "[-+]?%d+%.?%d*") do
local n = tonumber(token)
if not n or math.abs(n) > 1e7 then
return nil
end
nums[#nums + 1] = n
if #nums == 3 then
return Vector3.new(nums[1], nums[2], nums[3])
end
end
return nil
end
local gotoFeature = Reg.addFeature({
id = "goto",
name = T("Go to Coordinates", "Koordinata Git"),
cat = "move",
kind = "button",
icon = "gotoxyz",
desc = T("Teleports to the X, Y, Z typed below", "Aşağıya yazılan X, Y, Z noktasına ışınlar"),
keywords = "koordinat git ışınlan teleport coordinates xyz konum position",
run = function()
local pos = parseXYZ(coordText)
if not pos then
error(T("Type coordinates like: 10, 5, -20", "Koordinatı şöyle yaz: 10, 5, -20"), 0)
end
local hrp = Game.hrp()
if not hrp then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
Game.setRootCF(hrp, CFrame.new(pos) * (hrp.CFrame - hrp.Position), nil, "coord")
hrp.AssemblyLinearVelocity = Vector3.new()
App.notify(string.format("%.1f, %.1f, %.1f", pos.X, pos.Y, pos.Z), "ok")
end,
})
Reg.addOption(gotoFeature, {
id = "goto_xyz",
name = "X, Y, Z",
kind = "text",
default = "",
placeholder = T("e.g. 10, 5, -20", "ör. 10, 5, -20"),
onChange = function(v)
coordText = tostring(v or "")
end,
})
Reg.addFeature({
id = "spawntp",
name = T("Teleport to Spawn", "Başlangıç Noktasına Git"),
cat = "move",
kind = "button",
icon = "spawntp",
desc = T("Teleports to the map's spawn point", "Haritanın doğuş noktasına ışınlar"),
keywords = "spawn doğuş başlangıç ışınlan teleport",
run = function()
local hrp = Game.hrp()
if not hrp then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
local spawn = lp.RespawnLocation
if not (spawn and spawn:IsDescendantOf(workspace)) then
spawn = workspace:FindFirstChildWhichIsA("SpawnLocation", true)
end
if not spawn then
error(T("No spawn point found on this map", "Bu haritada doğuş noktası bulunamadı"), 0)
end
Game.setRootCF(hrp, spawn.CFrame + Vector3.new(0, spawn.Size.Y / 2 + 3, 0), nil, "spawn")
hrp.AssemblyLinearVelocity = Vector3.new()
App.notify(T("Teleported to spawn", "Doğuş noktasına gidildi"), "ok")
end,
})
end
do
local page = Pages.create("guide", T("{i:book}Guide", "{i:book}Rehber"))
local scroll = nil
local function card(parent, order, heading, body)
local g = Pages.group(parent, order)
local h = Make.label({
Name = "Heading",
Text = heading,
TextColor3 = Theme.Accent,
Font = Enum.Font.GothamBold,
TextSize = 13,
Size = UDim2.new(1, 0, 0, 18),
LayoutOrder = 1,
}, g)
Theme.bind(h, "TextColor3", "Accent")
Make.text({
Name = "Body",
Text = body,
TextSize = 12,
LayoutOrder = 2,
}, g)
end
local function build()
if scroll then
scroll:Destroy()
end
scroll = Pages.scroll(page.body)
local key = Store.data.keyWindow or "RightShift"
local n = 0
local function add(heading, body)
n = n + 1
card(scroll, n, heading, body)
end
add(T("Welcome", "Hoş geldin"), T(
"NovaHub brings movement, visuals, tools and checkpoints together in one window. This guide covers the basics. You can open it again from Settings > Diagnostics.",
"NovaHub hareket, görsel, araç ve checkpoint özelliklerini tek pencerede toplar. Bu rehber temel kullanımı anlatır. Ayarlar > Tanılama bölümünden istediğin zaman tekrar açabilirsin."))
add(T("Opening the window", "Pencereyi açmak"), string.format(T(
"Press %s to show or hide the window. The round N button does the same and can be dragged anywhere on screen. Drag the header to move the window.",
"Pencereyi açmak veya kapatmak için %s tuşuna bas. Yuvarlak N düğmesi de aynı işi görür ve ekranın istediğin yerine sürüklenebilir. Pencereyi taşımak için üst başlığı sürükle."), key))
add(T("Finding features", "Özellik bulmak"), T(
"The category chips filter the list and the search box finds features by name. Tap the star on a card to add it to Favorites. Recent lists what you used last.",
"Kategori çipleri listeyi filtreler, arama kutusu özellikleri ada göre bulur. Bir kartın yıldızına dokunursan Favorilere eklenir. Son kullanılan, en son çalıştırdıkların listesidir."))
add(T("Reading a card", "Kartları okumak"), T(
"A switch turns a feature on or off. The play button runs a one-time action. Cards with a small down arrow open their options, such as sliders and text boxes.",
"Anahtar, özelliği açıp kapatır. Oynat düğmesi tek seferlik bir işlemi çalıştırır. Küçük aşağı ok bulunan kartlar seçeneklerini (kaydırıcı, metin kutusu) açar."))
add(T("Keyboard shortcuts (PC)", "Klavye kısayolları (PC)"), T(
"Open Settings > Shortcuts and turn on keyboard shortcuts. Then set a key on a card's Hotkey row. Shortcuts never fire while you are typing.",
"Ayarlar > Kısayollar bölümünden klavye kısayollarını aç. Sonra bir kartın Kısayol satırından tuş ata. Yazı yazarken kısayollar çalışmaz."))
add(T("Checkpoints", "Checkpoint'ler"), T(
"The Checkpoints page saves your current spot. TP teleports you there, the View button previews it with the freecam and the refresh button moves the saved spot to where you stand now. Camera spots saved from the freecam section are marked [cam].",
"Checkpoint sayfası bulunduğun konumu kaydeder. TP seni oraya ışınlar, Bak düğmesi noktayı serbest kamerayla önizler, yenile düğmesi kayıtlı noktayı bulunduğun yere taşır. Serbest kamera bölümünden kaydedilen kamera noktaları [cam] ile işaretlenir."))
add(T("Freecam", "Serbest kamera"), T(
"PC: WASD moves, Space or E rises, Q or Shift drops, hold the right mouse button to look and use the wheel to raise or lower. Mobile: the left joystick flies along your view, drag on the right half to look and swipe with two fingers to climb or drop.",
"PC: WASD hareket eder, Space veya E yükselir, Q veya Shift alçalır, bakmak için sağ fare tuşunu basılı tut, tekerlekle yükselip alçal. Mobil: sol joystick bakış yönünde uçurur, sağ yarıda sürükleyerek bakarsın, iki parmakla kaydırarak yükselir veya alçalırsın."))
add(T("Recorder", "Kaydedici"), T(
"Tools > Recorder: records your movement and plays it back. Start a take after the countdown, stop it when you are done, and it is added to the list. Playback can run at a set speed and repeat a number of times, from the saved start point or from where you stand.",
"Araçlar > Kaydedici: hareketini kaydeder ve tekrar oynatır. Geri sayımdan sonra kaydı başlat, bitince durdur; kayıt listeye eklenir. Oynatma ayarlı hızda ve istediğin tekrar sayısında çalışır; kayıtlı başlangıç noktasından ya da bulunduğun yerden başlayabilir."))
add(T("Go to Coordinates", "Koordinata Git"), T(
"Movement > Go to Coordinates: type X, Y, Z (for example 10, 5, -20) and teleport to that point.",
"Hareket > Koordinata Git: X, Y, Z yaz (örneğin 10, 5, -20) ve o noktaya ışınlan."))
add(T("Server position", "Sunucudaki konum"), T(
"Visuals > Server position: draws a ghost where the server probably has you right now. The server receives your position about one ping late, so the ghost shows where you were that long ago. It is an estimate, not the server's real state. Options: delay source (auto from ping, or manual), color, transparency, size, text only, distance warning and pull-back detection, where a sudden jump is reported as a pull-back.",
"Görsel > Sunucudaki konum: sunucunun büyük ihtimalle seni şu an nerede gördüğünü bir hayalet olarak çizer. Sunucu konumunu yaklaşık bir ping gecikmeyle alır, bu yüzden hayalet o kadar önceki konumunu gösterir. Bu bir tahmin, sunucunun gerçek durumu değil. Seçenekler: gecikme kaynağı (ping'den otomatik ya da elle), renk, saydamlık, boyut, sadece yazı, uzaklık uyarısı ve geri çekme algılama (ani sıçrama geri çekme olarak bildirilir)."))
add(T("Saving and profiles", "Kayıt ve profiller"), T(
"Settings > Saving keeps your settings in a file. Auto-save writes changes as you make them, and Load automatically on start restores them when the script runs. Profiles has three save slots and share codes you can copy and paste.",
"Ayarlar > Kayıt, ayarlarını bir dosyaya kaydeder. Otomatik kaydet değişiklikleri anında yazar, Girişte otomatik yükle betik çalıştığında ayarları geri getirir. Profiller üç kayıt yuvası ve kopyalanıp yapıştırılabilen paylaşım kodları sunar."))
add(T("Sound", "Sesler"), T(
"Settings > Notifications: sounds for notifications, volume, errors only, an optional button click sound and a test button.",
"Ayarlar > Bildirimler: bildirimler için sesler, ses seviyesi, sadece hatalar, isteğe bağlı tıklama sesi ve test düğmesi."))
add(T("Auto clicker", "Otomatik tıklayıcı"), T(
"Tools > Auto Clicker: click at the cursor or at saved points, choose the button, interval, count and random offset. Start and Stop are on its page.",
"Araçlar > Otomatik Tıklayıcı: imleçte veya kayıtlı noktalarda tıkla, tuş, aralık, sayı ve rastgele sapmayı seç. Başlat ve Durdur sayfasındadır."))
add(T("Target info", "Hedef bilgisi"), T(
"Target > Target info: identity, team, stats, character state, distance and deaths of the selected target. Alerts warn when it dies or goes too far.",
"Hedef > Hedef bilgisi: seçili hedefin kimliği, takımı, istatistikleri, karakter durumu, uzaklığı ve ölümleri. Uyarılar öldüğünde ya da çok uzaklaştığında çıkar."))
add(T("Servers", "Sunucular"), T(
"System > Servers: all public servers of this game, sorted, with join. Find a player to see if they are online and where, when their privacy allows it.",
"Sistem > Sunucular: bu oyunun tüm herkese açık sunucuları, sıralı ve katılınabilir. Gizlilik izin verirse bir oyuncuyu arayıp çevrimiçi olup olmadığını ve yerini görebilirsin."))
add(T("Crosshair, No Ragdoll, Auto Rejoin", "Nişangah, Ragdoll engeli, Otomatik yeniden katıl"), T(
"Crosshair (Visuals) draws a dot in the middle of the screen. No Ragdoll (Movement) keeps you on your feet. Auto Rejoin (System) joins the same server again after a disconnect.",
"Nişangah (Görsel) ekranın ortasında bir nokta çizer. Ragdoll engeli (Hareket) ayakta kalmanı sağlar. Otomatik yeniden katıl (Sistem) bağlantı koptuğunda aynı sunucuya tekrar girer."))
add(T("Undo and emergency stop", "Geri alma ve acil durdurma"), T(
"Profiles > History lists recent changes. Undo last change reverts the newest one. Turn off all features stops everything at once.",
"Profiller > Geçmiş son değişiklikleri listeler. Son değişikliği geri al en yenisini geri alır. Tüm özellikleri kapat hepsini bir anda durdurur."))
add(T("Notifications", "Bildirimler"), T(
"Messages appear at the bottom of the screen. Settings > Notifications chooses whether you see everything or only errors. The full log stays in Settings even when popups are hidden.",
"Mesajlar ekranın alt ortasında çıkar. Ayarlar > Bildirimler her şeyi mi yoksa sadece hataları mı göstereceğini seçer. Açılır mesajlar gizli olsa bile tam günlük Ayarlar'da kalır."))
add(T("If something breaks", "Bir sorun olursa"), T(
"Settings > Diagnostics > Copy diagnostics report copies a summary of your setup. Paste it when you ask for help.",
"Ayarlar > Tanılama > Tanılama raporunu kopyala, kurulumunun bir özetini kopyalar. Yardım isterken yapıştır."))
end
page.onShow = function()
build()
Store.data.guideSeen = true
Store.queue()
end
function App.openGuide()
App.setWindow(true)
Pages.open("guide")
end
end
do
local REC = {
file = "NovaHub_recordings_" .. tostring(game.PlaceId) .. ".json",
list = {},
counter = 0,
recording = nil,
playing = nil,
chain = {},
selected = nil,
savePending = false,
}
local settings = {
fps = 30,
speed = 1,
loops = "1",
pause = 0.5,
mode = "move",
start = "teleport",
countdown = 3,
maxSec = 300,
}
local FPS_CHOICES = { "10", "20", "30", "60" }
local LOOP_CHOICES = { "1", "2", "3", "5", "inf" }
local FRAME_FIELDS = { "t", "x", "y", "z", "yaw", "mx", "mz", "ws", "j" }
local recLoop = newLoop("Recorder")
local ContextActionService = game:GetService("ContextActionService")
local LOCK_ACTION = "NovaHubRecorderLock"
local LOCK_KEYS = {
Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D,
Enum.KeyCode.Space, Enum.KeyCode.LeftShift, Enum.KeyCode.Up, Enum.KeyCode.Down,
Enum.KeyCode.Left, Enum.KeyCode.Right,
}
local lockedControls = nil
local function lockControls()
if not lockedControls then
local ok, controls = pcall(function()
local playerModule = require(lp.PlayerScripts:WaitForChild("PlayerModule", 3))
return playerModule:GetControls()
end)
if ok and controls then
pcall(function()
controls:Disable()
end)
lockedControls = controls
end
end
ContextActionService:BindActionAtPriority(LOCK_ACTION, function()
return Enum.ContextActionResult.Sink
end, false, Enum.ContextActionPriority.High.Value, table.unpack(LOCK_KEYS))
end
local function unlockControls()
ContextActionService:UnbindAction(LOCK_ACTION)
if lockedControls then
pcall(function()
lockedControls:Enable()
end)
lockedControls = nil
end
end
local function shorten(s, n)
s = tostring(s or "")
if #s > n then
return string.sub(s, 1, n)
end
return s
end
local function inList(list, v)
for _, item in ipairs(list) do
if item == v then
return true
end
end
return false
end
local function fmtDur(sec)
sec = math.max(0, tonumber(sec) or 0)
local m = math.floor(sec / 60)
return string.format("%d:%04.1f", m, sec - m * 60)
end
local function lerpNum(a, b, k)
return a + (b - a) * k
end
local function lerpAngle(a, b, k)
local d = (b - a + math.pi) % (2 * math.pi) - math.pi
return a + d * k
end
local function locate(frames, index, elapsed)
local i = index
while i < #frames and frames[i + 1].t <= elapsed do
i = i + 1
end
local a = frames[i]
local b = frames[math.min(i + 1, #frames)]
local span = b.t - a.t
local k = 0
if span > 0 then
k = clamp((elapsed - a.t) / span, 0, 1)
end
return i, k
end
local function validFrame(f)
if type(f) ~= "table" then
return false
end
for _, key in ipairs(FRAME_FIELDS) do
if type(f[key]) ~= "number" then
return false
end
end
return true
end
local function validTake(frames)
if type(frames) ~= "table" or #frames < 2 then
return false
end
local prev = -1
for _, f in ipairs(frames) do
if not validFrame(f) or f.t < prev then
return false
end
prev = f.t
end
return true
end
local function rootNow()
local hrp, hum = Game.hrp(), Game.hum()
if not (hrp and hum) or hum.Health <= 0 then
return nil, nil
end
return hrp, hum
end
local function sample(take, now)
local hrp, hum = rootNow()
if not hrp then
return nil
end
local p, look, md = hrp.Position, hrp.CFrame.LookVector, hum.MoveDirection
local jumped = take.pendingJump and 1 or 0
take.pendingJump = false
return {
t = round(now - take.t0, 3),
x = round(p.X, 2),
y = round(p.Y, 2),
z = round(p.Z, 2),
yaw = round(math.atan2(-look.X, -look.Z), 3),
mx = round(md.X, 2),
mz = round(md.Z, 2),
ws = round(hum.WalkSpeed, 1),
j = jumped,
}
end
function REC.chainIds()
local ids = {}
for _, e in ipairs(REC.chain) do
ids[#ids + 1] = e.id
end
return ids
end
function REC.save()
if not Caps.files or REC.savePending then
return
end
REC.savePending = true
task.delay(1, function()
REC.savePending = false
pcall(writefile, REC.file, HttpService:JSONEncode({
version = 1,
counter = REC.counter,
settings = settings,
list = REC.list,
chain = REC.chainIds(),
}))
end)
end
function REC.load()
if not Caps.files then
return
end
local data = readJson(REC.file)
if type(data) ~= "table" then
return
end
if type(data.settings) == "table" then
for key, default in pairs(settings) do
if type(data.settings[key]) == type(default) then
settings[key] = data.settings[key]
end
end
end
if not inList(FPS_CHOICES, string.format("%d", math.floor(tonumber(settings.fps) or 30))) then
settings.fps = 30
end
settings.speed = clamp(tonumber(settings.speed) or 1, 0.25, 3)
if not inList(LOOP_CHOICES, settings.loops) then
settings.loops = "1"
end
settings.pause = clamp(tonumber(settings.pause) or 0.5, 0, 10)
if settings.mode ~= "move" and settings.mode ~= "exact" then
settings.mode = "move"
end
if settings.start ~= "teleport" and settings.start ~= "relative" then
settings.start = "teleport"
end
settings.countdown = clamp(math.floor(tonumber(settings.countdown) or 3), 0, 10)
settings.maxSec = clamp(tonumber(settings.maxSec) or 300, 10, 600)
REC.counter = math.max(0, math.floor(tonumber(data.counter) or 0))
if type(data.list) == "table" then
for _, take in ipairs(data.list) do
if type(take) == "table" and validTake(take.frames) then
take.name = type(take.name) == "string" and take.name or "Recording"
take.duration = tonumber(take.duration) or take.frames[#take.frames].t
take.fps = tonumber(take.fps) or 30
take.created = type(take.created) == "string" and take.created or ""
REC.list[#REC.list + 1] = take
end
end
end
REC.counter = math.max(REC.counter, #REC.list)
if type(data.chain) == "table" then
for _, id in ipairs(data.chain) do
for _, e in ipairs(REC.list) do
if e.id == id then
REC.chain[#REC.chain + 1] = e
break
end
end
end
end
end
local function recTick()
local take = REC.recording
if not (take and take.started) then
return
end
local now = os.clock()
if now - take.t0 >= settings.maxSec then
REC.stopRecording(T("Time limit reached, the take was saved", "Süre sınırına ulaşıldı, kayıt kaydedildi"))
return
end
local frame = sample(take, now)
if not frame then
REC.stopRecording(T("Character lost, the take was saved", "Karakter kayboldu, kayıt kaydedildi"))
return
end
take.frames[#take.frames + 1] = frame
REC.paint()
end
function REC.start()
if REC.recording then
return
end
if REC.playing then
error(T("Stop playback first", "Önce oynatmayı durdur"), 0)
end
if Core.freecam.isOn() then
error(T("Turn off freecam first", "Önce serbest kamerayı kapat"), 0)
end
if not rootNow() then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
local take = { frames = {}, fps = settings.fps, pendingJump = false, started = false, t0 = 0 }
REC.recording = take
REC.paint()
task.spawn(function()
for i = math.floor(settings.countdown), 1, -1 do
if REC.recording ~= take then
return
end
App.notify(string.format(T("Recording in %d...", "%d sn sonra kayıt..."), i), "info")
task.wait(1)
end
if REC.recording == take then
REC.beginRecording(take)
end
end)
end
function REC.beginRecording(take)
local hrp, hum = rootNow()
if not hrp then
REC.stopRecording(T("Character not found", "Karakter bulunamadı"))
return
end
take.started = true
take.t0 = os.clock()
take.bag = newBag()
take.bag.add(hum.StateChanged:Connect(function(_, new)
if new == Enum.HumanoidStateType.Jumping then
take.pendingJump = true
end
end))
recLoop.start(1 / take.fps, recTick)
App.notify(T("Recording started", "Kayıt başladı"), "ok")
REC.paint()
end
function REC.stopRecording(reason)
local take = REC.recording
if not take then
return
end
REC.recording = nil
recLoop.stop()
if take.bag then
take.bag.clear()
end
if not take.started then
REC.paint()
return
end
if #take.frames < 2 then
App.notify(T("The take was too short and was not saved", "Kayıt çok kısaydı, kaydedilmedi"), "warn")
REC.paint()
return
end
if reason then
App.notify(reason, "warn")
end
REC.counter = REC.counter + 1
local name = trim(REC.nameBox and REC.nameBox.Text or "")
if name == "" then
name = string.format(T("Recording %d", "Kayıt %d"), REC.counter)
end
local frames = take.frames
local entry = {
id = REC.counter,
name = shorten(name, 28),
duration = frames[#frames].t,
fps = take.fps,
created = os.date("%d.%m %H:%M"),
frames = frames,
}
REC.list[#REC.list + 1] = entry
if REC.nameBox then
REC.nameBox.Text = ""
end
REC.save()
REC.rebuildList()
App.notify(string.format(T("Saved \"%s\"  ·  %s", "\"%s\" kaydedildi  ·  %s"), entry.name, fmtDur(entry.duration)), "ok")
REC.paint()
end
function REC.play(entry)
if REC.recording then
error(T("Stop recording first", "Önce kaydı durdur"), 0)
end
if REC.playing then
REC.stopPlayback(nil, false, true)
end
local hrp, hum = rootNow()
if not hrp then
error(T("Character not found", "Karakter bulunamadı"), 0)
end
local pb = {
entry = entry,
frames = entry.frames,
hum = hum,
originalWS = hum.WalkSpeed,
speed = settings.speed,
mode = settings.mode,
start = settings.start,
total = tonumber(settings.loops),
passes = 0,
elapsed = 0,
index = 1,
jumpedAt = 0,
offset = Vector3.zero,
}
REC.playing = pb
REC.paint()
task.spawn(function()
for i = math.floor(settings.countdown), 1, -1 do
if REC.playing ~= pb then
return
end
App.notify(string.format(T("Playback in %d...", "%d sn sonra oynatma..."), i), "info")
task.wait(1)
end
if REC.playing == pb then
REC.beginPass(pb)
end
end)
end
function REC.beginPass(pb)
if REC.playing ~= pb then
return
end
local hrp, hum = rootNow()
if not (hrp and hum == pb.hum) then
REC.stopPlayback(T("Character lost, playback stopped", "Karakter kayboldu, oynatma durdu"))
return
end
lockControls()
if not pb.moving then
pb.moving = true
pb.root = hrp
Game.beginMove(hrp)
end
local first = pb.frames[1]
local firstPos = Vector3.new(first.x, first.y, first.z)
if pb.start == "teleport" then
hrp.CFrame = CFrame.new(firstPos) * CFrame.Angles(0, first.yaw, 0)
hrp.AssemblyLinearVelocity = Vector3.zero
pb.offset = Vector3.zero
else
pb.offset = hrp.Position - firstPos
end
pb.elapsed = 0
pb.index = 1
pb.jumpedAt = 0
pb.conn = RunService.Stepped:Connect(function(_, dt)
REC.step(pb, dt)
end)
end
function REC.step(pb, dt)
if REC.playing ~= pb then
return
end
local hrp, hum = rootNow()
if not hrp or hum ~= pb.hum then
REC.stopPlayback(T("Character lost, playback stopped", "Karakter kayboldu, oynatma durdu"))
return
end
pb.elapsed = pb.elapsed + dt * pb.speed
local frames = pb.frames
if pb.elapsed >= frames[#frames].t then
REC.endPass(pb)
return
end
local i, k = locate(frames, pb.index, pb.elapsed)
pb.index = i
local a = frames[i]
local b = frames[math.min(i + 1, #frames)]
local yaw = lerpAngle(a.yaw, b.yaw, k)
if pb.mode == "exact" then
local pos = Vector3.new(lerpNum(a.x, b.x, k), lerpNum(a.y, b.y, k), lerpNum(a.z, b.z, k)) + pb.offset
hrp.CFrame = CFrame.new(pos) * CFrame.Angles(0, yaw, 0)
hrp.AssemblyLinearVelocity = Vector3.zero
else
local dir = Vector3.new(a.mx, 0, a.mz)
hum.WalkSpeed = clamp(a.ws * pb.speed, 0, 500)
hum:Move(dir, false)
local vel = hrp.AssemblyLinearVelocity
hrp.AssemblyLinearVelocity = Vector3.new(dir.X * hum.WalkSpeed, vel.Y, dir.Z * hum.WalkSpeed)
if a.j == 1 and pb.jumpedAt ~= i then
pb.jumpedAt = i
hum:ChangeState(Enum.HumanoidStateType.Jumping)
end
end
end
function REC.endPass(pb)
if pb.conn then
pb.conn:Disconnect()
pb.conn = nil
end
local hum = pb.hum
if hum and hum.Parent then
pcall(function()
hum:Move(Vector3.zero, false)
end)
end
pb.passes = pb.passes + 1
if pb.total and pb.passes >= pb.total and pb.chain and pb.chainIdx < #pb.chain then
pb.chainIdx = pb.chainIdx + 1
pb.entry = pb.chain[pb.chainIdx]
pb.frames = pb.entry.frames
pb.passes = 0
REC.paint()
task.delay(settings.pause, function()
if REC.playing == pb then
REC.beginPass(pb)
end
end)
return
end
if pb.total and pb.passes >= pb.total then
REC.stopPlayback(nil, true)
return
end
REC.paint()
task.delay(settings.pause, function()
if REC.playing == pb then
REC.beginPass(pb)
end
end)
end
function REC.stopPlayback(reason, finished, silent)
local pb = REC.playing
if not pb then
return
end
REC.playing = nil
unlockControls()
if pb.conn then
pb.conn:Disconnect()
pb.conn = nil
end
local hum = pb.hum
if hum and hum.Parent then
pcall(function()
hum:Move(Vector3.zero, false)
end)
hum.WalkSpeed = pb.originalWS
end
if pb.moving then
pb.moving = false
Game.endMove(pb.root)
end
if not silent then
if reason then
App.notify(reason, "warn")
elseif finished then
App.notify(T("Playback finished", "Oynatma bitti"), "ok")
else
App.notify(T("Playback stopped", "Oynatma durduruldu"), "info")
end
end
REC.paint()
end
function REC.stopAll()
REC.stopRecording()
REC.stopPlayback(nil, false, true)
end
function REC.exportEntry(entry)
local text = HttpService:JSONEncode({
v = 1,
name = entry.name,
duration = entry.duration,
fps = entry.fps,
frames = entry.frames,
})
if copyText(text) then
App.notify(T("Recording code copied", "Kayıt kodu kopyalandı"), "ok")
else
App.notify(T("Clipboard is not supported here", "Bu ortamda pano desteklenmiyor"), "err")
end
end
function REC.importText(text)
local ok, data = pcall(function()
return HttpService:JSONDecode(text)
end)
if not ok or type(data) ~= "table" or not validTake(data.frames) then
error(T("That is not a recording code", "Bu bir kayıt kodu değil"), 0)
end
REC.counter = REC.counter + 1
local name = trim(tostring(data.name or ""))
local frames = data.frames
REC.list[#REC.list + 1] = {
id = REC.counter,
name = shorten(name ~= "" and name or string.format(T("Recording %d", "Kayıt %d"), REC.counter), 28),
duration = tonumber(data.duration) or frames[#frames].t,
fps = tonumber(data.fps) or 30,
created = os.date("%d.%m %H:%M"),
frames = frames,
}
REC.save()
REC.rebuildList()
App.notify(T("Recording imported", "Kayıt içe aktarıldı"), "ok")
end
function REC.trim(entry, fromSec, cutSec)
if not entry then
error(T("Pick a take first (tap its name)", "Önce bir kayıt seç (adına dokun)"), 0)
end
local frames = entry.frames
local total = frames[#frames].t
local a = clamp(tonumber(fromSec) or 0, 0, total)
local b = total - clamp(tonumber(cutSec) or 0, 0, total)
if b - a < 0.5 then
error(T("Too much cut: less than half a second left", "Çok fazla kesildi: yarım saniyeden az kaldı"), 0)
end
local out = {}
for _, f in ipairs(frames) do
if f.t >= a and f.t <= b then
local c = {}
for k, v in pairs(f) do
c[k] = v
end
c.t = round(f.t - a, 3)
out[#out + 1] = c
end
end
if #out < 2 then
error(T("Nothing left after the cut", "Kesimden sonra bir şey kalmadı"), 0)
end
entry.frames = out
entry.duration = out[#out].t
REC.save()
REC.rebuildList()
REC.rebuildChain()
REC.paint()
App.notify(string.format(T("Cut: now %s long", "Kırpıldı: şimdi %s"), fmtDur(entry.duration)), "ok")
end
function REC.select(entry)
REC.selected = entry
if REC.selLabel then
REC.selLabel.Text = string.format(T("Selected: %s", "Seçili: %s"), entry.name)
end
end
function REC.chainAdd(entry)
if not entry then
error(T("Pick a take first (tap its name)", "Önce bir kayıt seç (adına dokun)"), 0)
end
REC.chain[#REC.chain + 1] = entry
REC.save()
REC.rebuildChain()
end
function REC.chainRemove(index)
table.remove(REC.chain, index)
REC.save()
REC.rebuildChain()
end
function REC.chainClear()
table.clear(REC.chain)
REC.save()
REC.rebuildChain()
end
function REC.chainDrop(entry)
for i = #REC.chain, 1, -1 do
if REC.chain[i] == entry then
table.remove(REC.chain, i)
end
end
end
function REC.playChain()
if #REC.chain == 0 then
error(T("The chain is empty", "Zincir boş"), 0)
end
REC.play(REC.chain[1])
local pb = REC.playing
if pb then
pb.chain = {}
for i, e in ipairs(REC.chain) do
pb.chain[i] = e
end
pb.chainIdx = 1
end
end
function REC.rebuildChain()
local holder = REC.chainGroup
if not holder then
return
end
for _, child in ipairs(holder:GetChildren()) do
if child.Name == "ChainRow" then
child:Destroy()
end
end
for i, entry in ipairs(REC.chain) do
local row = New("Frame", { Name = "ChainRow", LayoutOrder = 100 + i, Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1 }, holder)
caption({
Text = string.format("%d. %s  ·  %s", i, entry.name, fmtDur(entry.duration)),
Size = UDim2.new(1, -40, 1, 0),
Position = UDim2.fromOffset(4, 0),
TextSize = 11,
}, row)
local del = Make.button({
Size = UDim2.fromOffset(30, 24),
Position = UDim2.new(1, -34, 0, 2),
Text = "{i:close}",
TextSize = 12,
ripple = false,
}, row)
Corner(del, 7)
del.MouseButton1Click:Connect(function()
REC.chainRemove(i)
end)
end
end
function REC.remove(entry)
REC.chainDrop(entry)
for i, e in ipairs(REC.list) do
if e == entry then
table.remove(REC.list, i)
break
end
end
REC.save()
REC.rebuildList()
end
function REC.paint()
if REC.statusLabel then
local rec, pb = REC.recording, REC.playing
local text
if rec and rec.started then
local last = rec.frames[#rec.frames]
text = string.format(T("Recording  ·  %s  ·  %d frames", "Kaydediliyor  ·  %s  ·  %d kare"),
fmtDur(last and last.t or 0), #rec.frames)
elseif rec then
text = T("Get ready...", "Hazırlan...")
elseif pb then
text = string.format(T("Playing  ·  pass %d", "Oynatılıyor  ·  tur %d"), pb.passes + 1)
else
text = string.format(T("Ready  ·  %d recordings", "Hazır  ·  %d kayıt"), #REC.list)
end
REC.statusLabel.Text = text
end
if REC.recordBtn then
REC.recordBtn.Text = REC.recording and T("{i:stop}Stop recording", "{i:stop}Kaydı durdur") or T("{i:rec}Start recording", "{i:rec}Kaydı başlat")
end
end
function REC.rebuildList()
local holder = REC.listGroup
if not holder then
return
end
for _, child in ipairs(holder:GetChildren()) do
if child:IsA("GuiObject") then
child:Destroy()
end
end
if #REC.list == 0 then
caption({
Text = T("No recordings yet. Start a recording, move around, then stop it.", "Henüz kayıt yok. Kaydı başlat, hareket et, sonra durdur."),
Size = UDim2.new(1, -12, 0, 34),
TextWrapped = true,
TextTruncate = Enum.TextTruncate.None,
TextYAlignment = Enum.TextYAlignment.Center,
TextSize = 10,
}, holder)
return
end
for i, entry in ipairs(REC.list) do
local row = New("Frame", { LayoutOrder = i, Size = UDim2.new(1, 0, 0, 58), BackgroundTransparency = 1 }, holder)
Make.label({
Text = entry.name,
Font = Enum.Font.GothamBold,
TextSize = 12,
Size = UDim2.new(1, -8, 0, 18),
Position = UDim2.fromOffset(4, 2),
}, row)
caption({
Text = string.format("%s  ·  %d %s  ·  %d fps", fmtDur(entry.duration), #entry.frames, T("frames", "kare"), entry.fps),
Size = UDim2.new(1, -8, 0, 14),
Position = UDim2.fromOffset(4, 20),
TextSize = 10,
}, row)
local play = Make.button({
Size = UDim2.new(0.4, -6, 0, 26),
Position = UDim2.new(0, 4, 0, 34),
Text = "{i:play}" .. T("Play", "Oynat"),
TextSize = 11,
ripple = false,
}, row)
Corner(play, 7)
local export = Make.button({
Size = UDim2.new(0.2, -4, 0, 26),
Position = UDim2.new(0.6, 2, 0, 34),
Text = T("Copy", "Kopya"),
TextSize = 11,
ripple = false,
}, row)
Corner(export, 7)
local del = Make.button({
Size = UDim2.new(0.2, -6, 0, 26),
Position = UDim2.new(0.8, 2, 0, 34),
Text = "{i:close}" .. T("Delete", "Sil"),
TextSize = 10,
ripple = false,
}, row)
Corner(del, 7)
local pick = New("TextButton", {
Size = UDim2.new(1, -8, 0, 30),
Position = UDim2.fromOffset(4, 0),
BackgroundTransparency = 1,
Text = "",
ZIndex = 5,
}, row)
pick.MouseButton1Click:Connect(function()
REC.select(entry)
end)
local addChain = Make.button({
Size = UDim2.new(0.2, -4, 0, 26),
Position = UDim2.new(0.4, 2, 0, 34),
Text = "+",
TextSize = 13,
ripple = false,
}, row)
Corner(addChain, 7)
addChain.MouseButton1Click:Connect(function()
guard(T("Chain", "Zincir"), REC.chainAdd, entry)
end)
play.MouseButton1Click:Connect(function()
guard(T("Play", "Oynat"), REC.play, entry)
end)
export.MouseButton1Click:Connect(function()
guard(T("Export", "Dışa aktar"), REC.exportEntry, entry)
end)
local armedAt = nil
del.MouseButton1Click:Connect(function()
local now = os.clock()
if armedAt and now - armedAt < 3 then
REC.remove(entry)
return
end
armedAt = now
del.Text = "{i:close}" .. T("Sure?", "Emin misin?")
task.delay(3, function()
if armedAt == now and del.Parent then
armedAt = nil
del.Text = "{i:close}" .. T("Delete", "Sil")
end
end)
end)
end
end
ICON_DEFS.rec = { badge = "REC" }
Reg.addFeature({
id = "recorder",
name = T("Recorder", "Kaydedici"),
cat = "tool",
kind = "menu",
icon = "rec",
desc = T("Record movement, replay it from the start", "Hareketi kaydet, başlangıçtan tekrar oynat"),
keywords = "kayıt kaydet record recorder oynat replay makro macro yürüme zıplama",
run = function()
Pages.open("recorder")
end,
})
local page = Pages.create("recorder", T("{i:rec}Recorder", "{i:rec}Kaydedici"))
local sc = Pages.scroll(page.body)
Pages.title(sc, T("  CONTROL", "  KONTROL"), 1)
local gCtl = Pages.group(sc, 2)
REC.statusLabel = caption({
Size = UDim2.new(1, -12, 0, 30),
Position = UDim2.fromOffset(6, 0),
TextWrapped = true,
TextTruncate = Enum.TextTruncate.None,
TextYAlignment = Enum.TextYAlignment.Center,
TextSize = 11,
}, gCtl)
local nameHolder = New("Frame", { Size = UDim2.new(1, -8, 0, 28), BorderSizePixel = 0 }, gCtl)
Theme.bind(nameHolder, "BackgroundColor3", "Field")
Corner(nameHolder, 7)
REC.nameBox = Make.input({
Size = UDim2.new(1, -14, 1, 0),
Position = UDim2.fromOffset(7, 0),
BackgroundTransparency = 1,
PlaceholderText = T("Name for the next take (optional)", "Sonraki kaydın adı (isteğe bağlı)"),
TextSize = 12,
}, nameHolder)
REC.recordBtn = Controls.buttonRow(gCtl, T("{i:rec}Start recording", "{i:rec}Kaydı başlat"), function()
guard(T("Recorder", "Kaydedici"), function()
if REC.recording then
REC.stopRecording()
else
REC.start()
end
end)
end, "accent")
Controls.buttonRow(gCtl, T("{i:stop}Stop playback", "{i:stop}Oynatmayı durdur"), function()
REC.stopPlayback(nil, false, false)
end)
REC.load()
Pages.title(sc, T("  SETTINGS", "  AYARLAR"), 3)
local gSet = Pages.group(sc, 4)
Controls.choiceRow(gSet, {
name = T("Samples per second", "Saniyedeki örnek"),
choices = {
{ "10", nil, "10" }, { "20", nil, "20" }, { "30", nil, "30" }, { "60", nil, "60" },
},
value = string.format("%d", settings.fps),
default = "30",
onChange = function(id)
settings.fps = tonumber(id) or 30
REC.save()
end,
})
Controls.numberRow(gSet, {
name = T("Playback speed", "Oynatma hızı"),
min = 0.25,
max = 3,
step = 0.25,
value = settings.speed,
default = 1,
onChange = function(v)
settings.speed = v
REC.save()
end,
})
Controls.choiceRow(gSet, {
name = T("Repeat", "Tekrar"),
choices = {
{ "1", nil, "1×" }, { "2", nil, "2×" }, { "3", nil, "3×" }, { "5", nil, "5×" },
{ "inf", nil, T("Forever", "Sonsuz") },
},
value = settings.loops,
default = "1",
onChange = function(id)
settings.loops = id
REC.save()
end,
})
Controls.numberRow(gSet, {
name = T("Pause between passes (s)", "Turlar arası bekleme (sn)"),
min = 0,
max = 10,
step = 0.5,
value = settings.pause,
default = 0.5,
onChange = function(v)
settings.pause = v
REC.save()
end,
})
Controls.choiceRow(gSet, {
name = T("Playback mode", "Oynatma modu"),
choices = {
{ "move", nil, T("Movement (animated)", "Hareket (animasyonlu)") },
{ "exact", nil, T("Exact path", "Kesin yol") },
},
value = settings.mode,
default = "move",
onChange = function(id)
settings.mode = id
REC.save()
end,
})
Controls.choiceRow(gSet, {
name = T("Start from", "Başlangıç"),
choices = {
{ "teleport", nil, T("The start point", "Kayıt başlangıcı") },
{ "relative", nil, T("Where I stand", "Bulunduğum yer") },
},
value = settings.start,
default = "teleport",
onChange = function(id)
settings.start = id
REC.save()
end,
})
Controls.numberRow(gSet, {
name = T("Countdown (s)", "Geri sayım (sn)"),
min = 0,
max = 10,
step = 1,
value = settings.countdown,
default = 3,
onChange = function(v)
settings.countdown = math.floor(v)
REC.save()
end,
})
Controls.numberRow(gSet, {
name = T("Longest take (s)", "En uzun kayıt (sn)"),
min = 10,
max = 600,
step = 10,
value = settings.maxSec,
default = 300,
onChange = function(v)
settings.maxSec = v
REC.save()
end,
})
Pages.title(sc, T("  RECORDINGS", "  KAYITLAR"), 5)
REC.listGroup = Pages.group(sc, 6)
local clearBtn = Controls.buttonRow(sc, T("{i:trash}Delete all recordings", "{i:trash}Tüm kayıtları sil"), nil)
Pages.armed(clearBtn, T("Delete all", "Hepsini sil"), function()
table.clear(REC.list)
table.clear(REC.chain)
REC.selected = nil
REC.save()
REC.rebuildList()
REC.rebuildChain()
end)
Pages.title(sc, T("  EDIT SELECTED", "  SEÇİLİYİ DÜZENLE"), 7)
local gEdit = Pages.group(sc, 8)
REC.selLabel = caption({
Text = T("No take selected: tap a take's name in the list", "Kayıt seçili değil: listedeki kayıdın adına dokun"),
Size = UDim2.new(1, -12, 0, 20),
Position = UDim2.fromOffset(6, 0),
TextSize = 11,
}, gEdit)
Controls.numberRow(gEdit, {
name = T("Cut from start (s)", "Baştan kes (sn)"),
min = 0,
max = 60,
step = 0.5,
value = 0,
default = 0,
onChange = function(v)
REC.cutStart = v
end,
})
Controls.numberRow(gEdit, {
name = T("Cut from end (s)", "Sondan kes (sn)"),
min = 0,
max = 60,
step = 0.5,
value = 0,
default = 0,
onChange = function(v)
REC.cutEnd = v
end,
})
Controls.buttonRow(gEdit, T("{i:cut}Apply cut", "{i:cut}Kırpmayı uygula"), function()
guard(T("Cut", "Kırp"), function()
REC.trim(REC.selected, REC.cutStart or 0, REC.cutEnd or 0)
end)
end, "accent")
Pages.title(sc, T("  CHAIN", "  ZİNCİR"), 9)
REC.chainGroup = Pages.group(sc, 10)
Controls.buttonRow(REC.chainGroup, T("+  Add selected take", "+  Seçili kaydı ekle"), function()
guard(T("Chain", "Zincir"), REC.chainAdd, REC.selected)
end)
Controls.buttonRow(REC.chainGroup, T("{i:play}Play chain", "{i:play}Zinciri oynat"), function()
guard(T("Play chain", "Zinciri oynat"), REC.playChain)
end, "accent")
Controls.buttonRow(REC.chainGroup, T("Clear chain", "Zinciri temizle"), function()
REC.chainClear()
end)
REC.rebuildChain()
Pages.title(sc, T("  IMPORT", "  İÇE AKTAR"), 11)
local gImp = Pages.group(sc, 12)
local importHolder = New("Frame", { Size = UDim2.new(1, -8, 0, 28), BorderSizePixel = 0 }, gImp)
Theme.bind(importHolder, "BackgroundColor3", "Field")
Corner(importHolder, 7)
local importBox = Make.input({
Size = UDim2.new(1, -14, 1, 0),
Position = UDim2.fromOffset(7, 0),
BackgroundTransparency = 1,
PlaceholderText = T("Paste a recording code", "Kayıt kodunu yapıştır"),
TextSize = 11,
}, importHolder)
Controls.buttonRow(gImp, T("Import", "İçe aktar"), function()
guard(T("Import", "İçe aktar"), function()
REC.importText(importBox.Text)
importBox.Text = ""
end)
end)
page.onShow = function()
REC.rebuildList()
REC.paint()
end
App.stopRecorder = function()
REC.stopAll()
end
onCleanup(function()
REC.stopAll()
end)
REC.rebuildList()
REC.paint()
App.onWipe("recorder", function()
REC.stopAll()
table.clear(REC.list)
table.clear(REC.chain)
REC.selected = nil
REC.counter = 0
settings.fps = 30
settings.speed = 1
settings.loops = "1"
settings.pause = 0.5
settings.mode = "move"
settings.start = "teleport"
settings.countdown = 3
settings.maxSec = 300
REC.rebuildList()
REC.rebuildChain()
REC.save()
if Caps.files then
pcall(writefile, "NovaHub_recordings.json", "{}")
end
end)
end
-- ─── HITBOX EXPANDER (Target category) ───
do
local HB = { part = "root", size = 8, alpha = 0.7, scope = "all" }
local saved = {}
local function restore(part)
local s = saved[part]
saved[part] = nil
if s and part.Parent then
pcall(function()
part.Size = s.size
part.Transparency = s.alpha
part.CanCollide = s.collide
part.Massless = s.massless
end)
end
end
local function restoreAll()
for part in pairs(saved) do
restore(part)
end
end
local PARTS = {
head = { "Head" },
torso = { "UpperTorso", "LowerTorso", "Torso" },
arms = { "LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm", "Left Arm", "Right Arm" },
legs = { "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg", "Left Leg", "Right Leg" },
}
PARTS.all = {}
for _, kind in ipairs({ "head", "torso", "arms", "legs" }) do
for _, name in ipairs(PARTS[kind]) do
PARTS.all[#PARTS.all + 1] = name
end
end
local function partsOf(char, hrp, kind)
local names = PARTS[kind]
if not names then
return { hrp }
end
local out = {}
for _, name in ipairs(names) do
local p = char and char:FindFirstChild(name)
if p and p:IsA("BasePart") then
out[#out + 1] = p
end
end
if #out == 0 then
out[1] = hrp
end
return out
end
local function step()
local want = {}
local myHrp = Game.hrp()
local list = HB.scope == "selected" and Target.resolve() or Players:GetPlayers()
local size = Vector3.new(HB.size, HB.size, HB.size)
for _, plr in ipairs(list) do
local hrp, hum = Game.alive(plr)
if hrp and hum and Target.passes(plr, hrp, myHrp) then
for _, part in ipairs(partsOf(plr.Character, hrp, HB.part)) do
want[part] = true
if not saved[part] then
saved[part] = {
size = part.Size, alpha = part.Transparency,
collide = part.CanCollide, massless = part.Massless,
}
end
if part.Size ~= size then
part.Size = size
end
part.Transparency = HB.alpha
part.CanCollide = false
part.Massless = true
end
end
end
for part in pairs(saved) do
if not want[part] then
restore(part)
end
end
end
local feature = Reg.loopFeature({
id = "hitbox",
name = T("Hitbox Expander", "Hitbox Büyütücü"),
cat = "target",
icon = "target",
desc = T("Makes other players' hitboxes bigger", "Diğer oyuncuların vuruş kutusunu büyütür"),
keywords = "hitbox büyüt vuruş kutusu expander head root hedef target",
onStop = restoreAll,
}, 0.4, step)
Reg.addOption(feature, {
id = "hb_part",
name = T("Body part", "Vücut parçası"),
kind = "choice", default = "root",
choices = {
{ "root", nil, T("Center part", "Merkez parça") },
{ "head", nil, T("Head", "Kafa") },
{ "torso", nil, T("Torso", "Gövde") },
{ "arms", nil, T("Arms", "Kollar") },
{ "legs", nil, T("Legs", "Bacaklar") },
{ "all", nil, T("All body parts", "Tüm vücut") },
},
onChange = function(v) HB.part = v end,
})
Reg.addOption(feature, {
id = "hb_size",
name = T("Size", "Boyut"),
kind = "number", min = 2, max = 40, step = 1, default = 8,
onChange = function(v) HB.size = v end,
})
Reg.addOption(feature, {
id = "hb_alpha",
name = T("Transparency (1 = invisible)", "Saydamlık (1 = görünmez)"),
kind = "number", min = 0, max = 1, step = 0.05, default = 0.7,
onChange = function(v) HB.alpha = v end,
})
Reg.addOption(feature, {
id = "hb_scope",
name = T("Applies to", "Kimlere uygulansın"),
kind = "choice", default = "all",
choices = {
{ "all", nil, T("All players", "Tüm oyuncular") },
{ "selected", nil, T("Selected target", "Seçili hedef") },
},
onChange = function(v) HB.scope = v end,
})
onCleanup(restoreAll)
end
-- ─── AIMBOT AND SILENT AIM (Target category) ───
do
local Aim = {
on = false, fov = 90, smooth = 0, hitbox = "head", targetMode = "selected", visible = true, activate = "always",
silentOn = false, silentFov = 180, silentHitbox = "head", silentTargetMode = "selected", silentVisible = true,
}
local busy = false
local hooked = false
local state = { dir = nil, part = nil }
local rings = {}
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater = true
pcall(function()
rayParams.RespectCanCollide = true
end)
local BODY = {
"Head", "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart",
"LeftUpperArm", "RightUpperArm", "LeftUpperLeg", "RightUpperLeg",
"Left Arm", "Right Arm", "Left Leg", "Right Leg",
}
local function partsFor(char, kind)
local out = {}
if kind == "torso" then
out[1] = char:FindFirstChild("UpperTorso")
or char:FindFirstChild("Torso")
or char:FindFirstChild("LowerTorso")
or char:FindFirstChild("HumanoidRootPart")
elseif kind == "closest" then
for _, name in ipairs(BODY) do
local part = char:FindFirstChild(name)
if part and part:IsA("BasePart") then
out[#out + 1] = part
end
end
else
out[1] = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end
return out
end
local function radiusOf(vp, fovDeg)
if fovDeg >= 175 then
return math.huge
end
return math.min(vp.X, vp.Y) / 2 * math.tan(math.rad(fovDeg / 2))
end
local function isVisible(cam, part, char)
local origin = cam.CFrame.Position
rayParams.FilterDescendantsInstances = { lp.Character }
busy = true
local ok, hit = pcall(workspace.Raycast, workspace, origin, part.Position - origin, rayParams)
busy = false
if not ok then
return true
end
return hit == nil or hit.Instance:IsDescendantOf(char)
end
local function pickTarget(fovDeg, hitboxKind, mode, needVisible)
local cam = workspace.CurrentCamera
local myHrp = Game.hrp()
if not cam or not myHrp then
return nil
end
local vp = cam.ViewportSize
if vp.X <= 0 or vp.Y <= 0 then
return nil
end
local center = vp / 2
local radius = radiusOf(vp, fovDeg)
local pool = mode == "nearest" and Players:GetPlayers() or Target.resolve()
local found = {}
for _, plr in ipairs(pool) do
local hrp = Game.alive(plr)
if hrp and Target.passes(plr, hrp, myHrp) then
local char = plr.Character
local bestPart, bestDist
for _, part in ipairs(partsFor(char, hitboxKind)) do
local sp, onScreen = cam:WorldToViewportPoint(part.Position)
if onScreen then
local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
if d <= radius and (not bestDist or d < bestDist) then
bestPart, bestDist = part, d
end
end
end
if bestPart then
found[#found + 1] = {
plr = plr,
char = char,
part = bestPart,
score = mode == "nearest" and (bestPart.Position - myHrp.Position).Magnitude or bestDist,
}
end
end
end
table.sort(found, function(a, b)
return a.score < b.score
end)
for _, candidate in ipairs(found) do
if not needVisible or isVisible(cam, candidate.part, candidate.char) then
return candidate
end
end
return nil
end
local function makeRing(name, color)
local gui = New("ScreenGui", { Name = name, ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 850 }, pGui)
local frame = New("Frame", {
Name = "Ring",
AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromScale(0.5, 0.5),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Visible = false,
}, gui)
local round = Instance.new("UICorner")
round.CornerRadius = UDim.new(1, 0)
round.Parent = frame
local stroke = New("UIStroke", {
Color = color,
Thickness = 2,
Transparency = 0.5,
ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, frame)
return { gui = gui, frame = frame, stroke = stroke, color = color, size = -1 }
end
local function paintRing(ring, fovDeg, show, locked)
if not ring or not ring.gui.Parent then
return
end
if ring.shown ~= show then
ring.shown = show
ring.frame.Visible = show
end
if not show then
return
end
local cam = workspace.CurrentCamera
if not cam then
return
end
local vp = cam.ViewportSize
local px = math.floor(math.clamp(radiusOf(vp, fovDeg), 8, math.max(vp.X, vp.Y)) * 2 + 0.5)
if px ~= ring.size then
ring.size = px
ring.frame.Size = UDim2.fromOffset(px, px)
end
if locked ~= ring.locked then
ring.locked = locked
ring.stroke.Color = locked and Color3.fromRGB(80, 255, 150) or ring.color
ring.stroke.Transparency = locked and 0.15 or 0.5
end
end
local function bindStep(name, offset, fn, label)
pcall(RunService.UnbindFromRenderStep, RunService, name)
local fails = 0
RunService:BindToRenderStep(name, Enum.RenderPriority.Camera.Value + offset, function(dt)
local ok, err = pcall(fn, dt)
if ok then
fails = 0
return
end
fails = fails + 1
if fails >= 5 then
pcall(RunService.UnbindFromRenderStep, RunService, name)
logWarn(label .. " stopped: " .. tostring(err))
App.notify(label .. " " .. T("failed repeatedly, stopped", "tekrar tekrar hata verdi, durduruldu"), "err")
end
end)
end
local function unbindStep(name)
pcall(RunService.UnbindFromRenderStep, RunService, name)
end
local function aimStep(dt)
local cam = workspace.CurrentCamera
if not cam then
return
end
local held = Aim.activate ~= "hold" or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
local target = held and pickTarget(Aim.fov, Aim.hitbox, Aim.targetMode, Aim.visible) or nil
paintRing(rings.aim, Aim.fov, true, target ~= nil)
if not target then
state.dir = nil
return
end
local pos = cam.CFrame.Position
local want = target.part.Position - pos
if want.Magnitude < 0.01 then
return
end
want = want.Unit
if Aim.smooth <= 0 then
state.dir = want
else
state.dir = state.dir or cam.CFrame.LookVector
local rate = 40 - 38.5 * (Aim.smooth / 100)
local mix = state.dir:Lerp(want, 1 - math.exp(-rate * dt))
state.dir = mix.Magnitude > 1e-4 and mix.Unit or want
end
cam.CFrame = CFrame.lookAt(pos, pos + state.dir)
end
local function silentStep()
local target = pickTarget(Aim.silentFov, Aim.silentHitbox, Aim.silentTargetMode, Aim.silentVisible)
state.part = target and target.part or nil
paintRing(rings.silent, Aim.silentFov, true, target ~= nil)
end
local function aimedPart()
if busy or not Aim.silentOn then
return nil
end
local part = state.part
if part and part.Parent then
return part
end
return nil
end
local function looksLikeShot(cam, direction)
return direction.Magnitude >= 40 and direction.Unit:Dot(cam.CFrame.LookVector) > 0.9
end
local function installHooks()
if hooked then
return
end
if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
error(T(
"Silent aim needs hookmetamethod, which this executor does not have. Use Aimbot instead",
"Sessiz nişan hookmetamethod ister, bu çalıştırıcıda yok. Aimbot kullan"
), 0)
end
local mouse = lp:GetMouse()
local fromScript = type(checkcaller) == "function" and checkcaller or function()
return false
end
local wrap = type(newcclosure) == "function" and newcclosure or function(fn)
return fn
end
local oldNamecall
local okName = pcall(function()
oldNamecall = hookmetamethod(game, "__namecall", wrap(function(self, ...)
local method = getnamecallmethod()
if
method == "Raycast"
or method == "ViewportPointToRay"
or method == "ScreenPointToRay"
or method == "FindPartOnRay"
or method == "FindPartOnRayWithIgnoreList"
or method == "FindPartOnRayWithWhitelist"
then
local part = aimedPart()
if part and not fromScript() then
local cam = workspace.CurrentCamera
if method == "ViewportPointToRay" or method == "ScreenPointToRay" then
if self == cam then
local from = cam.CFrame.Position
return Ray.new(from, (part.Position - from).Unit)
end
elseif self == workspace then
local args = table.pack(...)
if method == "Raycast" then
local origin, direction = args[1], args[2]
if typeof(origin) == "Vector3" and typeof(direction) == "Vector3" and looksLikeShot(cam, direction) then
args[2] = (part.Position - origin).Unit * direction.Magnitude
return oldNamecall(self, table.unpack(args, 1, args.n))
end
else
local ray = args[1]
if typeof(ray) == "Ray" and looksLikeShot(cam, ray.Direction) then
args[1] = Ray.new(ray.Origin, (part.Position - ray.Origin).Unit * ray.Direction.Magnitude)
return oldNamecall(self, table.unpack(args, 1, args.n))
end
end
end
end
end
return oldNamecall(self, ...)
end))
end)
local oldIndex
local okIndex = pcall(function()
oldIndex = hookmetamethod(game, "__index", wrap(function(self, key)
if Aim.silentOn and (key == "Hit" or key == "Target" or key == "UnitRay") and self == mouse and not fromScript() then
local part = aimedPart()
if part then
if key == "Hit" then
return CFrame.new(part.Position)
elseif key == "Target" then
return part
end
local from = workspace.CurrentCamera.CFrame.Position
return Ray.new(from, (part.Position - from).Unit)
end
end
return oldIndex(self, key)
end))
end)
if not okName and not okIndex then
error(T("Silent aim hook failed in this executor", "Sessiz nişan kancası bu çalıştırıcıda kurulamadı"), 0)
end
hooked = true
end
rings.aim = makeRing("NovaAimbotFov", Color3.fromRGB(170, 122, 255))
rings.silent = makeRing("NovaSilentFov", Color3.fromRGB(255, 170, 90))
local targetChoices = {
{ "selected", nil, T("Selected target", "Seçili hedef") },
{ "nearest", nil, T("Nearest player", "En yakın oyuncu") },
}
local hitboxChoices = {
{ "head", nil, T("Head", "Kafa") },
{ "torso", nil, T("Torso", "Gövde") },
{ "closest", nil, T("Closest to crosshair", "Nişangaha en yakın") },
}
local aimFeature = Reg.addFeature({
id = "aimbot",
name = T("Aimbot", "Aimbot"),
cat = "target",
kind = "toggle",
icon = "target",
desc = T("Turns the camera toward the target", "Kamerayı hedefe çevirir"),
keywords = "aimbot aim nişan otomatik hedef target",
key = "E",
run = function(on)
Aim.on = on
if on then
state.dir = nil
bindStep("NovaAimbot", 1, aimStep, "Aimbot")
else
unbindStep("NovaAimbot")
state.dir = nil
paintRing(rings.aim, Aim.fov, false, false)
end
end,
})
Reg.addOption(aimFeature, {
id = "aim_target",
name = T("Aim at", "Nişan hedefi"),
kind = "choice",
default = "selected",
choices = targetChoices,
onChange = function(v)
Aim.targetMode = v
end,
})
Reg.addOption(aimFeature, {
id = "aim_activate",
name = T("Aim when", "Ne zaman nişan alsın"),
kind = "choice",
default = App.isMobile and "always" or "hold",
choices = App.isMobile and {
{ "always", nil, T("Always on", "Hep açık") },
} or {
{ "hold", nil, T("Holding right mouse button", "Sağ tık basılıyken") },
{ "always", nil, T("Always on", "Hep açık") },
},
onChange = function(v)
Aim.activate = v
end,
})
Reg.addOption(aimFeature, {
id = "aim_fov",
name = T("FOV (degrees)", "FOV (derece)"),
kind = "number", min = 1, max = 180, step = 1, default = 90,
onChange = function(v)
Aim.fov = v
paintRing(rings.aim, Aim.fov, Aim.on, false)
end,
})
Reg.addOption(aimFeature, {
id = "aim_smooth",
name = T("Smoothness (0 = instant)", "Yumuşaklık (0 = anında)"),
kind = "number", min = 0, max = 100, step = 1, default = 0,
onChange = function(v)
Aim.smooth = v
end,
})
Reg.addOption(aimFeature, {
id = "aim_hitbox",
adv = true,
name = T("Hitbox", "Vuruş bölgesi"),
kind = "choice",
default = "head",
choices = hitboxChoices,
onChange = function(v)
Aim.hitbox = v
end,
})
Reg.addOption(aimFeature, {
id = "aim_visible",
name = T("Only visible targets (wall check)", "Sadece görünen hedefler (duvar kontrolü)"),
kind = "bool",
default = true,
onChange = function(v)
Aim.visible = v
end,
})
local silentFeature = Reg.addFeature({
id = "silent_aim",
name = T("Silent Aim", "Sessiz Nişan"),
cat = "target",
kind = "toggle",
icon = "target",
desc = T("Shots go to the target without moving the camera", "Kamera dönmeden mermi hedefe gider"),
keywords = "silent aim sessiz nişan gizli hedef target",
key = "R",
run = function(on)
if on then
installHooks()
Aim.silentOn = true
bindStep("NovaSilentAim", 2, silentStep, "Silent Aim")
else
Aim.silentOn = false
unbindStep("NovaSilentAim")
state.part = nil
paintRing(rings.silent, Aim.silentFov, false, false)
end
end,
})
Reg.addOption(silentFeature, {
id = "silent_target",
name = T("Aim at", "Nişan hedefi"),
kind = "choice",
default = "selected",
choices = targetChoices,
onChange = function(v)
Aim.silentTargetMode = v
end,
})
Reg.addOption(silentFeature, {
id = "silent_fov",
name = T("FOV (degrees)", "FOV (derece)"),
kind = "number", min = 1, max = 180, step = 1, default = 180,
onChange = function(v)
Aim.silentFov = v
paintRing(rings.silent, Aim.silentFov, Aim.silentOn, false)
end,
})
Reg.addOption(silentFeature, {
id = "silent_hitbox",
adv = true,
name = T("Hitbox", "Vuruş bölgesi"),
kind = "choice",
default = "head",
choices = hitboxChoices,
onChange = function(v)
Aim.silentHitbox = v
end,
})
Reg.addOption(silentFeature, {
id = "silent_visible",
name = T("Only visible targets (wall check)", "Sadece görünen hedefler (duvar kontrolü)"),
kind = "bool",
default = true,
onChange = function(v)
Aim.silentVisible = v
end,
})
onCleanup(function()
Aim.on = false
Aim.silentOn = false
unbindStep("NovaAimbot")
unbindStep("NovaSilentAim")
for _, ring in pairs(rings) do
pcall(function()
ring.gui:Destroy()
end)
end
end)
App.aimbot = Aim
end
-- ─── STARTUP ───
do
local missing = {}
for _, key in ipairs({ "files", "request", "clipboard", "virtualInput", "clickDetector", "prompt", "fpsCap" }) do
if not Caps[key] then
missing[#missing + 1] = key
end
end
print("[NovaHub] açılış 2/3: özellikler yüklendi · çalıştırıcı: " .. tostring(Caps.executor) .. " · platform: " .. Caps.platform .. (#missing > 0 and " · eksik: " .. table.concat(missing, ", ") or " · tüm temel yetenekler var"))
end
do
local okLayout, layoutErr = pcall(Reg.relayout, false)
if not okLayout then
warn("[NovaHub] liste düzenlenemedi: " .. tostring(layoutErr))
end
end
-- ─── Phones: pinned features sit on the screen, can be dragged, and switch on and off without the menu ───
do
if type(Store.data.pins) ~= "table" then
Store.data.pins = {}
end
if type(Store.data.pinPos) ~= "table" then
Store.data.pinPos = {}
end
local pinGui = New("ScreenGui", {
Name = "NovaPins",
ResetOnSpawn = false,
IgnoreGuiInset = true,
DisplayOrder = 940,
}, pGui)
local holder = New("Frame", {
Name = "Holder",
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
}, pinGui)
local buttons, strokes, labels = {}, {}, {}
local mini = { id = nil, owner = nil }
local function isPinned(id)
for _, pid in ipairs(Store.data.pins) do
if pid == id then
return true
end
end
return false
end
local function setPinned(id, on)
local list = Store.data.pins
if on then
if not isPinned(id) then
list[#list + 1] = id
end
else
for i = #list, 1, -1 do
if list[i] == id then
table.remove(list, i)
end
end
end
Store.queue()
end
local function paintButton(id)
local b, st = buttons[id], strokes[id]
local f = Reg.byId[id]
if not b or not f then
return
end
local on = (f.kind == "toggle" and f.state == true) or (mini.owner == id and mini.id ~= nil)
-- Active = a soft accent tint behind the emoji and name (a solid accent fill hid both)
tween(b, 0.2, { BackgroundColor3 = on and Theme.Card:Lerp(Theme.Accent, 0.3) or Theme.Card })
tween(st, 0.2, { Color = on and Theme.Accent or Theme.Stroke, Transparency = on and 0.05 or 0.5 })
if labels[id] then
labels[id].TextColor3 = Theme.Text
end
end

-- Small copy of a side menu: the page itself is moved into a floating panel next to the pinned button
-- and moved back when the main window opens that page (or the panel is closed).
local miniGui = New("ScreenGui", { Name = "NovaMini", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 945 }, pGui)
local miniPanel = New("Frame", {
Name = "Panel", Size = UDim2.fromOffset(260, 340), BorderSizePixel = 0, Visible = false, Active = true,
ClipsDescendants = true, ZIndex = 60,
}, miniGui)
Corner(miniPanel, 12)
Theme.bind(miniPanel, "BackgroundColor3", "Header")
Neon.add(Stroke(miniPanel, Theme.Accent, 2, 0.4))
local miniTitle = Make.label({
Size = UDim2.new(1, -48, 0, 28), Position = UDim2.fromOffset(10, 0),
Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Theme.Accent, ZIndex = 61,
}, miniPanel)
Theme.bind(miniTitle, "TextColor3", "Accent")
local miniClose = Make.button({
Text = "{i:close}", TextSize = 12, Size = UDim2.fromOffset(28, 22), Position = UDim2.new(1, -34, 0, 3), ZIndex = 62,
}, miniPanel)
Corner(miniClose, 6)
local miniHost = Make.frame({
Position = UDim2.fromOffset(0, 28), Size = UDim2.new(1, 0, 1, -28), ClipsDescendants = true, ZIndex = 61,
}, miniPanel)

local function setBack(p, visible)
local bar = p.frame:FindFirstChild("Bar")
local back = bar and bar:FindFirstChild("Back")
if back then
back.Visible = visible
end
end

-- Moves the page back into the main window and closes the panel
App.docMini = function()
local id = mini.id
if not id then
return
end
mini.id = nil
local p = Pages.map[id]
if p then
p.floating = nil
p.frame.Parent = PageHost
p.frame.Position = UDim2.fromOffset(0, 0)
p.frame.Size = UDim2.new(1, 0, 1, 0)
if Pages.current ~= id then
p.frame.Visible = false
end
setBack(p, true)
end
miniPanel.Visible = false
if App.refreshPins then
App.refreshPins()
end
end
track(miniClose.MouseButton1Click:Connect(function()
App.docMini()
end))

local function openMini(id, anchor, owner, title)
local p = Pages.map[id]
if not p then
return
end
if mini.id == id then
App.docMini()
return
end
App.docMini()
if Pages.current == id then
Pages.show("home", true)
end
mini.id, mini.owner = id, owner
p.floating = true
Pages.cancelTween(p)
p.frame.Parent = miniHost
p.frame.Position = UDim2.fromOffset(0, 0)
p.frame.Size = UDim2.new(1, 0, 1, 0)
p.frame.GroupTransparency = 0
p.frame.Visible = true
setBack(p, false)
miniTitle.Text = title or p.title or ""
local v = viewport()
local w, h = math.min(260, v.X - 16), math.min(340, v.Y - 16)
miniPanel.Size = UDim2.fromOffset(w, h)
local ap, asz = anchor.AbsolutePosition, anchor.AbsoluteSize
local x = ap.X + asz.X + 8
if x + w > v.X - 4 then
x = ap.X - w - 8
end
miniPanel.Position = UDim2.fromOffset(clamp(x, 4, math.max(4, v.X - w - 4)), clamp(ap.Y, 4, math.max(4, v.Y - h - 4)))
miniPanel.Visible = true
if p.onShow then
guard("page " .. id, p.onShow, p)
end
if App.refreshPins then
App.refreshPins()
end
end

local rebuild
rebuild = function()
if mini.owner and not isPinned(mini.owner) then
App.docMini()
end
for _, b in pairs(buttons) do
b:Destroy()
end
buttons, strokes, labels = {}, {}, {}
local vp = viewport()
local any = false
local slot = 0
for _, id in ipairs(Store.data.pins) do
local f = Reg.byId[id]
if f then
any = true
slot = slot + 1
local b = New("TextButton", {
Name = id,
Size = UDim2.fromOffset(58, 58),
BackgroundColor3 = Theme.Card,
AutoButtonColor = false,
Text = "",
ZIndex = 50,
}, holder)
Corner(b, 14)
local st = Neon.add(Stroke(b, Theme.Accent, 2, 0.5))
local ic = Make.badge(b, f.icon, 26)
ic.AnchorPoint = Vector2.new(0.5, 0.5)
ic.Position = UDim2.new(0.5, 0, 0.5, -8)
ic.ZIndex = 52
labels[id] = Make.label({
Size = UDim2.new(1, -4, 0, 14),
Position = UDim2.new(0, 2, 1, -17),
Font = Enum.Font.GothamBold,
TextSize = 9,
TextColor3 = Theme.Text,
TextXAlignment = Enum.TextXAlignment.Center,
TextTruncate = Enum.TextTruncate.AtEnd,
Text = f.name,
ZIndex = 52,
}, b)
local saved = Store.data.pinPos[id]
local x, y
if type(saved) == "table" and type(saved.fx) == "number" and type(saved.fy) == "number" then
x, y = saved.fx * vp.X, saved.fy * vp.Y
else
x, y = vp.X - 68, 90 + (slot - 1) * 66
end
b.Position = UDim2.fromOffset(clamp(x, 4, math.max(4, vp.X - 62)), clamp(y, 4, math.max(4, vp.Y - 62)))
buttons[id] = b
strokes[id] = st
makeDraggable(b, b, {
margin = 4,
onTap = function()
if f.kind == "menu" then
-- A side menu opens as a small panel by the button, not inside the main window: its run is called
-- with page opening redirected, and the page it asked for is shown in the panel instead.
local asked
local realOpen = Pages.open
Pages.open = function(pageId)
asked = pageId
return true
end
guard(f.name, function()
if f.run then
f.run(nil, f)
end
end)
Pages.open = realOpen
if asked then
openMini(asked, b, id, f.name)
end
else
guard(f.name, function()
if f.kind == "toggle" then
f.set(not f.state)
elseif f.run then
f.run(nil, f)
end
end)
end
Fx.pulse(b)
paintButton(id)
end,
onDrop = function()
local v = viewport()
Store.data.pinPos[id] = { fx = b.AbsolutePosition.X / v.X, fy = b.AbsolutePosition.Y / v.Y }
Store.queue()
end,
})
paintButton(id)
end
end
pinGui.Enabled = App.isMobile and any
end
App.refreshPins = function()
for id in pairs(buttons) do
paintButton(id)
end
end
if App.isMobile then
for _, f in ipairs(Reg.list) do
local id = f.id
local ready = false
local o = Reg.addOption(f, {
id = "pin_" .. id,
name = T("Pin to screen", "Ekrana sabitle"),
kind = "bool",
default = false,
onChange = function(v)
if ready then
setPinned(id, v == true)
rebuild()
end
end,
})
o.set(isPinned(id), true)
ready = true
end
end
rebuild()
onCleanup(function()
App.docMini()
App.docMini = nil
App.refreshPins = nil
miniGui:Destroy()
pinGui:Destroy()
end)
end
if not Store.data.guideSeen then
task.delay(0.9, App.openGuide)
end
task.defer(function()
App.notify(
string.format(T("%s %s ready  ·  %d features", "%s %s hazır  ·  %d özellik"), APP_NAME, VERSION, #Reg.list),
"ok"
)
end)
print("[NovaHub] açılış 3/3: hazır")
Loader.step(6, Loader.text("Final checks...", "Son kontroller..."))
Loader.done()
end
novaPart2()
end, function(e)
return tostring(e)
end)
if not novaOk then
Loader.fail(novaErr)
warn("[NovaHub] " .. tostring(novaErr))
end
