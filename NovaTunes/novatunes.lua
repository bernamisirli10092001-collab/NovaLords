--[[
	╔════════════════════════════════════════════════════════════════╗
	║  NovaTunes v0.12.1                                              ║
	║  Search · Player · Downloads · Global Chat · GIFs              ║
	╠════════════════════════════════════════════════════════════════╣
	║  New in v0.12.1  (favorites + playlists)                        ║
	║  • Heart on every song, own playlists, play all, save queue    ║
	╠════════════════════════════════════════════════════════════════╣
	║  v0.4.0  (playback + downloads)                         ║
	║  • MP3 is fetched once, then played from the NovaTunes folder  ║
	║  • Offline library, progress, delete                           ║
	╠════════════════════════════════════════════════════════════════╣
	║  v0.3.0  (music search)                                        ║
	║  • Search: results, titles, artists, lengths and covers from   ║
	║    the YMP API; pasted YouTube links are looked up             ║
	║  • Order and length chips work on the results; recent searches ║
	║    are saved and shown as quick chips                          ║
	║  • Clear messages: rate limit, no answer, refused request      ║
	╠════════════════════════════════════════════════════════════════╣
	║  v0.2.0  (global chat + GIFs)                                  ║
	║  • Chat with WebSocket and failover, GIF search and cache      ║
	╠════════════════════════════════════════════════════════════════╣
	║  v0.1.0  (foundation)                                          ║
	║  • Window, pages, settings, services with provider slots       ║
	╚════════════════════════════════════════════════════════════════╝
]]

local NT_VERSION = "v0.12.1"

local genv = (type(getgenv) == "function" and getgenv()) or _G
-- Running it twice replaces the old copy instead of stacking two windows
if type(genv.NovaTunes) == "table" and type(genv.NovaTunes.unload) == "function" then
	pcall(genv.NovaTunes.unload)
end

local function svc(name)
	local ok, s = pcall(game.GetService, game, name)
	if not ok then
		return nil
	end
	if type(cloneref) == "function" then
		local ok2, c = pcall(cloneref, s)
		if ok2 and c then
			return c
		end
	end
	return s
end

local Players = svc("Players")
local RunService = svc("RunService")
local TweenService = svc("TweenService")
local UserInputService = svc("UserInputService")
local HttpService = svc("HttpService")
local SoundService = svc("SoundService")
local LocalizationService = svc("LocalizationService")
local CoreGui = svc("CoreGui")

local lp = Players.LocalPlayer
local IS_MOBILE = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

-- ─── ENVIRONMENT (executor functions, each one optional) ───
local Env = {}
Env.requestFn = (syn and syn.request) or (http and http.request) or http_request or request
Env.hasFs = type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
Env.hasFolders = type(makefolder) == "function" and type(isfolder) == "function"
Env.customAsset = getcustomasset or getsynasset
Env.ws = WebSocket or websocket or Websocket or (syn and syn.websocket)

function Env.http(opts)
	if not Env.requestFn then
		return nil
	end
	local ok, res = pcall(Env.requestFn, opts)
	if not ok or type(res) ~= "table" then
		return nil
	end
	local status = tonumber(res.StatusCode or res.Status or res.status_code) or 200
	return { ok = status >= 200 and status < 300, status = status, body = res.Body or res.body or "" }
end

function Env.get(url)
	local ok, body = pcall(game.HttpGet, game, url)
	if ok and type(body) == "string" then
		return body
	end
	local res = Env.http({ Url = url, Method = "GET" })
	if res and res.ok then
		return res.body
	end
	return nil
end

-- ─── CONFIG (everything the next parts need to reach the servers) ───
-- These are the servers of the YMP loader. Each one can be replaced before running the script:
-- getgenv().NT_API, NT_API_FALLBACK, NT_CHAT, NT_DL_KEY (or YMP_DL_KEY)
local function trimSlash(s)
	return (tostring(s or ""):gsub("/+$", ""))
end

local Config = {
	folder = "NovaTunes",
	api = {
		base = trimSlash(genv.NT_API or "https://ymp-api.ymp-api.workers.dev"),
		fallback = trimSlash(genv.NT_API_FALLBACK or ""),
		searchFree = "/search/youtube/free/",
		info = "/info?url=",
		infos = "/infos?ids=",
	},
	chat = {
		servers = {
			trimSlash(genv.NT_CHAT or "https://ymp-global-chat.testreal.workers.dev"),
			"https://ymp-global-chat.test1237423234.workers.dev",
			"https://autumn-heart-0b68.gooner552.workers.dev",
		},
		send = "/sendgc",
		gifSearch = "/gifsearch?q=",
		imgProxy = "/imgproxy?u=",
		imgB64 = "/imgb64?u=",
	},
	download = {
		converter = "https://p.savenow.to",
		referer = "https://en.loader.to/",
		key = genv.NT_DL_KEY or genv.YMP_DL_KEY or genv.YMP_SAVENOW_KEY or "dfcb6d76f2f6a9894gjkege8a4ab232222",
	},
	gif = { tenorSearch = "https://tenor.com/search/" },
	thumbUrl = "https://i.ytimg.com/vi/%s/mqdefault.jpg",
}

-- ─── STORE (saved settings) ───
local DEFAULTS = {
	lang = "en",
	fx = "off",
	chatBell = true,
	recent = {},
	accent = "red",
	rainbow = true,
	ui = 0,
	blocked = {},
	autoTranslate = false,
	eqLow = 0,
	eqMid = 0,
	eqHigh = 0,
	speed = 1,
	muteGame = false,
	scale = 100,
	animations = true,
	volume = 0.7,
	autoNext = true,
	shuffle = false,
	repeatMode = "off",
chatTimestamps = true,
searchHistory = {},
	chatGifs = true,
	toggleKey = "RightShift",
	page = "search",
	winW = 0,
	winH = 0,
	winX = -1,
	winY = -1,
	fabX = -1,
	fabY = -1,
}

local Store = { data = {}, dirty = false }
Store.file = Config.folder .. "/settings.json"

local KEEP = { fx = true, recent = true, volume = true, shuffle = true, repeatMode = true, searchHistory = true, page = true, blocked = true, chatBell = true, speed = true, eqLow = true, eqMid = true, eqHigh = true, winW = true, winH = true, winX = true, winY = true, fabX = true, fabY = true }

function Store.load()
	for k, v in pairs(DEFAULTS) do
		Store.data[k] = v
	end
	if Env.hasFs then
		local ok, raw = pcall(function()
			if isfile(Store.file) then
				return readfile(Store.file)
			end
			return nil
		end)
		if ok and type(raw) == "string" then
			local ok2, saved = pcall(HttpService.JSONDecode, HttpService, raw)
			if ok2 and type(saved) == "table" then
				for k, v in pairs(saved) do
					if KEEP[k] and type(v) == type(DEFAULTS[k]) then
						Store.data[k] = v
					end
				end
			end
		end
	end
end

function Store.flush()
	Store.dirty = false
	if not Env.hasFs then
		return
	end
	pcall(function()
		if Env.hasFolders and not isfolder(Config.folder) then
			makefolder(Config.folder)
		end
		writefile(Store.file, HttpService:JSONEncode(Store.data))
	end)
end

function Store.set(key, value)
	Store.data[key] = value
	if not Store.dirty then
		Store.dirty = true
		task.delay(1, function()
			if Store.dirty then
				Store.flush()
			end
		end)
	end
end

Store.load()

-- ─── SMALL UTILITIES ───
local function T(en, tr)
	if Store.data.lang == "tr" and tr then
		return tr
	end
	return en
end

local function clamp(v, lo, hi)
	return math.max(lo, math.min(hi, v))
end

local function fmtTime(sec)
	sec = math.max(0, math.floor(tonumber(sec) or 0))
	return string.format("%d:%02d", math.floor(sec / 60), sec % 60)
end

local function lighten(c, a)
	return c:Lerp(Color3.new(1, 1, 1), a)
end

local function isPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local Signal = {}
Signal.__index = Signal
function Signal.new()
	return setmetatable({ fns = {} }, Signal)
end
function Signal:Connect(fn)
	local h = { fn = fn }
	table.insert(self.fns, h)
	return {
		Disconnect = function()
			local i = table.find(self.fns, h)
			if i then
				table.remove(self.fns, i)
			end
		end,
	}
end
function Signal:Fire(...)
	for _, h in ipairs(table.clone(self.fns)) do
		task.spawn(h.fn, ...)
	end
end

-- A bag of connections that can be cleaned in one call
local Jan = {}
Jan.__index = Jan
function Jan.new()
	return setmetatable({ items = {} }, Jan)
end
function Jan:add(item)
	table.insert(self.items, item)
	return item
end
function Jan:clean()
	for _, it in ipairs(self.items) do
		pcall(function()
			if typeof(it) == "RBXScriptConnection" then
				it:Disconnect()
			elseif type(it) == "table" and it.Disconnect then
				it.Disconnect()
			elseif typeof(it) == "Instance" then
				it:Destroy()
			elseif type(it) == "function" then
				it()
			end
		end)
	end
	self.items = {}
end

local AppJan = Jan.new() -- lives until unload
local UIJ = Jan.new() -- cleaned every time the window is rebuilt

-- ─── THEME ───
local ACCENTS = {
	red = { Color3.fromRGB(185, 34, 34), Color3.fromRGB(250, 92, 92) },
	violet = { Color3.fromRGB(150, 112, 255), Color3.fromRGB(206, 184, 255) },
	pink = { Color3.fromRGB(255, 94, 168), Color3.fromRGB(255, 190, 220) },
	cyan = { Color3.fromRGB(56, 200, 235), Color3.fromRGB(170, 236, 255) },
	green = { Color3.fromRGB(70, 214, 130), Color3.fromRGB(180, 245, 205) },
	orange = { Color3.fromRGB(255, 150, 64), Color3.fromRGB(255, 212, 170) },
}
local ACCENT_ORDER = { "red", "violet", "pink", "cyan", "green", "orange" }

local Theme = {
	Bg = Color3.fromRGB(20, 20, 20),
	Panel = Color3.fromRGB(30, 30, 32),
	Card = Color3.fromRGB(44, 44, 48),
	Field = Color3.fromRGB(20, 20, 20),
	Stroke = Color3.fromRGB(50, 50, 50),
	Text = Color3.fromRGB(238, 242, 255),
	Sub = Color3.fromRGB(150, 158, 190),
	Dim = Color3.fromRGB(100, 108, 142),
	Danger = Color3.fromRGB(235, 87, 105),
	Ok = Color3.fromRGB(74, 222, 128),
	Warn = Color3.fromRGB(250, 190, 70),
	Accent = ACCENTS.violet[1],
	Accent2 = ACCENTS.violet[2],
	White = Color3.new(1, 1, 1),
}
local themeBinds = {}

function Theme.bind(obj, prop, key)
	themeBinds[#themeBinds + 1] = { obj = obj, prop = prop, key = key }
	obj[prop] = Theme[key]
	return obj
end

local function bindDead(b)
	return b.obj.Parent == nil or (Theme.root ~= nil and not b.obj:IsDescendantOf(Theme.root))
end

function Theme.prune()
	for i = #themeBinds, 1, -1 do
		if bindDead(themeBinds[i]) then
			table.remove(themeBinds, i)
		end
	end
end

-- recolors everything bound to the accent (rainbow mode)
function Theme.cycle(color)
	Theme.Accent, Theme.Accent2 = color, color:Lerp(Color3.new(1, 1, 1), 0.35)
	for i = #themeBinds, 1, -1 do
		local b = themeBinds[i]
		if bindDead(b) then
			table.remove(themeBinds, i)
		elseif b.key == "Accent" or b.key == "Accent2" then
			b.obj[b.prop] = Theme[b.key]
		end
	end
end

function Theme.setAccent(id)
	local pair = ACCENTS[id] or ACCENTS.violet
	Theme.Accent, Theme.Accent2 = pair[1], pair[2]
	for i = #themeBinds, 1, -1 do
		local b = themeBinds[i]
		if bindDead(b) then
			table.remove(themeBinds, i)
		elseif b.key == "Accent" or b.key == "Accent2" then
			b.obj[b.prop] = Theme[b.key]
		end
	end
end
Theme.setAccent(Store.data.accent)

-- ─── UI TOOLBOX ───
local function New(class, props, parent)
	local inst = Instance.new(class)
	if props then
		for k, v in pairs(props) do
			inst[k] = v
		end
	end
	if parent then
		inst.Parent = parent
	end
	return inst
end

local function tween(obj, time, props, style, dir)
	if Store.data.animations == false then
		for k, v in pairs(props) do
			obj[k] = v
		end
		return nil
	end
	local t = TweenService:Create(obj, TweenInfo.new(time, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
	t:Play()
	return t
end

local function Corner(obj, r)
	return New("UICorner", { CornerRadius = UDim.new(0, r or 8) }, obj)
end

local function Pad(obj, l, t, r, b)
	if t == nil then
		t, r, b = l, l, l
	end
	return New("UIPadding", {
		PaddingLeft = UDim.new(0, l or 0),
		PaddingTop = UDim.new(0, t or 0),
		PaddingRight = UDim.new(0, r or 0),
		PaddingBottom = UDim.new(0, b or 0),
	}, obj)
end

local function List(obj, gap, dir, halign)
	return New("UIListLayout", {
		Padding = UDim.new(0, gap or 0),
		FillDirection = dir or Enum.FillDirection.Vertical,
		SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = halign or Enum.HorizontalAlignment.Left,
	}, obj)
end

-- props may carry: fill (theme key), color (theme key for text), stroke (theme key), radius, pad
local function build(class, defaults, props, parent)
	props = props or {}
	local p = {}
	for k, v in pairs(defaults) do
		p[k] = v
	end
	for k, v in pairs(props) do
		if k ~= "fill" and k ~= "color" and k ~= "stroke" and k ~= "radius" and k ~= "pad" and k ~= "onClick" then
			p[k] = v
		end
	end
	if props.fill then
		p.BackgroundTransparency = props.BackgroundTransparency or 0
	end
	if p.Font and tostring(p.Font.Name):find("Gotham") then
		p.Font = Enum.Font.SourceSansBold
		p.TextSize = (p.TextSize or 12) + 2
	end
	local inst = New(class, p, parent)
	if props.fill then
		Theme.bind(inst, "BackgroundColor3", props.fill)
	end
	if props.color then
		Theme.bind(inst, "TextColor3", props.color)
	end
	if props.radius then
		Corner(inst, props.radius)
	end
	if props.stroke then
		local s = New("UIStroke", { Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, inst)
		Theme.bind(s, "Color", props.stroke)
	end
	if props.pad then
		Pad(inst, props.pad)
	end
	return inst
end

local Make = {}
-- Hover returns a button to its "rest" color; use Make.rest to change it (selected chips, switches)
local restColor = setmetatable({}, { __mode = "k" })
function Make.rest(btn, color)
	restColor[btn] = color
	btn.BackgroundColor3 = color
end
function Make.frame(props, parent)
	return build("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0 }, props, parent)
end

function Make.label(props, parent)
	local p = { color = "Text" }
	for k, v in pairs(props or {}) do
		p[k] = v
	end
	return build("TextLabel", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = "",
	}, p, parent)
end

function Make.text(props, parent)
	local flat = {
		TextWrapped = true,
		TextTruncate = Enum.TextTruncate.None,
		TextYAlignment = Enum.TextYAlignment.Top,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
	}
	for k, v in pairs(props or {}) do
		flat[k] = v
	end
	return Make.label(flat, parent)
end

function Make.button(props, parent)
	local flat = { color = "Text", fill = "Card" }
	for k, v in pairs(props or {}) do
		flat[k] = v
	end
	local btn = build("TextButton", {
		AutoButtonColor = false,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Text = "",
	}, flat, parent)
	local key = flat.fill
	btn.MouseEnter:Connect(function()
		if btn.BackgroundTransparency < 1 then
			tween(btn, 0.12, { BackgroundColor3 = lighten(restColor[btn] or Theme[key], 0.1) })
		end
	end)
	btn.MouseLeave:Connect(function()
		if btn.BackgroundTransparency < 1 then
			tween(btn, 0.15, { BackgroundColor3 = restColor[btn] or Theme[key] })
		end
	end)
	if flat.onClick then
		btn.Activated:Connect(function()
			local ok, err = pcall(flat.onClick)
			if not ok then
				warn("[NovaTunes] " .. tostring(err))
			end
		end)
	end
	return btn
end

-- A button without a background (icons, close buttons ...)
function Make.ghost(props, parent)
	local flat = { fill = nil, BackgroundTransparency = 1 }
	for k, v in pairs(props or {}) do
		flat[k] = v
	end
	local btn = build("TextButton", {
		AutoButtonColor = false,
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		Text = "",
		TextColor3 = Theme.Text,
	}, flat, parent)
	if flat.onClick then
		btn.Activated:Connect(function()
			local ok, err = pcall(flat.onClick)
			if not ok then
				warn("[NovaTunes] " .. tostring(err))
			end
		end)
	end
	return btn
end

function Make.input(props, parent)
	local flat = { fill = "Field", color = "Text" }
	for k, v in pairs(props or {}) do
		flat[k] = v
	end
	local box = build("TextBox", {
		BorderSizePixel = 0,
		ClearTextOnFocus = false,
		Font = Enum.Font.GothamMedium,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		PlaceholderColor3 = Theme.Dim,
		Text = "",
	}, flat, parent)
	Pad(box, 10, 0, 10, 0)
	return box
end

function Make.scroll(props, parent)
	local flat = {}
	for k, v in pairs(props or {}) do
		flat[k] = v
	end
	local sc = build("ScrollingFrame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Theme.Stroke,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ElasticBehavior = Enum.ElasticBehavior.Never,
	}, flat, parent)
	return sc
end

-- Drag helper: onStart(input) -> state (false cancels), onMove(state, dx, dy), onEnd(state, moved)
local function dragger(handle, cfg)
	handle.InputBegan:Connect(function(input)
		if not isPress(input) then
			return
		end
		local state = cfg.onStart and cfg.onStart(input)
		if state == false then
			return
		end
		local start = input.Position
		local moved = false
		local moveConn, endConn
		moveConn = UserInputService.InputChanged:Connect(function(i)
			if i == input or i.UserInputType == Enum.UserInputType.MouseMovement then
				local dx, dy = i.Position.X - start.X, i.Position.Y - start.Y
				if not moved and math.abs(dx) + math.abs(dy) >= (cfg.threshold or 4) then
					moved = true
				end
				if moved or not cfg.threshold then
					cfg.onMove(state, dx, dy, i)
				end
			end
		end)
		endConn = UserInputService.InputEnded:Connect(function(i)
			if i == input or (i.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1) then
				moveConn:Disconnect()
				endConn:Disconnect()
				if cfg.onEnd then
					cfg.onEnd(state, moved)
				end
			end
		end)
	end)
end

-- ─── DRAWN ICONS (no text symbols, they turn into rectangles on some fonts) ───
local Icons = {}

local function iconHolder(parent, size)
	return Make.frame({
		Size = UDim2.fromOffset(size, size),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
	}, parent)
end

local function paint(part, color)
	part.BackgroundTransparency = 0
	if type(color) == "string" then
		Theme.bind(part, "BackgroundColor3", color)
	else
		part.BackgroundColor3 = color
	end
end

-- Triangle made of thin columns. dir 1 points right, -1 points left
local function triangle(holder, x0, width, height, dir, color)
	local n = math.max(5, math.floor(width / 1.5))
	local cw = width / n
	for i = 0, n - 1 do
		local h = height * (1 - (i + 0.5) / n)
		local col = dir == 1 and i or (n - 1 - i)
		local part = Make.frame({
			Size = UDim2.fromOffset(cw + 0.6, math.max(1, h)),
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, x0 + col * cw, 0.5, 0),
		}, holder)
		paint(part, color)
	end
end

function Icons.play(parent, size, color)
	local h = iconHolder(parent, size)
	triangle(h, size * 0.2, size * 0.7, size * 0.9, 1, color or "White")
	return h
end

function Icons.pause(parent, size, color)
	local h = iconHolder(parent, size)
	for i = 0, 1 do
		local part = Make.frame({
			Size = UDim2.fromOffset(math.max(2, size * 0.24), size * 0.8),
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, size * 0.18 + i * size * 0.4, 0.5, 0),
		}, h)
		paint(part, color or "White")
	end
	return h
end

function Icons.next(parent, size, color)
	local h = iconHolder(parent, size)
	triangle(h, size * 0.1, size * 0.58, size * 0.7, 1, color or "Text")
	local bar = Make.frame({
		Size = UDim2.fromOffset(math.max(2, size * 0.14), size * 0.7),
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, size * 0.74, 0.5, 0),
	}, h)
	paint(bar, color or "Text")
	return h
end

function Icons.prev(parent, size, color)
	local h = iconHolder(parent, size)
	triangle(h, size * 0.32, size * 0.58, size * 0.7, -1, color or "Text")
	local bar = Make.frame({
		Size = UDim2.fromOffset(math.max(2, size * 0.14), size * 0.7),
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, size * 0.12, 0.5, 0),
	}, h)
	paint(bar, color or "Text")
	return h
end

function Icons.cross(parent, size, color)
	local h = iconHolder(parent, size)
	for _, rot in ipairs({ 45, -45 }) do
		local part = Make.frame({
			Size = UDim2.fromOffset(size * 1.15, 2),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Rotation = rot,
		}, h)
		paint(part, color or "Sub")
	end
	return h
end

function Icons.plus(parent, size, color)
	local h = iconHolder(parent, size)
	local a = Make.frame({
		Size = UDim2.fromOffset(size, 2),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
	}, h)
	local b = Make.frame({
		Size = UDim2.fromOffset(2, size),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
	}, h)
	paint(a, color or "Text")
	paint(b, color or "Text")
	return h
end

function Icons.minus(parent, size, color)
	local h = iconHolder(parent, size)
	local a = Make.frame({
		Size = UDim2.fromOffset(size, 2),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
	}, h)
	paint(a, color or "Sub")
	return h
end

-- ─── WIDGETS ───
local Widgets = {}

-- Horizontal slider. cfg: min, max, value, onChange(v, final), size, position
function Widgets.slider(parent, cfg)
	local lo, hi = cfg.min or 0, cfg.max or 1
	local holder = Make.frame({ Size = cfg.size or UDim2.new(1, 0, 0, 20), Position = cfg.position or UDim2.new() }, parent)
	local bar = Make.frame({
		Size = UDim2.new(1, 0, 0, 4),
		Position = UDim2.new(0, 0, 0.5, -2),
		fill = "Field",
		radius = 2,
	}, holder)
	local fill = Make.frame({ Size = UDim2.fromScale(0, 1), fill = "Accent", radius = 2 }, bar)
	local knob = Make.frame({
		Size = UDim2.fromOffset(12, 12),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0),
		fill = "Text",
		radius = 6,
		ZIndex = 2,
	}, bar)
	local hit = Make.ghost({ Size = UDim2.new(1, 12, 1, 8), Position = UDim2.fromOffset(-6, -4), ZIndex = 3 }, holder)
	local api = { value = cfg.value or lo, dragging = false, holder = holder }

	local function show(frac)
		frac = clamp(frac, 0, 1)
		fill.Size = UDim2.fromScale(frac, 1)
		knob.Position = UDim2.new(frac, 0, 0.5, 0)
	end
	function api.set(v)
		if api.dragging then
			return
		end
		api.value = clamp(v, lo, hi)
		show((api.value - lo) / math.max(1e-9, hi - lo))
	end
	local function fromX(x, final)
		local w = bar.AbsoluteSize.X
		local frac = w > 0 and clamp((x - bar.AbsolutePosition.X) / w, 0, 1) or 0
		api.value = lo + (hi - lo) * frac
		show(frac)
		if cfg.step then
			api.value = math.floor(api.value / cfg.step + 0.5) * cfg.step
		end
		if cfg.onChange then
			cfg.onChange(api.value, final == true)
		end
	end
	hit.InputBegan:Connect(function(input)
		if not isPress(input) then
			return
		end
		api.dragging = true
		fromX(input.Position.X, false)
		local moveConn, endConn
		moveConn = UserInputService.InputChanged:Connect(function(i)
			if i == input or i.UserInputType == Enum.UserInputType.MouseMovement then
				fromX(i.Position.X, false)
			end
		end)
		endConn = UserInputService.InputEnded:Connect(function(i)
			if i == input or (i.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1) then
				moveConn:Disconnect()
				endConn:Disconnect()
				fromX(i.Position.X, true)
				api.dragging = false
			end
		end)
	end)
	api.set(api.value)
	return api
end

-- Row of chips (one selected). options = { {id, label} }
function Widgets.chips(parent, options, selected, onChange)
	local row = Make.frame({ Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X }, parent)
	List(row, 6, Enum.FillDirection.Horizontal)
	local buttons = {}
	local function refresh(id)
		for oid, b in pairs(buttons) do
			local on = oid == id
			Make.rest(b, on and Theme.Accent or Theme.Card)
			b.TextColor3 = on and Theme.White or Theme.Sub
		end
	end
	for i, opt in ipairs(options) do
		local b = Make.button({
			LayoutOrder = i,
			Size = UDim2.fromOffset(0, 26),
			AutomaticSize = Enum.AutomaticSize.X,
			Text = opt[2],
			TextSize = 11,
			radius = 13,
			fill = "Card",
			color = "Sub",
			onClick = function()
				refresh(opt[1])
				onChange(opt[1])
			end,
		}, row)
		Pad(b, 12, 0, 12, 0)
		buttons[opt[1]] = b
	end
	refresh(selected)
	return row, refresh
end

-- On/off switch. Returns the frame and a setter
function Widgets.switch(parent, value, onChange)
	local sw = Make.button({
		Size = UDim2.fromOffset(38, 20),
		Text = "",
		fill = "Field",
		radius = 10,
		stroke = "Stroke",
	}, parent)
	Make.rest(sw, value and Theme.Accent or Theme.Field)
	local knob = Make.frame({
		Size = UDim2.fromOffset(14, 14),
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, value and 21 or 3, 0.5, 0),
		fill = "Text",
		radius = 7,
	}, sw)
	local state = value
	sw.Activated:Connect(function()
		state = not state
		tween(knob, 0.15, { Position = UDim2.new(0, state and 21 or 3, 0.5, 0) })
		Make.rest(sw, state and Theme.Accent or Theme.Field)
		onChange(state)
	end)
	return sw
end

-- ─── APP CORE (gui root, toasts) ───
local App = { alive = true, visible = true }
App.pages = {}

local function guiParent()
	if type(gethui) == "function" then
		local ok, h = pcall(gethui)
		if ok and h then
			return h
		end
	end
	if CoreGui then
		local ok = pcall(function()
			local probe = Instance.new("Folder")
			probe.Parent = CoreGui
			probe:Destroy()
		end)
		if ok then
			return CoreGui
		end
	end
	return lp:WaitForChild("PlayerGui")
end

local Gui = New("ScreenGui", {
	Name = "NovaTunes",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 120,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})
if type(syn) == "table" and type(syn.protect_gui) == "function" then
	pcall(syn.protect_gui, Gui)
end
Gui.Parent = guiParent()
Theme.root = Gui

local function viewport()
	local s = Gui.AbsoluteSize
	if s.X < 50 or s.Y < 50 then
		local cam = workspace.CurrentCamera
		return cam and cam.ViewportSize or Vector2.new(1280, 720)
	end
	return s
end

-- Toasts (top right)
local ToastHost = Make.frame({
	Name = "Toasts",
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -12, 0, 12),
	Size = UDim2.fromOffset(280, 10),
	ZIndex = 50,
}, Gui)
List(ToastHost, 6, Enum.FillDirection.Vertical, Enum.HorizontalAlignment.Right)

local TOAST_COLORS = { info = "Accent", ok = "Ok", warn = "Warn", err = "Danger" }

function App.notify(text, kind)
	if not App.alive then
		return
	end
	local key = TOAST_COLORS[kind or "info"] or "Accent"
	local toast = Make.frame({
		Size = UDim2.fromOffset(280, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		fill = "Card",
		radius = 8,
		stroke = "Stroke",
		ZIndex = 51,
		LayoutOrder = math.floor(os.clock() * 1000),
	}, ToastHost)
	Pad(toast, 12, 9, 10, 9)
	Make.frame({ Size = UDim2.fromOffset(4, 4), Position = UDim2.fromOffset(-8, 6), fill = key, radius = 2, ZIndex = 52 }, toast)
	Make.text({ Text = tostring(text), TextSize = 12, ZIndex = 52 }, toast)
	local pop = New("UIScale", { Scale = 0.85 }, toast)
	tween(pop, 0.25, { Scale = 1 }, Enum.EasingStyle.Back)
	task.delay(3.6, function()
		if toast.Parent then
			toast:Destroy()
		end
	end)
	-- keep at most 4
	local kids = ToastHost:GetChildren()
	local n = 0
	for _, k in ipairs(kids) do
		if k:IsA("Frame") then
			n += 1
		end
	end
	if n > 4 then
		for _, k in ipairs(kids) do
			if k:IsA("Frame") then
				k:Destroy()
				break
			end
		end
	end
end

-- Used by the services until their engine is added
function App.pending(name)
	App.notify(string.format(T("%s will be added in the next update.", "%s bir sonraki güncellemede eklenecek."), name), "info")
end

-- ─── SERVICES (state + events; the engines plug into `provider`) ───
local Player = {
	queue = {},
	index = 0,
	track = nil,
	playing = false,
	loading = false,
	shuffle = Store.data.shuffle,
	repeatMode = Store.data.repeatMode, -- off | all | one
	volume = Store.data.volume,
	position = 0,
	length = 0,
	sound = nil,
	resolver = nil, -- function(track) -> sound id string, filled by the playback part
	onTrack = Signal.new(),
	onState = Signal.new(),
	onProgress = Signal.new(),
	onQueue = Signal.new(),
}

function Player.ensureSound()
	if Player.sound and Player.sound.Parent then
		return Player.sound
	end
	local s = New("Sound", { Name = "NovaTunesSound", Volume = Player.volume, Looped = false }, SoundService)
	Player.sound = s
	s.PlaybackSpeed = clamp(Store.data.speed or 1, 0.5, 2)
	Player.eq = New("EqualizerSoundEffect", { LowGain = Store.data.eqLow, MidGain = Store.data.eqMid, HighGain = Store.data.eqHigh }, s)
	AppJan:add(s.Ended:Connect(function()
		Player.playing = false
		Player.onState:Fire()
		if Player.repeatMode == "one" then
			Player.playIndex(Player.index)
		elseif Store.data.autoNext then
			Player.next(true)
		end
	end))
	return s
end

function Player.setVolume(v)
	Player.volume = clamp(v, 0, 1)
	if Player.sound then
		Player.sound.Volume = Player.volume
	end
	Store.set("volume", Player.volume)
	Player.onState:Fire()
end

function Player.enqueue(track)
	table.insert(Player.queue, track)
	Player.onQueue:Fire()
	App.notify(T("Added to queue: ", "Sıraya eklendi: ") .. tostring(track.title or "?"), "ok")
end

function Player.clearQueue()
	Player.queue, Player.index, Player.track = {}, 0, nil
	Player.playing, Player.position, Player.length = false, 0, 0
	Player.loading = false
	Player.token = (Player.token or 0) + 1
	if Player.sound then
		Player.sound:Stop()
	end
	Player.onQueue:Fire()
	Player.onTrack:Fire()
	Player.onState:Fire()
end

function Player.removeAt(i)
	table.remove(Player.queue, i)
	if i < Player.index then
		Player.index -= 1
	elseif i == Player.index then
		Player.index = math.min(Player.index, #Player.queue)
	end
	Player.onQueue:Fire()
end

function Player.playIndex(i)
	local track = Player.queue[i]
	if not track then
		return
	end
	Player.index, Player.track = i, track
	Player.position, Player.length = 0, tonumber(track.duration) or 0
	Player.loading = Player.resolver ~= nil
	Player.playing = false
	Player.token = (Player.token or 0) + 1
	local token = Player.token
	-- the previous song must not keep playing while the new one is fetched
	if Player.sound then
		Player.sound:Stop()
		Player.sound.SoundId = ""
	end
	Player.onTrack:Fire()
	Player.onState:Fire()
	if not Player.resolver then
		App.pending(T("Music playback", "Müzik oynatma"))
		return
	end
	task.spawn(function()
		local ok, id = pcall(Player.resolver, track)
		if Player.token ~= token or Player.track ~= track or not App.alive then
			return
		end
		Player.loading = false
		if not ok or not id then
			App.notify(T("Could not play this track.", "Bu parça çalınamadı."), "err")
			Player.onState:Fire()
			return
		end
		local s = Player.ensureSound()
		s.SoundId = id
		s.TimePosition = 0
		s:Play()
		Player.playing = true
		Player.onState:Fire()
		local r = Player.resume
		Player.resume = nil
		if r and r.id == track.id and r.at > 1 then
			local waited = 0
			while s.TimeLength <= 0 and waited < 5 do
				task.wait(0.1)
				waited += 0.1
			end
			if Player.token == token then
				s.TimePosition = r.at
			end
		end
	end)
end

-- Play a track right now: it is put into the queue (or found there) and started
function Player.playTrack(track)
	for i, q in ipairs(Player.queue) do
		if q.id == track.id then
			Player.playIndex(i)
			return
		end
	end
	table.insert(Player.queue, track)
	Player.onQueue:Fire()
	Player.playIndex(#Player.queue)
end

function Player.togglePlay()
	if Player.loading then
		return
	end
	if not Player.track then
		if #Player.queue > 0 then
			Player.playIndex(math.max(1, Player.index))
		else
			App.notify(T("The queue is empty. Search for a song first.", "Sıra boş. Önce bir şarkı ara."), "warn")
		end
		return
	end
	local s = Player.sound
	if not s or s.SoundId == "" then
		Player.playIndex(math.max(1, Player.index))
		return
	end
	if Player.playing then
		s:Pause()
		Player.playing = false
	else
		if s.IsPaused then
			s:Resume()
		else
			s:Play()
		end
		Player.playing = true
	end
	Player.onState:Fire()
end

function Player.seek(frac)
	local s = Player.sound
	if s and s.TimeLength > 0 then
		s.TimePosition = clamp(frac, 0, 1) * s.TimeLength
	end
end

function Player.next(fromEnd)
	local n = #Player.queue
	if n == 0 then
		return
	end
	local i
	if Player.shuffle and n > 1 then
		repeat
			i = math.random(1, n)
		until i ~= Player.index
	else
		i = Player.index + 1
		if i > n then
			if Player.repeatMode == "all" or not fromEnd then
				i = 1
			else
				return
			end
		end
	end
	Player.playIndex(i)
end

function Player.prev()
	local n = #Player.queue
	if n == 0 then
		return
	end
	if Player.position > 3 then
		Player.seek(0)
		return
	end
	Player.playIndex(Player.index > 1 and Player.index - 1 or n)
end

function Player.toggleShuffle()
	Player.shuffle = not Player.shuffle
	Store.set("shuffle", Player.shuffle)
	Player.onState:Fire()
end

function Player.cycleRepeat()
	local order = { off = "all", all = "one", one = "off" }
	Player.repeatMode = order[Player.repeatMode] or "off"
	Store.set("repeatMode", Player.repeatMode)
	Player.onState:Fire()
end

-- Progress ticker (10 times a second)
do
	local acc = 0
	AppJan:add(RunService.Heartbeat:Connect(function(dt)
		acc += dt
		if acc < 0.1 then
			return
		end
		acc = 0
		local s = Player.sound
		if s and Player.track and (Player.playing or s.IsPlaying) then
			Player.position = s.TimePosition
			if s.TimeLength > 0 then
				Player.length = s.TimeLength
			end
			Player.onProgress:Fire()
		end
	end))
end

-- Search
local Search = {
	query = "",
results = {}, -- what the page shows (raw with the order and length filters applied)
raw = {}, -- everything the last search returned
cache = {}, -- query -> { at, list }
errorText = nil,
status = "idle", -- idle | loading | error | empty
order = "relevance", -- relevance | view
	duration = "any", -- any | short | medium | long
	provider = nil, -- function(query) fills Search.results through Search.setResults
	onResults = Signal.new(),
}
function Search.setResults(list, status)
	Search.results = list or {}
	Search.status = status or (#Search.results == 0 and "empty" or "idle")
	Search.onResults:Fire()
end
-- Applies the chips (order, length) to the last search; nothing happens before the first search
function Search.refilter()
if Search.query == "" then
return
end
local out = {}
for _, t in ipairs(Search.raw) do
local d = t.duration or 0
local keep = true
if Search.duration == "short" then
keep = d > 0 and d < 240
elseif Search.duration == "medium" then
keep = d >= 240 and d <= 1200
elseif Search.duration == "long" then
keep = d > 1200
end
if keep then
out[#out + 1] = t
end
end
if Search.order == "view" then
local any = false
for _, t in ipairs(out) do
if t.views then
any = true
break
end
end
if any then
table.sort(out, function(a, b)
if (a.views or 0) ~= (b.views or 0) then
return (a.views or 0) > (b.views or 0)
end
return a.rank < b.rank
end)
elseif not Search.viewNoticed then
Search.viewNoticed = true
App.notify(T("The free search gives no view counts, so the order stays by relevance.", "Ücretsiz arama izlenme sayısı vermiyor, sıralama alaka düzeyinde kalıyor."), "info")
end
end
Search.setResults(out, #out == 0 and "empty" or "idle")
end
function Search.run(query)
	query = tostring(query or ""):match("^%s*(.-)%s*$")
	if query == "" then
		return
	end
	Search.query = query
	if not Search.provider then
		App.pending(T("Music search", "Müzik arama"))
		return
	end
	Search.status = "loading"
	Search.onResults:Fire()
	task.spawn(Search.provider, query)
end

-- Downloads (the saved library)
local Downloads = {
	items = {}, -- { id, title, artist, duration, path }
	active = {}, -- id -> progress 0..1
	provider = nil, -- function(track)
	onChange = Signal.new(),
}
function Downloads.start(track)
	if not Downloads.provider then
		App.pending(T("Music download", "Müzik indirme"))
		return
	end
	task.spawn(Downloads.provider, track)
end
function Downloads.remove(id)
	for i, it in ipairs(Downloads.items) do
		if it.id == id then
			table.remove(Downloads.items, i)
			break
		end
	end
	Downloads.onChange:Fire()
end

-- GIFs
local Gif = {
	query = "",
	results = {}, -- { url, preview }
	status = "idle",
	provider = nil, -- function(query, append)
	loader = nil, -- function(imageLabel, item) shows the picture
	onResults = Signal.new(),
}
function Gif.setResults(list, append, status)
	if append then
		for _, g in ipairs(list or {}) do
			table.insert(Gif.results, g)
		end
	else
		Gif.results = list or {}
	end
	Gif.status = status or (#Gif.results == 0 and "empty" or "idle")
	Gif.onResults:Fire(append == true)
end
function Gif.run(query, append)
	query = tostring(query or ""):match("^%s*(.-)%s*$")
	if query == "" and not append then
		return
	end
	if not append then
		Gif.query = query
	end
	if not Gif.provider then
		App.pending(T("GIF search", "GIF arama"))
		return
	end
	Gif.status = "loading"
	Gif.onResults:Fire(append == true)
	task.spawn(Gif.provider, Gif.query, append == true)
end

-- Global chat
local Chat = {
messages = {}, -- { id, userId, name, rank, text, time, gif = {url, preview}, replyTo = {name,text}, system }
byId = {},
onRemove = Signal.new(),
	reactions = {},
	listens = {},
	onReactions = Signal.new(),
	status = "offline", -- offline | connecting | online
	online = nil,
	server = nil,
	pendingGif = nil,
	replyTo = nil,
	provider = nil, -- function(text, gif, replyTo) sends a message
	onMessage = Signal.new(),
	onStatus = Signal.new(),
	onComposer = Signal.new(),
}
function Chat.add(msg)
if msg.userId and Store.data.blocked[tostring(msg.userId)] and msg.userId ~= lp.UserId then
return
end
-- history is sent again after every reconnect, so a known id is ignored
if msg.id then
if Chat.byId[msg.id] then
return
end
Chat.byId[msg.id] = msg
end
msg.time = msg.time or os.time()
table.insert(Chat.messages, msg)
if #Chat.messages > 200 then
local old = table.remove(Chat.messages, 1)
if old and old.id then
Chat.byId[old.id] = nil
end
end
Chat.onMessage:Fire(msg)
end
function Chat.remove(id)
id = tostring(id)
if not Chat.byId[id] then
return
end
for i, m in ipairs(Chat.messages) do
if m.id == id then
table.remove(Chat.messages, i)
break
end
end
Chat.byId[id] = nil
Chat.onRemove:Fire(id)
end
function Chat.setStatus(status, online, server)
	Chat.status, Chat.online, Chat.server = status, online, server
	Chat.onStatus:Fire()
end
function Chat.setReply(msg)
	Chat.replyTo = msg
	Chat.onComposer:Fire()
end
function Chat.setGif(item)
	Chat.pendingGif = item
	Chat.onComposer:Fire()
end
function Chat.send(text)
	text = tostring(text or ""):match("^%s*(.-)%s*$")
	if text == "" and not Chat.pendingGif then
		return false
	end
	if not Chat.provider then
		App.pending(T("Global chat", "Global sohbet"))
		return false
	end
	local gif, reply = Chat.pendingGif, Chat.replyTo
	Chat.pendingGif, Chat.replyTo = nil, nil
	Chat.onComposer:Fire()
	task.spawn(Chat.provider, text, gif, reply)
	return true
end



-- ─── ENGINE: NETWORK HELPERS AND IMAGE CACHE ───
-- Shared by the GIF and chat engines (and by the thumbnails of the music engines that come later).
local Net = {}

function Net.hwid()
	if Net._hwid then
		return Net._hwid
	end
	local id
	pcall(function()
		if type(gethwid) == "function" then
			id = gethwid()
		elseif syn and type(syn.gethwid) == "function" then
			id = syn.gethwid()
		elseif fluxus and type(fluxus.gethwid) == "function" then
			id = fluxus.gethwid()
		end
	end)
	Net._hwid = tostring(id or genv.hwid or lp.UserId)
	return Net._hwid
end

function Net.enc(s)
	return HttpService:UrlEncode(tostring(s))
end

function Net.decode(body)
	if type(body) ~= "string" or body == "" then
		return nil
	end
	local ok, data = pcall(HttpService.JSONDecode, HttpService, body)
	if ok and type(data) == "table" then
		return data
	end
	return nil
end

local Img = { memo = {}, running = 0, maxParallel = 4 }
Img.hosts = { ["media.tenor.com"] = true, ["c.tenor.com"] = true, ["i.ytimg.com"] = true }

-- Only https pictures from known hosts, with a picture extension, are ever fetched
function Img.allowed(url)
	if type(url) ~= "string" or #url == 0 or #url > 260 then
		return false
	end
	local scheme, host, rest = url:match("^(https)://([^/]+)(.*)$")
	if not scheme then
		return false
	end
	host = host:lower()
	if host:find("@", 1, true) or host:find(":", 1, true) or not Img.hosts[host] then
		return false
	end
	local path = (rest:match("^[^?]*") or ""):lower()
	return path:match("%.gif$") ~= nil or path:match("%.png$") ~= nil or path:match("%.jpe?g$") ~= nil or path:match("%.webp$") ~= nil
end

function Img.isTenor(url)
	local host = tostring(url):lower():match("^https?://([^/]+)")
	return host == "media.tenor.com" or host == "c.tenor.com"
end

-- Roblox cannot play GIFs: Tenor serves a still PNG of the same picture when the id suffix is changed
function Img.staticUrl(url)
	if type(url) ~= "string" then
		return nil
	end
	local still, swaps = url:gsub("AAAA%w*/", "AAAAe/", 1)
	if swaps == 0 then
		return nil
	end
	still = still:gsub("%.[gG][iI][fF]$", ".png")
	if still == url then
		return nil
	end
	return still
end

function Img.hash(s)
	local h = 5381
	for i = 1, #s do
		h = (h * 33 + s:byte(i)) % 4294967296
	end
	return string.format("%x", h)
end

function Img.looksLikeImage(data)
	if type(data) ~= "string" or #data < 16 then
		return false
	end
	return data:sub(1, 8) == "\137PNG\r\n\26\n" or data:sub(1, 3) == "\255\216\255"
end

-- Downloads the picture once into NovaTunes/cache and returns a customasset id (yields)
function Img.assetFor(url)
	local ext = ((url:match("^[^?]*") or ""):match("%.(%w+)$") or "png"):lower()
	if ext == "jpeg" then
		ext = "jpg"
	end
	if ext ~= "png" and ext ~= "jpg" then
		return nil, "format"
	end
	if not (Env.hasFs and Env.customAsset) then
		return nil, "executor"
	end
	local dir = Config.folder .. "/cache"
	local path = dir .. "/" .. Img.hash(url) .. "." .. ext
	if Img.memo[path] then
		return Img.memo[path]
	end
	pcall(function()
		if Env.hasFolders then
			if not isfolder(Config.folder) then
				makefolder(Config.folder)
			end
			if not isfolder(dir) then
				makefolder(dir)
			end
		end
	end)
	local have = false
	pcall(function()
		have = isfile(path)
	end)
	if not have then
		local res = Env.http({ Url = url, Method = "GET" })
		local data = res and res.ok and res.body
		if not Img.looksLikeImage(data) then
			return nil, "download"
		end
		if not pcall(writefile, path, data) then
			return nil, "write"
		end
	end
	local ok, asset = pcall(Env.customAsset, path)
	if not ok or type(asset) ~= "string" or asset == "" then
		return nil, "asset"
	end
	Img.memo[path] = asset
	return asset
end

-- Puts the picture into an ImageLabel; GIF links show their still frame. onDone(ok, reason) is optional.
function Img.load(label, url, onDone)
	local source = url
	if type(url) == "string" and Img.isTenor(url) then
		source = Img.staticUrl(url) or url
	end
	if not Img.allowed(source) then
		if onDone then
			onDone(false, "blocked")
		end
		return
	end
	task.spawn(function()
		while Img.running >= Img.maxParallel do
			task.wait(0.1)
			if not App.alive or not label.Parent then
				return
			end
		end
		if not App.alive or not label.Parent then
			return
		end
		Img.running += 1
		local ok, asset, why = pcall(Img.assetFor, source)
		Img.running -= 1
		if not App.alive or not label.Parent then
			return
		end
		if ok and asset then
			label.Image = asset
			if onDone then
				onDone(true)
			end
		elseif onDone then
			onDone(false, ok and why or "error")
		end
	end)
end

-- ─── ENGINE: GIF SEARCH ───
-- Order: the chat server's /gifsearch first, then Tenor's own search page as a backup.
do
	local gen = 0
	local state = { pos = nil, seen = {} }

	local function normalize(entry)
		local url, preview
		if type(entry) == "string" then
			url = entry
		elseif type(entry) == "table" then
			url = entry.u or entry.url or entry.p
			preview = entry.p or entry.preview
		end
		-- 180 is the longest link the chat accepts
		if not Img.allowed(url) or #url > 180 or not Img.isTenor(url) then
			return nil
		end
		if not (preview and Img.allowed(preview)) then
			preview = Img.staticUrl(url) or url
		end
		return { url = url, preview = preview }
	end

	-- both searches return nil when the network failed, and a (possibly empty) list when it answered
	local function serverSearch(query, pos)
		for _, base in ipairs(Config.chat.servers) do
			local url = base .. Config.chat.gifSearch .. Net.enc(query) .. (pos and ("&pos=" .. Net.enc(pos)) or "")
			local data = Net.decode(Env.get(url))
			if data and type(data.gifs) == "table" and #data.gifs > 0 then
				return data.gifs, data.pos
			end
		end
		return nil
	end

	local function tenorSearch(query, pos)
		local slug = (tostring(query):gsub("%s+", "-"))
		local url = Config.gif.tenorSearch .. Net.enc(slug) .. "-gifs"
		if pos and pos ~= "" then
			url = url .. "?pos=" .. Net.enc(pos)
		end
		local html = Env.get(url)
		if type(html) ~= "string" then
			return nil
		end
		local list, seen = {}, {}
		for link in html:gmatch("https://media%.tenor%.com/[%w%-_]+/[%w%-_]+%.gif") do
			if not seen[link] then
				seen[link] = true
				list[#list + 1] = link
			end
		end
		return list, html:match('"next":"([%w_%-]+)"')
	end

	Gif.provider = function(query, append)
		if append and not state.pos then
			App.notify(T("No more GIFs.", "Başka GIF yok."), "info")
			Gif.setResults({}, true, "idle")
			return
		end
		if not append then
			gen += 1
			state.pos, state.seen = nil, {}
		end
		local mine = gen
		local list, reached = {}, false
		local tries = 0
		repeat
			tries += 1
			local raw, nextPos = serverSearch(query, state.pos)
			if not raw then
				raw, nextPos = tenorSearch(query, state.pos)
			end
			if mine ~= gen or not App.alive then
				return
			end
			if not raw then
				break
			end
			reached = true
			state.pos = nextPos
			for _, entry in ipairs(raw) do
				local item = normalize(entry)
				if item and not state.seen[item.url] then
					state.seen[item.url] = true
					list[#list + 1] = item
					if #list >= 18 then
						break
					end
				end
			end
		until #list > 0 or not state.pos or tries >= 3
		if #list == 0 then
			if append then
				App.notify(T("No more GIFs.", "Başka GIF yok."), "info")
				Gif.setResults({}, true, "idle")
			else
				Gif.setResults({}, false, reached and "empty" or "error")
			end
			return
		end
		Gif.setResults(list, append, "idle")
	end

	Gif.loader = function(label, item)
		local url = type(item) == "table" and (item.preview or item.url) or item
		Img.load(label, url)
	end
end

-- ─── ENGINE: GLOBAL CHAT ───
-- A WebSocket to the chat server ({server}/gc) delivers every message; sending uses the same socket, and falls
-- back to POST {server}/sendgc. After two failed connections the next server of Config.chat.servers is tried.
do
	local net = {
		socket = nil,
		connecting = false,
		failures = 0,
		serverIdx = 1,
		retryAt = 0,
		delay = 3,
		lastFrame = 0,
		pingAt = 0,
		blockedUntil = 0,
		lastSend = 0,
		warnedNoWs = false,
	}

	local function serverBase()
		return Config.chat.servers[net.serverIdx] or Config.chat.servers[1]
	end

	local function hostOf(base)
		return base:match("^https?://([^/]+)") or base
	end

	local function sys(text)
		Chat.add({ system = true, text = text })
	end

	-- A frame is "Key: value" lines; the message is everything after "message:" up to the first metadata line
	local META = { "msgid", "level", "track", "reply", "uid" }

	local function field(text, key)
		return text:match("^" .. key .. ":%s*([^\n]*)") or text:match("\n" .. key .. ":%s*([^\n]*)")
	end

	local function messageText(frame)
		local at = frame:find("message:", 1, true)
		if not at then
			return nil
		end
		local body = frame:sub(at + 8):gsub("^%s+", "")
		local cut = #body + 1
		for _, key in ipairs(META) do
			local pos = body:find("\n" .. key .. ":", 1, true)
			if pos and pos < cut then
				cut = pos
			end
		end
		return (body:sub(1, cut - 1):gsub("%s+$", ""))
	end

	local function makeGif(text)
		local link = text:match("^%[%[img%]%](.+)$") or text:match("^(https?://%S+)$")
		if link and Img.allowed(link) and Img.isTenor(link) then
			return { url = link, preview = Img.staticUrl(link) or link }
		end
		return nil
	end

	local reactQueue, reactTimer = {}, false
	local function sendCommand(command, data)
		local sock = net.socket
		if not sock then
			return false
		end
		return (pcall(function()
			sock:Send(command .. " " .. HttpService:JSONEncode(data))
		end))
	end
	function Chat.react(id, emoji)
		if os.clock() - (net.lastReact or -100) < 0.5 then
			return
		end
		net.lastReact = os.clock()
		if not sendCommand("gc:react", { msgid = tostring(id), emoji = emoji }) then
			App.notify(T("Chat is not connected.", "Sohbet bağlı değil."), "warn")
		end
	end
	function Chat.listen(id)
		sendCommand("gc:listen", { msgid = tostring(id) })
	end

	local SHARE_ERRORS = {
		["share cooldown"] = T("Wait a few seconds before sharing again.", "Tekrar paylaşmadan önce birkaç saniye bekle."),
		["banned"] = T("You are blocked from the chat.", "Sohbetten engellisin."),
		["too fast"] = T("Too fast, try again in a second.", "Çok hızlı, bir saniye sonra dene."),
		["not allowed"] = T("The server does not allow this.", "Sunucu buna izin vermiyor."),
	}

	function Chat.shareTrack(track)
		if not track or track.path then
			App.notify(T("Local files cannot be shared.", "Yerel dosyalar paylaşılamaz."), "warn")
			return false
		end
		if os.clock() - (net.lastShare or -100) < 10 then
			App.notify(SHARE_ERRORS["share cooldown"], "warn")
			return false
		end
		local source = track.rbxId and "roblox" or track.source or "youtube"
		local clean = {
			source = source,
			id = tostring(track.rbxId or track.id),
			title = tostring(track.title or ""),
			author = tostring(track.artist or ""),
			url = tostring(track.url or (source == "youtube" and ("https://youtu.be/" .. tostring(track.id)) or "")),
		}
		if clean.title == "" or clean.id == "" then
			return false
		end
		net.lastShare = os.clock()
		App.notify(T("Sharing…", "Paylaşılıyor…"), "info")
		task.spawn(function()
			local res = Env.http({
				Url = serverBase() .. "/sharegc",
				Method = "POST",
				Headers = { ["Content-Type"] = "application/json" },
				Body = HttpService:JSONEncode({ Userid = lp.UserId, hwid = Net.hwid(), track = clean, replyTo = Chat.replyTo and tonumber(Chat.replyTo.id) or nil }),
			})
			local d = res and Net.decode(res.body)
			if type(d) == "table" and d.success then
				App.notify(T("Song shared in chat.", "Şarkı sohbette paylaşıldı."), "ok")
			elseif type(d) == "table" and d.error then
				net.lastShare = nil
				App.notify(SHARE_ERRORS[tostring(d.error)] or (T("Could not share: ", "Paylaşılamadı: ") .. tostring(d.error)), "err")
			else
				net.lastShare = nil
				App.notify(T("Could not share the song. Is the chat connected?", "Şarkı paylaşılamadı. Sohbet bağlı mı?"), "err")
			end
		end)
		return true
	end

	function Chat.queueReactions(id)
		reactQueue[#reactQueue + 1] = tostring(id)
		if reactTimer then
			return
		end
		reactTimer = true
		task.delay(0.2, function()
			reactTimer = false
			local ids = {}
			while #reactQueue > 0 and #ids < 30 do
				ids[#ids + 1] = table.remove(reactQueue)
			end
			if #ids > 0 then
				sendCommand("gc:reactions", ids)
			end
		end)
	end

	local function handleFrame(frame)
		if type(frame) ~= "string" then
			return
		end
		net.lastFrame = os.clock()
		if frame == "gc:enabled" or frame == "gc:disabled" or frame == "keyless" or frame == "unkeyless" or frame == "unbanned" then
			return
		end
		local head = frame:sub(1, 3)
		if frame:sub(1, 12) == "gcreactions\n" then
			local d = Net.decode(frame:sub(13))
			if type(d) == "table" and d.msgid then
				Chat.reactions[tostring(d.msgid)] = d
				Chat.onReactions:Fire(tostring(d.msgid))
			end
			return
		end
		if frame:sub(1, 10) == "gclistens\n" then
			local d = Net.decode(frame:sub(11))
			if type(d) == "table" and d.msgid then
				Chat.listens[tostring(d.msgid)] = tonumber(d.listens) or 0
				Chat.onReactions:Fire(tostring(d.msgid))
			end
			return
		end
		if head == "dm\n" or frame:sub(1, 5) == "dmnew" then
			return -- private messages are not part of NovaTunes
		end
		if frame:sub(1, 6) == "banned" then
			local who = frame:match("banned:%s*(%S+)")
			if not who or who == tostring(lp.UserId) then
				net.blockedUntil = os.clock() + 120
				Chat.setStatus("offline", nil, hostOf(serverBase()))
				sys(T("You are blocked from the global chat.", "Global sohbetten engellendin."))
				local s = net.socket
				net.socket = nil
				if s then
					pcall(function()
						s:Close()
					end)
				end
			end
			return
		end
		if frame:sub(1, 6) == "warned" then
			local reason = frame:match("reason:%s*(.+)") or ""
			sys(T("Warning from the moderators: ", "Moderatörlerden uyarı: ") .. reason)
			App.notify(T("Chat warning: ", "Sohbet uyarısı: ") .. reason, "warn")
			return
		end
		if frame:sub(1, 8) == "gcerror\n" then
			local data = Net.decode(frame:sub(9))
			if data and data.error then
				App.notify(tostring(data.error), "warn")
			end
			return
		end
		if frame:sub(1, 8) == "deleted\n" then
			local id = frame:match("msgid:%s*(%d+)")
			if id then
				Chat.remove(id)
			end
			return
		end
		if frame:sub(1, 6) == "system" then
			local text = frame:match("message:%s*(.+)") or frame:match("system\n(.+)")
			if text then
				sys(text)
			end
			return
		end
		if frame:sub(1, 7) == "discord" then
			local name, rank, text = field(frame, "name"), field(frame, "rank"), messageText(frame)
			if name and text then
				local gif = makeGif(text)
				Chat.add({ name = name, rank = rank, text = gif and "" or text, gif = gif })
			end
			return
		end
		-- a normal message
		local at = frame:find("message:", 1, true)
		local header = at and frame:sub(1, at - 1) or frame
		local userId, name, text = field(header, "UserId"), field(header, "id"), messageText(frame)
		-- same loose matching as the YMP loader, for frames laid out differently
		userId = header:match("UserId:%s*(%d+)") or frame:match("UserId:%s*(%d+)") or userId
		name = name or frame:match("%f[%a]id:%s*(%S+)")
		if not (userId and name and text) or text == "" then
			net.unknown = (net.unknown or 0) + 1
			if net.unknown <= 3 then
				local sample = frame:sub(1, 160):gsub("\n", " | ")
				warn("[NovaTunes] chat: unreadable frame: " .. sample)
				sys(T("Unreadable server message: ", "Okunamayan sunucu mesajı: ") .. sample)
			end
			return
		end
		local msg = { userId = tonumber(tostring(userId):match("%d+")), name = name, text = text }
		if not net.sampled then
			net.sampled = true
			warn("[NovaTunes] chat sample: " .. frame:sub(1, 200):gsub("\n", " | "))
		end
		local id = field(frame, "msgid")
		if id and id ~= "0" then
			msg.id = id
		end
		local reply = Net.decode(field(frame, "reply") or "")
		if reply then
			msg.replyTo = { id = reply.id, name = reply.name or reply.uid, text = reply.text }
		end
		local shared = Net.decode(field(frame, "track") or "")
		if type(shared) == "table" and shared.id and shared.title then
			msg.track = shared
		end
		local gif = makeGif(text)
		if gif then
			msg.gif, msg.text = gif, ""
		end
		Chat.add(msg)
	end

	local function scheduleRetry()
		net.retryAt = os.clock() + net.delay * (0.8 + math.random() * 0.4)
		net.delay = math.min(net.delay * 2, 60)
	end

	local function failed()
		net.failures += 1
		if net.failures >= 2 and #Config.chat.servers > 1 then
			net.serverIdx = net.serverIdx % #Config.chat.servers + 1
			net.failures = 0
		end
		Chat.setStatus("offline", nil, hostOf(serverBase()))
		scheduleRetry()
	end

	local function connect()
		if net.connecting or net.socket or not App.alive or os.clock() < net.blockedUntil or os.clock() < net.retryAt then
			return
		end
		if not Env.ws then
			if not net.warnedNoWs then
				net.warnedNoWs = true
				Chat.setStatus("offline")
				sys(T("Your executor has no WebSocket support, so messages cannot be received.", "Executor'ında WebSocket desteği yok, mesajlar alınamaz."))
			end
			return
		end
		net.connecting = true
		local base = serverBase()
		Chat.setStatus("connecting", nil, hostOf(base))
		local wsUrl = (base:gsub("^http", "ws")) .. "/gc?hwid=" .. Net.enc(Net.hwid()) .. "&uid=" .. tostring(lp.UserId) .. "&history=deferred&gc=1&dm=0"
		local ok, sock = pcall(function()
			local open = Env.ws.connect or Env.ws.Connect or Env.ws.new or Env.ws.New
			return open and open(wsUrl) or nil
		end)
		net.connecting = false
		if not App.alive then
			if ok and sock then
				pcall(function()
					sock:Close()
				end)
			end
			return
		end
		if not ok or not sock then
			failed()
			return
		end
		net.socket, net.lastFrame, net.pingAt = sock, os.clock(), 0
		Chat.setStatus("online", nil, hostOf(base))
		local onMessage = sock.OnMessage or sock.onmessage or sock.MessageReceived
		if onMessage then
			onMessage:Connect(function(frame)
				if net.socket == sock then
					handleFrame(frame)
				end
			end)
		end
		if sock.OnClose then
			sock.OnClose:Connect(function()
				if net.socket == sock then
					net.socket = nil
					Chat.setStatus("offline", nil, hostOf(base))
					scheduleRetry()
				end
			end)
		end
		pcall(function()
			Chat.quietUntil = os.clock() + 5
			sock:Send("gc:history")
		end)
		local opened = net.lastFrame
		task.delay(10, function()
			if net.socket == sock and net.lastFrame == opened then
				sys(T("Connected, but nothing is arriving from ", "Bağlandı ama şu sunucudan hiçbir şey gelmiyor: ") .. hostOf(base)
					.. (onMessage and "" or T(" (executor has no message event)", " (executor'da mesaj olayı yok)")))
			end
		end)
		task.delay(30, function()
			if net.socket == sock then
				net.delay, net.failures = 3, 0
			end
		end)
	end

	-- Keeps the connection alive: a silent socket is poked after 2 minutes and dropped if it stays silent
	task.spawn(function()
		while App.alive do
			task.wait(2)
			if not net.socket then
				connect()
			else
				local quiet = os.clock() - net.lastFrame
				if quiet > 120 and net.pingAt == 0 then
					net.pingAt = os.clock()
					pcall(function()
						net.socket:Send("gc:enable")
					end)
				elseif net.pingAt > 0 and net.lastFrame > net.pingAt then
					net.pingAt = 0
				elseif net.pingAt > 0 and os.clock() - net.pingAt > 20 then
					local s = net.socket
					net.socket, net.pingAt = nil, 0
					Chat.setStatus("offline")
					pcall(function()
						s:Close()
					end)
					scheduleRetry()
				end
			end
		end
	end)

	AppJan:add(function()
		local s = net.socket
		net.socket = nil
		if s then
			pcall(function()
				s:Close()
			end)
		end
	end)

	function Chat.reconnect()
		net.blockedUntil, net.retryAt, net.delay = 0, 0, 3
		local s = net.socket
		net.socket = nil
		if s then
			pcall(function()
				s:Close()
			end)
		end
		Chat.setStatus("connecting", nil, hostOf(serverBase()))
	end

	-- one message out; the socket is used when it is open, otherwise the HTTP endpoint
	local function sendOne(text, reply)
		local replyId = reply and tonumber(reply.id) or nil
		if net.socket then
			local ok, res = pcall(function()
				return net.socket:Send("gc:send " .. HttpService:JSONEncode({ msg = text, replyTo = replyId }))
			end)
			if ok and res ~= false then
				return true
			end
		end
		local res = Env.http({
			Url = serverBase() .. Config.chat.send,
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = HttpService:JSONEncode({ hwid = Net.hwid(), Userid = lp.UserId, msg = text, replyTo = replyId }),
		})
		if not res then
			sys(T("Message not sent: no connection.", "Mesaj gönderilemedi: bağlantı yok."))
			return false
		end
		local plain = tostring(res.body):gsub("%s+", ""):gsub('"', "")
		if plain == "banned" then
			net.blockedUntil = os.clock() + 120
			sys(T("You are blocked from the global chat.", "Global sohbetten engellendin."))
			return false
		end
		if not res.ok then
			local data = Net.decode(res.body)
			App.notify(data and data.error and tostring(data.error) or T("Message not sent.", "Mesaj gönderilemedi."), "warn")
			return false
		end
		-- no socket means no echo from the server, so the message is shown locally
		if not net.socket then
			local gif = makeGif(text)
			Chat.add({ userId = lp.UserId, name = lp.Name, text = gif and "" or text, gif = gif })
		end
		return true
	end

	Chat.provider = function(text, gif, reply)
		local parts = {}
		if text ~= "" then
			local cut = utf8.offset(text, 201)
			if cut then
				text = text:sub(1, cut - 1)
				App.notify(T("Long messages are cut at 200 characters.", "Uzun mesajlar 200 karakterde kesilir."), "info")
			end
			parts[#parts + 1] = text
		end
		if gif and gif.url then
			parts[#parts + 1] = gif.url
		end
		for i, part in ipairs(parts) do
			-- the server is rate limited, so messages leave at least 1.3 seconds apart
			while App.alive and os.clock() - net.lastSend < 1.3 do
				task.wait(0.1)
			end
			if not App.alive then
				return
			end
			net.lastSend = os.clock()
			if not sendOne(part, i == 1 and reply or nil) then
				return
			end
		end
	end
end

-- ─── ENGINE: MUSIC SEARCH ───
-- Uses the API of the YMP loader: {api}/search/youtube/free/<query> for results and {api}/infos?ids= for missing
-- details. A pasted YouTube link is looked up with {api}/info?url=. Order and length filters run on this side.
do
	local gen = 0
	local Y = Config.api

	-- the body of the answer even for error statuses (the server says "too many requests" with a 429)
	local function fetch(path)
		local urls = { Y.base .. path }
		if Y.fallback ~= "" then
			urls[2] = Y.fallback .. path
		end
		for _, url in ipairs(urls) do
			local res = Env.http({ Url = url, Method = "GET" })
			if res and type(res.body) == "string" and res.body ~= "" then
				return res.body, res.status
			end
			local body = Env.get(url)
			if body then
				return body, 200
			end
		end
		return nil
	end

	local function cleanText(v, maxLen)
		local t = tostring(v or ""):gsub("[<>]", ""):gsub("%s+", " ")
		t = t:match("^%s*(.-)%s*$") or ""
		local n = utf8.len(t)
		if n and n > maxLen then
			t = t:sub(1, utf8.offset(t, maxLen + 1) - 1)
		end
		return t
	end

	-- 192, "3:45" and "1:02:03" all become seconds
	local function toSeconds(v)
		if type(v) == "number" then
			return math.max(0, math.floor(v))
		end
		if type(v) ~= "string" then
			return 0
		end
		local n = tonumber(v)
		if n then
			return math.max(0, math.floor(n))
		end
		local parts = {}
		for p in v:gmatch("%d+") do
			parts[#parts + 1] = tonumber(p)
		end
		if #parts == 0 or #parts > 3 then
			return 0
		end
		local total, mult = 0, 1
		for i = #parts, 1, -1 do
			total += parts[i] * mult
			mult *= 60
		end
		return total
	end

	local function normalize(row, rank)
		if type(row) ~= "table" then
			return nil
		end
		local id = (tostring(row.id or ""):gsub("^youtube:", ""))
		if #id ~= 11 or not id:match("^[%w_%-]+$") then
			return nil
		end
		local author = row.author
		if type(author) == "table" then
			author = author.nickname or author.name or author.unique_id
		end
		return {
			id = id,
			source = "youtube",
			title = cleanText(row.name or row.title or row.track or row.Name or "Unknown", 90),
			artist = cleanText(author or row.author_name or row.artist or row.creator or "", 60),
			duration = toSeconds(row.duration or row.Duration),
			views = tonumber(row.views or row.viewCount or row.view_count or row.Views),
			url = "https://youtu.be/" .. id,
			thumbUrl = string.format(Config.thumbUrl, id),
			rank = rank or 0,
		}
	end

	local function youtubeId(text)
		local id = text:match("youtu%.be/([%w_%-]+)")
			or text:match("[?&]v=([%w_%-]+)")
			or text:match("youtube%.com/shorts/([%w_%-]+)")
			or text:match("youtube%.com/embed/([%w_%-]+)")
			or text:match("youtube%.com/live/([%w_%-]+)")
		if id and #id >= 11 then
			return id:sub(1, 11)
		end
		return nil
	end

	local function lookupLink(id)
		local data = Net.decode(fetch(Y.info .. "https://youtu.be/" .. id))
		if data and data.Name and data.Name ~= "" and not data.Fallback then
			return normalize({ id = id, name = data.Name, author = data.Author, duration = data.Duration }, 1)
		end
		return normalize({ id = id, name = "YouTube " .. id, author = "" }, 1)
	end

	-- fills in title, artist and length for rows the search left empty (10 ids per request)
	local function enrich(list, mine)
		local need = {}
		for _, t in ipairs(list) do
			if t.duration == 0 or t.artist == "" or t.title == "Unknown" then
				need[#need + 1] = t
			end
		end
		for first = 1, #need, 10 do
			if mine ~= gen or not App.alive then
				return
			end
			local ids, byId = {}, {}
			for i = first, math.min(first + 9, #need) do
				ids[#ids + 1] = need[i].id
				byId[need[i].id] = need[i]
			end
			local data = Net.decode(fetch(Y.infos .. table.concat(ids, ",")))
			local changed = false
			if data and type(data.infos) == "table" then
				for id, info in pairs(data.infos) do
					local t = byId[id]
					if t and type(info) == "table" and not info.Fallback then
						if t.title == "Unknown" and info.Name then
							t.title, changed = cleanText(info.Name, 90), true
						end
						if t.artist == "" and info.Author then
							t.artist, changed = cleanText(info.Author, 60), true
						end
						if t.duration == 0 and info.Duration then
							t.duration, changed = toSeconds(info.Duration), true
						end
					end
				end
			end
			if changed and mine == gen then
				Search.refilter()
			end
		end
	end

	local function remember(query)
		local list = { query }
		for _, q in ipairs(Store.data.searchHistory or {}) do
			if q:lower() ~= query:lower() and #list < 8 then
				list[#list + 1] = q
			end
		end
		Store.set("searchHistory", list)
	end

	local function fail(text)
		Search.errorText = text
		Search.raw = {}
		Search.setResults({}, "error")
	end

	Search.provider = function(query)
		gen += 1
		local mine = gen
		Search.errorText = nil
		local list
		local linkId = youtubeId(query)
		local cached = Search.cache[query:lower()]
		if linkId then
			local t = lookupLink(linkId)
			list = t and { t } or {}
		elseif cached and os.clock() - cached.at < 300 then
			list = cached.list
		else
			local body = fetch(Y.searchFree .. Net.enc(query))
			if mine ~= gen or not App.alive then
				return
			end
			if not body then
				return fail(T("The search server did not answer. Check your connection.", "Arama sunucusu yanıt vermedi. Bağlantını kontrol et."))
			end
			local data = Net.decode(body)
			if data and type(data.results) == "table" then
				list = {}
				for i, row in ipairs(data.results) do
					local t = normalize(row, i)
					if t then
						list[#list + 1] = t
						if #list >= 30 then
							break
						end
					end
				end
			else
				local low = body:lower()
				if low:find("no results", 1, true) then
					list = {}
				elseif low:find("too many requests", 1, true) then
					return fail(T("Too many searches in a short time. Wait a few seconds and try again.", "Kısa sürede çok fazla arama yapıldı. Birkaç saniye bekleyip tekrar dene."))
				elseif low:find("request denied", 1, true) then
					return fail(T("The search server refused the request.", "Arama sunucusu isteği reddetti."))
				else
					return fail(T("The search server sent an answer NovaTunes cannot read.", "Arama sunucusu NovaTunes'un okuyamadığı bir yanıt verdi."))
				end
			end
			if #list > 0 then
				Search.cache[query:lower()] = { at = os.clock(), list = list }
			end
		end
		if mine ~= gen or not App.alive then
			return
		end
		Search.raw = list
		if #list > 0 then
			remember(query)
		end
		Search.refilter()
		task.spawn(enrich, list, mine)
	end
end

-- ─── ENGINE: PLAYBACK + DOWNLOADS ───
-- Roblox cannot stream YouTube, so a song is converted to MP3 (SaveNow, same flow as the YMP loader),
-- written to disk and played through getcustomasset. Downloaded songs stay in NovaTunes/music.
do
	local D = Config.download
	local musicDir = Config.folder .. "/music"
	local tempDir = Config.folder .. "/cache/audio"
	local libraryFile = Config.folder .. "/library.json"
	local jobs = {} -- id -> { progress, waiters, done, path, err }

	local function canSave()
		return Env.hasFs and Env.hasFolders and Env.customAsset and Env.requestFn and true or false
	end

	local function ensureDirs()
		for _, dir in ipairs({ Config.folder, musicDir, Config.folder .. "/cache", tempDir }) do
			pcall(function()
				if not isfolder(dir) then
					makefolder(dir)
				end
			end)
		end
	end

	local function exists(path)
		local ok, have = pcall(isfile, path)
		return ok and have == true
	end

	local function remove(path)
		if type(delfile) == "function" then
			pcall(delfile, path)
		end
	end

	local function looksLikeMp3(data)
		return type(data) == "string" and #data > 16384 and (data:sub(1, 3) == "ID3" or data:byte(1) == 255)
	end

	-- SHA-256, needed for the converter's proof-of-work check
	local K = {
		0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
		0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
		0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
		0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
		0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
		0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
		0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
		0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
	}
	local band, bxor, bnot, ror, shr = bit32.band, bit32.bxor, bit32.bnot, bit32.rrotate, bit32.rshift

	local function sha256(msg)
		local bits = #msg * 8
		msg = msg .. "\128" .. string.rep("\0", (55 - #msg) % 64)
		local high, low = math.floor(bits / 4294967296), bits % 4294967296
		for _, word in ipairs({ high, low }) do
			msg = msg .. string.char(band(shr(word, 24), 255), band(shr(word, 16), 255), band(shr(word, 8), 255), band(word, 255))
		end
		local H = { 0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19 }
		local w = {}
		for chunk = 1, #msg, 64 do
			for i = 0, 15 do
				local b1, b2, b3, b4 = string.byte(msg, chunk + i * 4, chunk + i * 4 + 3)
				w[i] = b1 * 16777216 + b2 * 65536 + b3 * 256 + b4
			end
			for i = 16, 63 do
				local x, y = w[i - 15], w[i - 2]
				local s0 = bxor(ror(x, 7), ror(x, 18), shr(x, 3))
				local s1 = bxor(ror(y, 17), ror(y, 19), shr(y, 10))
				w[i] = (w[i - 16] + s0 + w[i - 7] + s1) % 4294967296
			end
			local a, b, c, d, e, f, g, h = table.unpack(H)
			for i = 0, 63 do
				local S1 = bxor(ror(e, 6), ror(e, 11), ror(e, 25))
				local ch = bxor(band(e, f), band(bnot(e), g))
				local t1 = h + S1 + ch + K[i + 1] + w[i]
				local S0 = bxor(ror(a, 2), ror(a, 13), ror(a, 22))
				local maj = bxor(band(a, b), band(a, c), band(b, c))
				h, g, f, e = g, f, e, (d + t1) % 4294967296
				d, c, b, a = c, b, a, (t1 + S0 + maj) % 4294967296
			end
			for i, v in ipairs({ a, b, c, d, e, f, g, h }) do
				H[i] = (H[i] + v) % 4294967296
			end
		end
		return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", table.unpack(H))
	end

	local function solve(salt, difficulty)
		local target = string.rep("0", difficulty)
		local prefix = tostring(salt) .. ":"
		local nonce, slice = 0, os.clock()
		while sha256(prefix .. nonce):sub(1, difficulty) ~= target do
			nonce += 1
			if os.clock() - slice > 0.006 then
				task.wait()
				if not App.alive then
					return nil
				end
				slice = os.clock()
			end
		end
		return tostring(nonce)
	end

	local function headers(isPost)
		local h = { ["accept"] = "*/*", ["referer"] = D.referer }
		if isPost then
			h["content-type"] = "application/json"
		end
		return h
	end

	local function api(url, hdr, body)
		local res = Env.http({ Url = url, Method = body and "POST" or "GET", Headers = hdr, Body = body })
		return res and Net.decode(res.body) or nil
	end

	-- returns the direct MP3 link, or nil and a message (yields)
	local function convert(videoUrl, onProgress, format)
		local base = D.converter
		local challenge = api(base .. "/api/pow/challenge", headers())
		local difficulty = challenge and tonumber(challenge.difficulty)
		if not difficulty or difficulty < 0 or difficulty > 6 or not challenge.salt then
			return nil, T("The converter is unavailable.", "Dönüştürücü şu an kullanılamıyor.")
		end
		local nonce = solve(challenge.salt, difficulty)
		if not nonce then
			return nil, T("Cancelled.", "İptal edildi.")
		end
		local verified = api(base .. "/api/pow/verify", headers(true), HttpService:JSONEncode({
			salt = challenge.salt,
			difficulty = difficulty,
			expires_at = challenge.expires_at,
			signature = challenge.signature,
			nonce = nonce,
		}))
		if not verified or type(verified.token) ~= "string" then
			return nil, T("Converter verification failed.", "Dönüştürücü doğrulaması başarısız.")
		end
		local hdr = headers()
		hdr["authorization"] = "Bearer " .. verified.token
		local data = api(base .. "/api/v2/download?format=" .. Net.enc(format or "mp3") .. "&url=" .. Net.enc(videoUrl) .. "&apikey=" .. Net.enc(D.key), hdr)
		local progressUrl = data and data.progress_url
		if type(progressUrl) ~= "string" or progressUrl:sub(1, #base + 1) ~= base .. "/" then
			return nil, T("The converter refused this song (check the download key).", "Dönüştürücü bu şarkıyı reddetti (indirme anahtarını kontrol et).")
		end
		local started, misses = os.clock(), 0
		while App.alive and os.clock() - started < 300 do
			local p = api(progressUrl, hdr)
			if p then
				misses = 0
				local value = tonumber(p.progress) or 0
				onProgress(clamp(value / 1000, 0, 1))
				if value >= 1000 then
					if type(p.download_url) == "string" and p.download_url:match("^https://") then
						return p.download_url
					end
					return nil, T("The converter could not finish this song.", "Dönüştürücü bu şarkıyı tamamlayamadı.")
				end
				if p.status == "error" then
					return nil, T("The converter could not finish this song.", "Dönüştürücü bu şarkıyı tamamlayamadı.")
				end
			else
				misses += 1
				if misses >= 10 then
					break
				end
			end
			task.wait(2)
		end
		return nil, T("The converter took too long.", "Dönüştürücü çok uzun sürdü.")
	end

	-- one job per song: play and download can ask for the same one at the same time (yields)
	local function fetch(track)
		local id = tostring(track.id)
		local saved, temp = musicDir .. "/" .. id .. ".mp3", tempDir .. "/" .. id .. ".mp3"
		if exists(saved) then
			return saved
		end
		if exists(temp) then
			return temp
		end
		local job = jobs[id]
		if job then
			while not job.done and App.alive do
				task.wait(0.2)
			end
			return job.path, job.err
		end
		job = { done = false }
		jobs[id] = job
		local function progress(v)
			Downloads.active[id] = { title = track.title, progress = v }
			Downloads.onChange:Fire()
		end
		progress(0)
		local ok, err = pcall(function()
			local link, why = convert(track.url or ("https://youtu.be/" .. id), function(v)
				progress(v * 0.9)
			end)
			if not link then
				job.err = why
				return
			end
			local data = Env.get(link)
			if not looksLikeMp3(data) then
				job.err = T("The file did not arrive correctly.", "Dosya düzgün inmedi.")
				return
			end
			ensureDirs()
			writefile(temp, data)
			job.path = temp
		end)
		if not ok then
			warn("[NovaTunes] download: " .. tostring(err))
			job.err = T("The download failed.", "İndirme başarısız oldu.")
		end
		job.done = true
		jobs[id] = nil
		Downloads.active[id] = nil
		Downloads.onChange:Fire()
		return job.path, job.err
	end

	local function saveLibrary()
		pcall(function()
			ensureDirs()
			writefile(libraryFile, HttpService:JSONEncode(Downloads.items))
		end)
	end

	local function find(id)
		for _, it in ipairs(Downloads.items) do
			if it.id == id then
				return it
			end
		end
		return nil
	end

	if canSave() then
		ensureDirs()
		-- streamed songs are only a cache: empty it when it grows large
		if type(listfiles) == "function" then
			pcall(function()
				local files = listfiles(tempDir)
				if #files > 25 then
					for _, f in ipairs(files) do
						remove(f)
					end
				end
			end)
		end
		local ok, raw = pcall(function()
			return exists(libraryFile) and readfile(libraryFile) or nil
		end)
		local list = ok and Net.decode(raw)
		for _, it in ipairs(list or {}) do
			if type(it) == "table" and type(it.id) == "string" and it.id:match("^[%w_%-]+$") and exists(musicDir .. "/" .. it.id .. ".mp3") then
				table.insert(Downloads.items, it)
			end
		end
	end

	Player.resolver = function(track)
		if not canSave() then
			App.notify(T("This executor cannot save or play files.", "Bu executor dosya kaydedemiyor veya çalamıyor."), "err")
			return nil
		end
		local path, err = fetch(track)
		if not path then
			if err then
				App.notify(err, "err")
			end
			return nil
		end
		local ok, asset = pcall(Env.customAsset, path)
		return ok and asset or nil
	end

	Downloads.provider = function(track)
		if not canSave() then
			App.notify(T("This executor cannot save files.", "Bu executor dosya kaydedemiyor."), "err")
			return
		end
		local id = tostring(track.id)
		if find(id) then
			App.notify(T("Already downloaded.", "Zaten indirilmiş."), "info")
			return
		end
		if Downloads.active[id] then
			App.notify(T("Already downloading.", "Zaten iniyor."), "info")
		else
			App.notify(T("Downloading: ", "İndiriliyor: ") .. tostring(track.title or "?"), "info")
		end
		local path, err = fetch(track)
		if not path then
			App.notify(err or T("The download failed.", "İndirme başarısız oldu."), "err")
			return
		end
		if find(id) then
			return
		end
		local saved = musicDir .. "/" .. id .. ".mp3"
		if path ~= saved then
			local ok = pcall(function()
				writefile(saved, readfile(path))
			end)
			if not ok then
				App.notify(T("Could not save the file.", "Dosya kaydedilemedi."), "err")
				return
			end
		end
		table.insert(Downloads.items, 1, {
			id = id,
			title = track.title,
			artist = track.artist,
			duration = track.duration,
			url = track.url,
			thumbUrl = track.thumbUrl,
		})
		saveLibrary()
		Downloads.onChange:Fire()
		App.notify(T("Downloaded: ", "İndirildi: ") .. tostring(track.title or "?"), "ok")
	end

	-- removing from the library also deletes the file
	local forget = Downloads.remove
	Downloads.remove = function(id)
		forget(id)
		remove(musicDir .. "/" .. tostring(id) .. ".mp3")
		saveLibrary()
	end
end

-- ─── NEON (NovaHub style: cycling accent, sliding light band, soft halo) ───
local Neon = { list = setmetatable({}, { __mode = "k" }) }
do
	local function band(floor)
		return NumberSequence.new({
			NumberSequenceKeypoint.new(0, floor),
			NumberSequenceKeypoint.new(0.3, floor),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(0.7, floor),
			NumberSequenceKeypoint.new(1, floor),
		})
	end

	function Neon.fill(obj)
		Theme.bind(obj, "BackgroundColor3", "Accent")
		Neon.list[New("UIGradient", { Transparency = band(0.45) }, obj)] = true
		return obj
	end

	function Neon.text(label)
		return Theme.bind(label, "TextColor3", "Accent")
	end

	function Neon.line(parent, size, position)
		local f = New("Frame", { BorderSizePixel = 0, Size = size, Position = position or UDim2.new() }, parent)
		return Neon.fill(f)
	end

	local function edge(obj, thickness, transparency)
		local stroke = New("UIStroke", { Thickness = thickness, Transparency = transparency, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, obj)
		Theme.bind(stroke, "Color", "Accent")
		return stroke
	end

	-- halo: a wider, faint edge just inside (only for frames without a list layout)
	function Neon.border(obj, thickness, halo)
		local old = obj:FindFirstChildOfClass("UIStroke")
		if old then
			old:Destroy()
		end
		Neon.list[New("UIGradient", { Transparency = band(0.35) }, edge(obj, thickness or 2, 0))] = true
		if halo then
			local inner = New("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, -6, 1, -6), Position = UDim2.fromOffset(3, 3) }, obj)
			local corner = obj:FindFirstChildOfClass("UICorner")
			if corner then
				New("UICorner", { CornerRadius = corner.CornerRadius }, inner)
			end
			edge(inner, 3, 0.82)
		end
		return obj
	end

	local last = 0
	local connection
	connection = game:GetService("RunService").Heartbeat:Connect(function()
		if not App.alive then
			connection:Disconnect()
			return
		end
		local now = os.clock()
		if not App.visible or now - last < 0.07 then
			return
		end
		last = now
		local offset = Vector2.new((now * 0.45) % 1.6 - 0.8, 0)
		for g in pairs(Neon.list) do
			g.Offset = offset
			g.Enabled = Store.data.rainbow == true
		end
		if Store.data.rainbow == true then
			Theme.cycle(Color3.fromHSV((now * 0.06) % 1, 0.7, 1))
		end
	end)
end

-- ─── ENGINE: EXTRAS (audio effects, Roblox ids, other sources, local files) ───
local Audio = { muted = false }
do
	local muted = {}
	local function mute(o)
		if not o:IsA("Sound") or o == Player.sound or muted[o] then
			return
		end
		local d = { vol = o.Volume }
		muted[o] = d
		o.Volume = 0
		d.conn = o:GetPropertyChangedSignal("Volume"):Connect(function()
			if Audio.muted and o.Volume ~= 0 then
				d.vol = o.Volume
				o.Volume = 0
			end
		end)
	end

	function Audio.setMute(on)
		if on == Audio.muted then
			return
		end
		Audio.muted = on
		if on then
			for _, o in ipairs(game:GetDescendants()) do
				pcall(mute, o)
			end
			Audio.added = game.DescendantAdded:Connect(function(o)
				pcall(mute, o)
			end)
		else
			if Audio.added then
				Audio.added:Disconnect()
				Audio.added = nil
			end
			for o, d in pairs(muted) do
				if d.conn then
					d.conn:Disconnect()
				end
				pcall(function()
					o.Volume = d.vol
				end)
			end
			muted = {}
		end
	end
	AppJan:add({ Disconnect = function()
		Audio.setMute(false)
	end })

	function Audio.setEq(low, mid, high)
		Store.data.eqLow, Store.data.eqMid, Store.data.eqHigh = low, mid, high
		Store.set("eqLow", low)
		Store.set("eqMid", mid)
		Store.set("eqHigh", high)
		local eq = Player.eq
		if eq and eq.Parent then
			eq.LowGain, eq.MidGain, eq.HighGain = low, mid, high
		end
	end

	function Audio.setSpeed(v)
		v = math.floor(clamp(v, 0.5, 2) * 20 + 0.5) / 20
		Store.set("speed", v)
		if Player.sound then
			Player.sound.PlaybackSpeed = v
		end
	end

	if Store.data.muteGame then
		Audio.setMute(true)
	end
end

do
	local localDir = Config.folder .. "/local"
	local SOURCES = { soundcloud = "soundcloud.com", bandcamp = "bandcamp.com", tiktok = "tiktok.com" }

	local function hash(str)
		local h = 5381
		for i = 1, #str do
			h = (h * 33 + str:byte(i)) % 4294967296
		end
		return string.format("%08x", h)
	end

	local function sourceOf(url)
		local host = url:lower():match("^https?://([^/%?#:]+)") or ""
		for name, domain in pairs(SOURCES) do
			if host == domain or host:sub(-#domain - 1) == "." .. domain then
				return name
			end
		end
		return nil
	end

	local function linkTrack(url, source) -- yields
		local title, author, thumb
		local endpoint = source == "soundcloud" and "https://soundcloud.com/oembed?format=json&url="
			or source == "tiktok" and "https://www.tiktok.com/oembed?url="
		if endpoint then
			local ok, body = pcall(Env.get, endpoint .. Net.enc(url))
			local d = ok and Net.decode(body)
			if type(d) == "table" then
				title, author, thumb = d.title, d.author_name, d.thumbnail_url
			end
		end
		if not title or title == "" then
			title = (url:match("([^/?#]+)/?$") or source):gsub("[-_]", " ")
		end
		return {
			id = source:sub(1, 2) .. "_" .. hash(url),
			source = source,
			url = url,
			title = tostring(title):sub(1, 90),
			artist = tostring(author or source:sub(1, 1):upper() .. source:sub(2)),
			duration = 0,
			thumbUrl = thumb,
		}
	end

	local function robloxTrack(id) -- yields
		local title, artist = "Roblox " .. id, "Roblox"
		pcall(function()
			local info = game:GetService("MarketplaceService"):GetProductInfo(tonumber(id))
			if info then
				title, artist = info.Name or title, info.Creator and info.Creator.Name or artist
			end
		end)
		return { id = "rbx_" .. id, source = "roblox", rbxId = id, title = title, artist = artist, duration = 0 }
	end

	local base = Search.provider
	Search.provider = function(query)
		local rbx = query:match("^rbxassetid://(%d+)$") or query:match("^(%d%d%d+)$")
		local url = query:match("^https?://%S+$")
		local source = url and sourceOf(url)
		if not rbx and not source then
			return base(query)
		end
		Search.errorText = nil
		local track = rbx and robloxTrack(rbx) or linkTrack(url, source)
		if not App.alive or Search.query ~= query then
			return
		end
		Search.raw = { track }
		Search.setResults({ track })
	end

	local baseResolve = Player.resolver
	Player.resolver = function(track)
		if track.rbxId then
			return "rbxassetid://" .. track.rbxId
		end
		if track.path then
			local ok, asset = pcall(Env.customAsset, track.path)
			return ok and asset or nil
		end
		return baseResolve(track)
	end

	local baseDownload = Downloads.provider
	Downloads.provider = function(track)
		if track.rbxId or track.path then
			App.notify(T("This song plays directly, nothing to download.", "Bu şarkı doğrudan çalıyor, indirmeye gerek yok."), "info")
			return
		end
		return baseDownload(track)
	end

	function Audio.localTracks()
		local out = {}
		if not (Env.hasFs and Env.hasFolders and type(listfiles) == "function") then
			return out
		end
		pcall(function()
			if not isfolder(Config.folder) then
				makefolder(Config.folder)
			end
			if not isfolder(localDir) then
				makefolder(localDir)
			end
			for _, f in ipairs(listfiles(localDir)) do
				local name = tostring(f):gsub("\\", "/"):match("([^/]+)$")
				local base2, ext = (name or ""):match("^(.+)%.(%w+)$")
				ext = ext and ext:lower()
				if base2 and (ext == "mp3" or ext == "ogg") then
					out[#out + 1] = {
						id = "lc_" .. hash(name),
						source = "local",
						path = localDir .. "/" .. name,
						title = base2,
						artist = T("Local file", "Yerel dosya"),
						duration = 0,
					}
				end
			end
		end)
		return out
	end
	Audio.localDir = localDir

	-- turns the track data of a chat message into a NovaTunes track (nil when it cannot be played here)
	function Chat.sharedTrack(t)
		if type(t) ~= "table" then
			return nil
		end
		local source, id = tostring(t.source or "youtube"):lower(), tostring(t.id or "")
		local title, artist = tostring(t.title or ""):sub(1, 90), tostring(t.author or ""):sub(1, 60)
		local url = type(t.url) == "string" and t.url:match("^https://%S+$") and t.url or nil
		if title == "" then
			return nil
		end
		if source == "youtube" then
			id = id:gsub("^youtube:", "")
			if #id ~= 11 or not id:match("^[%w_%-]+$") then
				return nil
			end
			return { id = id, source = "youtube", title = title, artist = artist, url = "https://youtu.be/" .. id, thumbUrl = "https://i.ytimg.com/vi/" .. id .. "/mqdefault.jpg", duration = 0 }
		elseif source == "roblox" then
			if not id:match("^%d+$") then
				return nil
			end
			return { id = "rbx_" .. id, source = "roblox", rbxId = id, title = title, artist = artist, duration = 0 }
		elseif SOURCES[source] and url and sourceOf(url) == source then
			return { id = source:sub(1, 2) .. "_" .. hash(url), source = source, url = url, title = title, artist = artist, duration = 0 }
		end
		return nil
	end
end

-- ─── PAGE HELPERS ───
local HEADER_H = 44
local MINI_H = IS_MOBILE and 52 or 58

local function pageHeader(root, title, sub)
	Neon.text(Make.label({ Text = title, Font = Enum.Font.GothamBlack, TextSize = 17, Size = UDim2.new(1, -60, 0, 20) }, root))
	Neon.line(root, UDim2.fromOffset(46, 2), UDim2.fromOffset(0, 37))
	Make.label({ Text = sub or "", TextSize = 11, color = "Sub", Size = UDim2.new(1, -60, 0, 14), Position = UDim2.fromOffset(0, 21) }, root)
end

local function emptyState(parent, emoji, title, sub)
	local f = Make.frame({ Size = UDim2.new(1, 0, 0, 120), AutomaticSize = Enum.AutomaticSize.Y }, parent)
	List(f, 4, Enum.FillDirection.Vertical, Enum.HorizontalAlignment.Center)
	Pad(f, 10, 24, 10, 10)
	Make.label({ Text = emoji, TextSize = 34, Size = UDim2.new(1, 0, 0, 42), TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = 1 }, f)
	Make.label({ Text = title, Font = Enum.Font.GothamBold, TextSize = 13, Size = UDim2.new(1, 0, 0, 18), TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = 2 }, f)
	Make.text({ Text = sub or "", TextSize = 11, color = "Sub", TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = 3 }, f)
	return f
end

local function clear(container)
	for _, c in ipairs(container:GetChildren()) do
		if not c:IsA("UIListLayout") and not c:IsA("UIGridLayout") and not c:IsA("UIPadding") then
			c:Destroy()
		end
	end
end

-- ─── SERVICE: FAVORITES + PLAYLISTS (saved in NovaTunes/collections.json) ───
local Lists = { favorites = {}, playlists = {}, view = "fav", open = nil, onChange = Signal.new() }
do
	local file = Config.folder .. "/collections.json"

	local function copy(t)
		return { id = t.id, title = t.title, artist = t.artist, duration = t.duration, url = t.url, thumbUrl = t.thumbUrl, source = t.source, rbxId = t.rbxId, path = t.path }
	end

	local function tracksOf(list)
		local out = {}
		if type(list) == "table" then
			for _, t in ipairs(list) do
				if type(t) == "table" and type(t.id) == "string" and t.id:match("^[%w_%-]+$") then
					local c = copy(t)
					if c.rbxId and not tostring(c.rbxId):match("^%d+$") then
						c.rbxId = nil
					end
					if c.path and (type(c.path) ~= "string" or c.path:find("..", 1, true) or c.path:sub(1, #Config.folder + 7) ~= Config.folder .. "/local/") then
						c.path = nil
					end
					out[#out + 1] = c
				end
			end
		end
		return out
	end

	local function indexOf(list, id)
		for i, t in ipairs(list) do
			if t.id == id then
				return i
			end
		end
		return nil
	end

	local function changed()
		if Env.hasFs then
			pcall(function()
				if Env.hasFolders and not isfolder(Config.folder) then
					makefolder(Config.folder)
				end
				writefile(file, HttpService:JSONEncode({ favorites = Lists.favorites, playlists = Lists.playlists }))
			end)
		end
		Lists.onChange:Fire()
	end

	if Env.hasFs then
		local ok, data = pcall(function()
			return isfile(file) and HttpService:JSONDecode(readfile(file)) or nil
		end)
		if ok and type(data) == "table" then
			Lists.favorites = tracksOf(data.favorites)
			for _, p in ipairs(type(data.playlists) == "table" and data.playlists or {}) do
				if type(p) == "table" and type(p.name) == "string" then
					table.insert(Lists.playlists, { id = tostring(p.id), name = p.name, tracks = tracksOf(p.tracks) })
				end
			end
		elseif not ok then
			-- keep the unreadable file aside instead of overwriting it with empty lists
			pcall(function()
				writefile(file .. ".bak", readfile(file))
			end)
		end
	end

	function Lists.isFav(id)
		return indexOf(Lists.favorites, id) ~= nil
	end

	function Lists.toggleFav(track)
		local i = indexOf(Lists.favorites, track.id)
		if i then
			table.remove(Lists.favorites, i)
		else
			table.insert(Lists.favorites, 1, copy(track))
		end
		changed()
	end

	function Lists.get(id)
		for i, p in ipairs(Lists.playlists) do
			if p.id == id then
				return p, i
			end
		end
		return nil
	end

	function Lists.create(name, tracks)
		name = tostring(name or ""):match("^%s*(.-)%s*$")
		if name == "" then
			App.notify(T("Type a name for the playlist.", "Liste için bir isim yaz."), "warn")
			return nil
		end
		if utf8.len(name) and utf8.len(name) > 40 then
			name = name:sub(1, utf8.offset(name, 41) - 1)
		end
		local p = { id = HttpService:GenerateGUID(false), name = name, tracks = tracksOf(tracks) }
		table.insert(Lists.playlists, p)
		changed()
		return p
	end

	function Lists.add(pid, track)
		local p = Lists.get(pid)
		if not p then
			return
		end
		if indexOf(p.tracks, track.id) then
			App.notify(T("Already in this playlist.", "Bu listede zaten var."), "info")
			return
		end
		table.insert(p.tracks, copy(track))
		changed()
		App.notify(T("Added to: ", "Listeye eklendi: ") .. p.name, "ok")
	end

	function Lists.removeFrom(pid, id)
		local p = Lists.get(pid)
		local i = p and indexOf(p.tracks, id)
		if i then
			table.remove(p.tracks, i)
			changed()
		end
	end

	function Lists.delete(pid)
		local _, i = Lists.get(pid)
		if i then
			table.remove(Lists.playlists, i)
			Lists.open = nil
			changed()
		end
	end

	function Lists.playAll(tracks)
		if #tracks == 0 then
			App.notify(T("There are no songs here.", "Burada şarkı yok."), "warn")
			return
		end
		Player.clearQueue()
		for _, t in ipairs(tracks) do
			table.insert(Player.queue, copy(t))
		end
		Player.onQueue:Fire()
		Player.playIndex(Player.shuffle and math.random(1, #Player.queue) or 1)
	end

	function Lists.closePicker()
		if Lists.picker then
			Lists.picker:Destroy()
			Lists.picker = nil
		end
	end

	-- "add to playlist" window: pick one or make a new one
	function Lists.pick(track)
		Lists.closePicker()
		local shade = Make.ghost({ Name = "Picker", Size = UDim2.fromScale(1, 1), ZIndex = 40, onClick = Lists.closePicker }, Gui)
		shade.BackgroundColor3 = Color3.new(0, 0, 0)
		shade.BackgroundTransparency = 0.45
		Lists.picker = shade
		local box = Make.button({
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.45),
			Size = UDim2.fromOffset(270, 260),
			fill = "Panel",
			radius = 12,
			stroke = "Stroke",
		}, shade)
		Make.label({ Text = T("Add to playlist", "Listeye ekle"), Font = Enum.Font.GothamBold, TextSize = 13, Position = UDim2.fromOffset(12, 8), Size = UDim2.new(1, -50, 0, 20) }, box)
		Make.button({ Text = "X", Size = UDim2.fromOffset(24, 24), Position = UDim2.new(1, -32, 0, 6), radius = 12, onClick = Lists.closePicker }, box)
		local list = Make.scroll({ Position = UDim2.fromOffset(12, 38), Size = UDim2.new(1, -24, 1, -90) }, box)
		List(list, 5)
		if #Lists.playlists == 0 then
			Make.text({ Text = T("No playlists yet. Make one below.", "Henüz liste yok. Aşağıdan oluştur."), TextSize = 11, color = "Sub" }, list)
		end
		for i, p in ipairs(Lists.playlists) do
			Make.button({
				LayoutOrder = i,
				Size = UDim2.new(1, -6, 0, 30),
				Text = p.name .. "  (" .. #p.tracks .. ")",
				radius = 8,
				onClick = function()
					Lists.closePicker()
					Lists.add(p.id, track)
				end,
			}, list)
		end
		local input = Make.input({ Position = UDim2.new(0, 12, 1, -42), Size = UDim2.new(1, -94, 0, 30), PlaceholderText = T("New playlist…", "Yeni liste…"), radius = 8, stroke = "Stroke" }, box)
		Make.button({
			Text = T("Create", "Oluştur"),
			fill = "Accent",
			color = "White",
			radius = 8,
			Position = UDim2.new(1, -74, 1, -42),
			Size = UDim2.fromOffset(62, 30),
			onClick = function()
				local p = Lists.create(input.Text)
				if p then
					Lists.closePicker()
					Lists.add(p.id, track)
				end
			end,
		}, box)
	end
end

-- A song row. mode: "search" | "queue" | "library" | "fav" | "plist"
local function trackRow(parent, track, mode, order, index)
	local isCurrent = Player.track ~= nil and Player.track.id == track.id
	local row = Make.frame({
		Size = UDim2.new(1, -4, 0, 68),
		fill = "Card",
		radius = 14,
		LayoutOrder = order or 0,
	}, parent)
	local thumb = Make.frame({ Size = UDim2.fromOffset(40, 40), Position = UDim2.fromOffset(5, 5), fill = "Field", radius = 5, ClipsDescendants = true }, row)
	Make.label({ Text = "🎵", TextSize = 16, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center }, thumb)
local thumbImg = New("ImageLabel", {
Name = "Thumb",
BackgroundTransparency = 1,
Size = UDim2.fromScale(1, 1),
ScaleType = Enum.ScaleType.Crop,
Image = track.thumb or "",
}, thumb)
if track.thumbUrl then
Img.load(thumbImg, track.thumbUrl)
end

	if isCurrent then
		Neon.border(row, 2)
	end
	local tap = Make.ghost({ Size = UDim2.fromScale(1, 1), ZIndex = 3, onClick = function()
		if mode == "queue" then
			Player.playIndex(index)
		else
			Player.playTrack(track)
		end
	end }, thumb)
	tap.Text = ""
	local function play()
		return { "play", function() Player.playTrack(track) end }
	end
	local plus = { "plus", function() Player.enqueue(track) end }
	local fav = { "fav", function() Lists.toggleFav(track) end }
	local add = { "list", function() Lists.pick(track) end }
	local buttons
	if mode == "search" then
		buttons = { play(), plus, fav, add, { "dl", function() Downloads.start(track) end } }
	elseif mode == "queue" then
		buttons = {
			{ "play", function() Player.playIndex(index) end },
			{ "cross", function() Player.removeAt(index) end },
		}
	elseif mode == "fav" then
		buttons = { play(), plus, fav, add }
	elseif mode == "plist" then
		buttons = { play(), plus, fav, { "cross", function() Lists.removeFrom(Lists.open, track.id) end } }
	else
		buttons = { play(), plus, fav, add, { "cross", function() Downloads.remove(track.id) end } }
	end
	local btnW = #buttons * 30
	local holder = Make.frame({
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -4, 1, -3),
		Size = UDim2.fromOffset(btnW, 24),
	}, row)
	List(holder, 4, Enum.FillDirection.Horizontal)
	for i, b in ipairs(buttons) do
		local kind = b[1]
		local btn = Make.button({
			LayoutOrder = i,
			Size = UDim2.fromOffset(26, 26),
			fill = kind == "play" and "Accent" or "Field",
			radius = 13,
			onClick = b[2],
		}, holder)
		if kind ~= "play" then
			btn.BackgroundTransparency = 1
		end
		if kind == "play" then
			Icons.play(btn, 11, "White")
		elseif kind == "plus" then
			Icons.plus(btn, 10, "Text")
		elseif kind == "cross" then
			Icons.cross(btn, 8, "Sub")
		elseif kind == "fav" then
			btn.Text = Lists.isFav(track.id) and "❤️" or "🤍"
			btn.TextSize = 13
		elseif kind == "list" then
			btn.Text = "📃"
			btn.TextSize = 13
		elseif kind == "share" then
			btn.Text = "📤"
			btn.TextSize = 13
		else
			btn.Text = "📥"
			btn.TextSize = 13
		end
	end
	local textW = -56
	Make.label({
		Text = tostring(track.title or "?"),
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		Position = UDim2.fromOffset(52, 6),
		Size = UDim2.new(1, textW, 0, 16),
	}, row)
	local sub = tostring(track.artist or "")
	if tonumber(track.duration) and track.duration > 0 then
		sub = sub .. (sub ~= "" and "  ·  " or "") .. fmtTime(track.duration)
	end
	Make.label({
		Text = sub,
		TextSize = 11,
		color = "Sub",
		Position = UDim2.fromOffset(52, 23),
		Size = UDim2.new(1, textW, 0, 14),
	}, row)
	return row
end

local function onSignal(sig, fn)
	UIJ:add(sig:Connect(fn))
end

-- ─── PAGE: SEARCH ───
App.pages.search = function(root)
	pageHeader(root, "Search: YouTube", "Song, artist, link or Roblox ID")
	local bar = Make.frame({ Size = UDim2.new(1, 0, 0, 34), Position = UDim2.fromOffset(0, 44) }, root)
	local input = Make.input({
		Size = UDim2.new(1, -90, 1, 0),
		PlaceholderText = T("Song, artist or link…", "Şarkı, sanatçı veya bağlantı…"),
		Text = Search.query,
		radius = 8,
		stroke = "Stroke",
	}, bar)
	local function go()
		Search.run(input.Text)
	end
	Make.button({
		Size = UDim2.fromOffset(82, 34),
		Position = UDim2.new(1, -82, 0, 0),
		fill = "Accent",
		color = "White",
		Text = T("Search", "Ara"),
		radius = 8,
		onClick = go,
	}, bar)
	input.FocusLost:Connect(function(enter)
		if enter then
			go()
		end
	end)

	local panel = Make.frame({ Size = UDim2.new(1, 0, 0, 104), Position = UDim2.fromOffset(0, 84), fill = "Panel", radius = 8, Visible = false, ZIndex = 5 }, root)
	local rows
	local function fill()
		if rows then
			rows:Destroy()
		end
		rows = Make.frame({ Size = UDim2.new(1, 0, 0, 64) }, panel)
		List(rows, 6)
		Widgets.chips(rows, { { "relevance", "Relevance" }, { "view", "Most viewed" } }, Search.order, function(id)
			Search.order = id
		end).LayoutOrder = 1
		Widgets.chips(rows, { { "any", "Any length" }, { "short", "Short" }, { "medium", "Medium" }, { "long", "Long" } }, Search.duration, function(id)
			Search.duration = id
		end).LayoutOrder = 2
	end
	fill()
	Make.button({ Text = "Apply filters", TextSize = 11, Size = UDim2.new(0.5, -4, 0, 28), Position = UDim2.fromOffset(0, 70), fill = "Accent", color = "White", radius = 7, onClick = function()
		panel.Visible = false
		Search.refilter()
	end }, panel)
	Make.button({ Text = "Remove filters", TextSize = 11, Size = UDim2.new(0.5, -4, 0, 28), Position = UDim2.new(0.5, 4, 0, 70), fill = "Field", radius = 7, onClick = function()
		Search.order, Search.duration = "relevance", "any"
		fill()
		panel.Visible = false
		Search.refilter()
	end }, panel)
	Make.button({ Text = "⚙", Size = UDim2.fromOffset(32, 30), AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), radius = 7, fill = "Field", onClick = function()
		panel.Visible = not panel.Visible
	end }, root)

	local list = Make.scroll({ Size = UDim2.new(1, 0, 1, -86), Position = UDim2.fromOffset(0, 86) }, root)
	List(list, 6)
	Pad(list, 0, 0, 6, 8)

	local function render()
		clear(list)
		if Search.status == "loading" then
			emptyState(list, "⏳", T("Searching…", "Aranıyor…"), "")
		elseif Search.status == "error" then
emptyState(list, "⚠", T("Search failed", "Arama başarısız"), Search.errorText or T("Check your connection and try again.", "Bağlantını kontrol edip tekrar dene."))
		elseif #Search.results == 0 then
			if Search.status == "empty" then
				emptyState(list, "🔍", T("No results", "Sonuç yok"), T("Try different words.", "Başka kelimeler dene."))
			else
if #Store.data.recent == 0 and #Lists.favorites == 0 then
emptyState(list, "🎧", "What do you want to hear?", "Search above and your songs will show up here.")
else
Make.label({ Text = "Hi " .. lp.DisplayName .. " 👋", Font = Enum.Font.GothamBlack, TextSize = 15, Size = UDim2.new(1, 0, 0, 22), LayoutOrder = 1 }, list)
end
local history = Store.data.searchHistory
if type(history) == "table" and #history > 0 then
local wrap = Make.frame({ Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 50 }, list)
New("UIListLayout", {
FillDirection = Enum.FillDirection.Horizontal,
Wraps = true,
Padding = UDim.new(0, 6),
SortOrder = Enum.SortOrder.LayoutOrder,
HorizontalAlignment = Enum.HorizontalAlignment.Center,
}, wrap)
for i, q in ipairs(history) do
local chip = Make.button({
Text = tostring(q),
TextSize = 11,
radius = 13,
stroke = "Stroke",
Size = UDim2.fromOffset(0, 26),
AutomaticSize = Enum.AutomaticSize.X,
LayoutOrder = i,
onClick = function()
input.Text = q
Search.run(q)
end,
}, wrap)
Pad(chip, 12, 0, 12, 0)
end
end
				local order = 60
				for _, section in ipairs({ { "Recently played", Store.data.recent }, { "Favorites", Lists.favorites } }) do
					local tracks = section[2]
					if #tracks > 0 then
						Make.label({ Text = section[1], Font = Enum.Font.GothamBold, TextSize = 13, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = order }, list)
						for i = 1, math.min(#tracks, 5) do
							trackRow(list, tracks[i], "search", order + i)
						end
						order += 10
					end
				end
			end
		else
			for i, tr in ipairs(Search.results) do
				trackRow(list, tr, "search", i)
			end
		end
	end
	render()
	onSignal(Search.onResults, render)
	onSignal(Lists.onChange, render)
	onSignal(Player.onTrack, function()
		if #Search.results == 0 and Search.status ~= "loading" then
			render()
		end
	end)
end

-- ─── PAGE: PLAYER ───
App.pages.player = function(root)
	local cur = Make.label({ Text = "0:00", TextSize = 12, Font = Enum.Font.GothamBold, Size = UDim2.fromOffset(60, 20) }, root)
	local len = Make.label({ Text = "0:00", TextSize = 12, Font = Enum.Font.GothamBold, AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.fromOffset(60, 20), TextXAlignment = Enum.TextXAlignment.Right }, root)
	local rep = Make.button({ Size = UDim2.fromOffset(72, 22), Position = UDim2.new(0.5, -50, 0, 0), TextSize = 10, radius = 11, fill = "Field" }, root)
	Make.button({ Text = "▣", Size = UDim2.fromOffset(26, 22), Position = UDim2.new(0.5, 28, 0, 0), radius = 11, fill = "Field", onClick = function()
		App.setVisible(false)
	end }, root)

	local card = Make.frame({ Position = UDim2.fromOffset(0, 26), Size = UDim2.new(1, 0, 1, -154), fill = "Card", radius = 8, ClipsDescendants = true }, root)
	Neon.border(card, 2)
	Make.label({ Text = "▶ NovaTunes", Font = Enum.Font.GothamBlack, TextSize = 15, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center }, card)
	local cover = New("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop }, card)

	local seekWrap = Make.frame({ Position = UDim2.new(0, 6, 1, -124), Size = UDim2.new(1, -12, 0, 18) }, root)
	local seek = Widgets.slider(seekWrap, { min = 0, max = 1, value = 0, onChange = function(v, final)
		if final then
			Player.seek(v)
		end
	end })

	local info = Make.frame({ Position = UDim2.new(0, 0, 1, -102), Size = UDim2.new(1, 0, 0, 50), fill = "Card", radius = 8 }, root)
	local thumb = New("ImageLabel", { Size = UDim2.fromOffset(40, 40), Position = UDim2.fromOffset(6, 5), BackgroundColor3 = Theme.Field, BorderSizePixel = 0, ScaleType = Enum.ScaleType.Crop }, info)
	Corner(thumb, 20)
	local title = Make.label({ Font = Enum.Font.GothamBold, TextSize = 12, Position = UDim2.fromOffset(52, 9), Size = UDim2.new(1, -104, 0, 16), TextXAlignment = Enum.TextXAlignment.Center }, info)
	local artist = Make.label({ TextSize = 10, color = "Sub", Position = UDim2.fromOffset(52, 27), Size = UDim2.new(1, -104, 0, 14), TextXAlignment = Enum.TextXAlignment.Center }, info)
	local disc = Make.frame({ Size = UDim2.fromOffset(40, 40), Position = UDim2.new(1, -46, 0, 5), fill = "Field", radius = 20 }, info)
	Make.frame({ Size = UDim2.fromOffset(14, 14), Position = UDim2.fromOffset(13, 13), fill = "Accent", radius = 7 }, disc)
	Make.frame({ Size = UDim2.fromOffset(12, 2), Position = UDim2.fromOffset(22, 7), fill = "Sub", radius = 1 }, disc)
	local spin
	spin = RunService.RenderStepped:Connect(function(dt)
		if not disc.Parent then
			spin:Disconnect()
		elseif App.visible and Player.playing then
			disc.Rotation = (disc.Rotation + dt * 90) % 360
		end
	end)

	local row = Make.frame({ Position = UDim2.new(0, 0, 1, -48), Size = UDim2.new(1, 0, 0, 48), fill = "Card", radius = 8 }, root)
	Neon.border(row, 2)
	List(row, 10, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Center).VerticalAlignment = Enum.VerticalAlignment.Center
	local function round(order, text, click)
		return Make.button({ LayoutOrder = order, Size = UDim2.fromOffset(40, 40), Text = text or "", TextSize = 12, fill = "Accent", color = "White", radius = 20, onClick = click }, row)
	end
	local function jump(sec)
		if Player.length > 0 then
			Player.seek(clamp((Player.position + sec) / Player.length, 0, 1))
		end
	end
	Icons.prev(round(1, nil, Player.prev), 16, "White")
	round(2, "-10", function() jump(-10) end)
	local play = round(3, nil, Player.togglePlay)
	local playIcon = Icons.play(play, 16, "White")
	local pauseIcon = Icons.pause(play, 16, "White")
	round(4, "+10", function() jump(10) end)
	Icons.next(round(5, nil, function() Player.next(false) end), 16, "White")

	local function renderRepeat()
		rep.Text = "Repeat: " .. tostring(Store.data.repeatMode)
	end
	rep.Activated:Connect(function()
		Player.cycleRepeat()
		renderRepeat()
	end)
	local function renderState()
		playIcon.Visible = not Player.playing
		pauseIcon.Visible = Player.playing
	end
	local function renderTime()
		cur.Text = fmtTime(Player.position)
		len.Text = fmtTime(Player.length)
		seek.set(Player.length > 0 and Player.position / Player.length or 0)
	end
	local function renderTrack()
		local t = Player.track
		title.Text = t and tostring(t.title or "?") or "Hey you!"
		artist.Text = t and ("By " .. tostring(t.artist or "?")) or "Play a song for me"
		cover.Image, thumb.Image = "", ""
		if t and t.thumbUrl then
			Img.load(cover, t.thumbUrl)
			Img.load(thumb, t.thumbUrl)
		end
		renderTime()
	end
	renderRepeat()
	renderState()
	renderTrack()
	onSignal(Player.onTrack, renderTrack)
	onSignal(Player.onState, renderState)
	onSignal(Player.onProgress, renderTime)
end

-- ─── PAGE: DOWNLOADS ───
App.pages.library = function(root)
	pageHeader(root, T("Downloads", "İndirilenler"), T("Saved songs you can play offline", "Çevrimdışı çalabileceğin kayıtlı şarkılar"))
	local list = Make.scroll({ Size = UDim2.new(1, 0, 1, -44), Position = UDim2.fromOffset(0, 44) }, root)
	List(list, 6)
	Pad(list, 0, 0, 6, 8)
	local function render()
		clear(list)
		local busy = 0
		for _, job in pairs(Downloads.active) do
			busy += 1
			local row = Make.frame({ Size = UDim2.new(1, 0, 0, 30), fill = "Card", radius = 8, stroke = "Accent", LayoutOrder = busy - 100 }, list)
			Make.label({
				Text = string.format("⏳ %d%%  ·  %s", math.floor(job.progress * 100), tostring(job.title or "?")),
				TextSize = 11,
				Position = UDim2.fromOffset(10, 0),
				Size = UDim2.new(1, -20, 1, 0),
			}, row)
		end
		if #Downloads.items == 0 and busy == 0 then
			emptyState(list, "📥", T("Nothing saved yet", "Henüz bir şey kaydedilmedi"), T("Use the download button on a song to keep it.", "Bir şarkıdaki indir düğmesiyle kaydet."))
		else
			for i, tr in ipairs(Downloads.items) do
				trackRow(list, tr, "library", i)
			end
		end
	end
	render()
	onSignal(Downloads.onChange, render)
	onSignal(Lists.onChange, render)
end

-- ─── PAGE: PLAYLISTS ───
App.pages.lists = function(root)
	pageHeader(root, T("My Music", "Listelerim"), T("Favorites and your playlists", "Favorilerin ve çalma listelerin"))
	local tabs = Make.frame({ Size = UDim2.new(1, 0, 0, 28), Position = UDim2.fromOffset(0, 42) }, root)
	local list = Make.scroll({ Size = UDim2.new(1, 0, 1, -78), Position = UDim2.fromOffset(0, 78) }, root)
	List(list, 6)
	Pad(list, 0, 0, 6, 8)
	local render
	Widgets.chips(tabs, {
		{ "fav", T("Favorites", "Favoriler") },
		{ "lists", T("Playlists", "Çalma listeleri") },
	}, Lists.view, function(id)
		Lists.view, Lists.open = id, nil
		render()
	end)

	local function bar(order)
		local f = Make.frame({ Size = UDim2.new(1, 0, 0, 30), LayoutOrder = order }, list)
		List(f, 6, Enum.FillDirection.Horizontal)
		return f
	end
	local function barButton(parent, order, text, width, onClick)
		return Make.button({ LayoutOrder = order, Size = UDim2.fromOffset(width, 30), Text = text, TextSize = 11, radius = 8, onClick = onClick }, parent)
	end
	local function rows(tracks, mode)
		for i, t in ipairs(tracks) do
			trackRow(list, t, mode, i + 1)
		end
	end

	render = function()
		clear(list)
		local open = Lists.view == "lists" and Lists.open and Lists.get(Lists.open)
		if Lists.view == "fav" then
			if #Lists.favorites == 0 then
				emptyState(list, "🤍", T("No favorites yet", "Henüz favorin yok"), T("Tap the heart on a song.", "Bir şarkıdaki kalbe dokun."))
				return
			end
			barButton(bar(1), 1, T("Play all", "Hepsini çal"), 100, function()
				Lists.playAll(Lists.favorites)
			end)
			rows(Lists.favorites, "fav")
		elseif open then
			local top = bar(1)
			barButton(top, 1, T("Back", "Geri"), 56, function()
				Lists.open = nil
				render()
			end)
			barButton(top, 2, T("Play all", "Hepsini çal"), 100, function()
				Lists.playAll(open.tracks)
			end)
			local armed = false
			local del
			del = barButton(top, 3, T("Delete list", "Listeyi sil"), 100, function()
				if armed then
					Lists.delete(open.id)
				else
					armed = true
					del.Text = T("Sure?", "Emin misin?")
				end
			end)
			Make.label({ Text = open.name, Font = Enum.Font.GothamBold, TextSize = 13, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = 2 }, list)
			for i, t in ipairs(open.tracks) do
				trackRow(list, t, "plist", i + 2)
			end
			if #open.tracks == 0 then
				emptyState(list, "📃", T("This list is empty", "Bu liste boş"), T("Add songs with the list button.", "Şarkıları liste düğmesiyle ekle.")).LayoutOrder = 3
			end
		else
			local top = bar(1)
			local input = Make.input({ LayoutOrder = 1, Size = UDim2.new(1, -196, 0, 30), PlaceholderText = T("New playlist name…", "Yeni liste adı…"), radius = 8, stroke = "Stroke" }, top)
			barButton(top, 2, T("Create", "Oluştur"), 70, function()
				Lists.create(input.Text)
			end)
			barButton(top, 3, T("Save queue", "Sırayı kaydet"), 110, function()
				if #Player.queue == 0 then
					App.notify(T("The queue is empty.", "Sıra boş."), "warn")
				else
					Lists.create(input.Text, Player.queue)
				end
			end)
			for i, p in ipairs(Lists.playlists) do
				Make.button({
					LayoutOrder = i + 1,
					Size = UDim2.new(1, 0, 0, 40),
					Text = "📃  " .. p.name .. "  ·  " .. #p.tracks,
					radius = 8,
					stroke = "Stroke",
					onClick = function()
						Lists.open = p.id
						render()
					end,
				}, list)
			end
		end
	end
	render()
	onSignal(Lists.onChange, render)
end

-- ─── PAGE: CHAT ───
local STATUS_TEXT = {
	offline = { "Dim", function() return T("Offline", "Çevrimdışı") end },
	connecting = { "Warn", function() return T("Connecting…", "Bağlanıyor…") end },
	online = { "Ok", function() return T("Online", "Çevrimiçi") end },
}

local function nameColor(msg)
	local seed = tonumber(msg.userId) or 0
	if seed == 0 then
		for i = 1, #tostring(msg.name or "") do
			seed = (seed * 31 + string.byte(tostring(msg.name), i)) % 100000
		end
	end
	return Color3.fromHSV((seed * 37 % 360) / 360, 0.5, 1)
end

-- The server only sends the sender's Roblox user id reliably; name and picture are looked up from it
local profiles = {}
local translations = {}

local function translate(text, callback) -- callback(text or nil)
	if translations[text] then
		return callback(translations[text])
	end
	task.spawn(function()
		local target = Store.data.lang == "tr" and "tr" or "en"
		local ok, body = pcall(Env.get, "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=" .. target .. "&dt=t&q=" .. Net.enc(text))
		local d = ok and Net.decode(body)
		local out
		if type(d) == "table" and type(d[1]) == "table" and d[3] ~= target then
			local parts = {}
			for _, seg in ipairs(d[1]) do
				parts[#parts + 1] = tostring(seg[1] or "")
			end
			out = table.concat(parts)
			translations[text] = out
		end
		callback(out)
	end)
end
local EMOJIS = { "👍", "❤️", "😂", "🔥", "👎", "🤡", "💀" }

local function lookupProfile(userId) -- yields
	local p = profiles[userId]
	if p and (p.name or p.busy) then
		while p.busy do
			task.wait(0.2)
		end
		return p
	end
	p = { busy = true }
	profiles[userId] = p
	local players = game:GetService("Players")
	pcall(function()
		local data = HttpService:JSONDecode(game:HttpGet("https://users.roblox.com/v1/users/" .. userId))
		p.name, p.display = data.name, data.displayName
	end)
	if not p.name then
		pcall(function()
			local player = players:GetPlayerByUserId(userId)
			if player then
				p.name, p.display = player.Name, player.DisplayName
			else
				p.name = players:GetNameFromUserIdAsync(userId)
			end
		end)
	end
	pcall(function()
		p.image = players:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
	end)
	p.busy = false
	return p
end

local function showProfile(msg, avatar, nameLabel)
	task.spawn(function()
		local p = lookupProfile(msg.userId)
		if p.name then
			msg.name = (p.display and p.display ~= p.name) and (p.display .. " (@" .. p.name .. ")") or p.name
			nameLabel.Text = msg.name
		end
		if p.image then
			avatar.Image = p.image
		end
	end)
end

App.pages.chat = function(root)
	local gifPanel
	
	local pill = Make.frame({
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, 0, 0, 0),
		Size = UDim2.fromOffset(0, 24),
		AutomaticSize = Enum.AutomaticSize.X,
		fill = "Card",
		radius = 12,
		stroke = "Stroke",
		Visible = false,
	}, root)
	Pad(pill, 10, 0, 12, 0)
	List(pill, 6, Enum.FillDirection.Horizontal).VerticalAlignment = Enum.VerticalAlignment.Center
	local dot = Make.frame({ Size = UDim2.fromOffset(8, 8), fill = "Dim", radius = 4, LayoutOrder = 1 }, pill)
	local pillText = Make.label({ TextSize = 11, color = "Sub", Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = 2, TextTruncate = Enum.TextTruncate.None }, pill)

	local scroll = Make.scroll({ Position = UDim2.fromOffset(0, 32), Size = UDim2.new(1, 0, 1, -78) }, root)
	List(scroll, 8)
	Make.button({ Text = "˅", TextSize = 16, Size = UDim2.fromOffset(30, 30), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -8, 1, -44), radius = 15, fill = "Field", stroke = "Stroke", ZIndex = 4, onClick = function()
		scroll.CanvasPosition = Vector2.new(0, 1e6)
	end }, root)
	Pad(scroll, 0, 0, 6, 4)

	local bottom = Make.frame({ AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 38) }, root)
	local replyBar = Make.frame({ Size = UDim2.new(1, 0, 0, 22), fill = "Card", radius = 6, Visible = false }, bottom)
	local replyText = Make.label({ TextSize = 11, color = "Sub", Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -34, 1, 0) }, replyBar)
	Make.ghost({
		Size = UDim2.fromOffset(22, 22),
		Position = UDim2.new(1, -22, 0, 0),
		onClick = function()
			Chat.setReply(nil)
		end,
	}, replyBar)
	Icons.cross(replyBar:FindFirstChildOfClass("TextButton"), 7, "Sub")
	local gifBar = Make.frame({ Size = UDim2.new(1, 0, 0, 22), fill = "Card", radius = 6, Visible = false }, bottom)
	Make.label({ Text = T("GIF attached", "GIF eklendi"), TextSize = 11, color = "Accent", Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -34, 1, 0) }, gifBar)
	Make.ghost({
		Size = UDim2.fromOffset(22, 22),
		Position = UDim2.new(1, -22, 0, 0),
		onClick = function()
			Chat.setGif(nil)
		end,
	}, gifBar)
	Icons.cross(gifBar:FindFirstChildOfClass("TextButton"), 7, "Sub")

	local composer = Make.frame({ AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 36) }, bottom)
	local box = Make.input({
		Size = UDim2.new(1, -118, 1, 0),
		PlaceholderText = T("Write a message…", "Bir mesaj yaz…"),
		radius = 8,
		stroke = "Stroke",
		ClearTextOnFocus = false,
	}, composer)
	Make.button({
		Size = UDim2.fromOffset(44, 36),
		Position = UDim2.new(1, -108, 0, 0),
		Text = "GIF",
		color = "Accent",
		radius = 8,
		stroke = "Accent",
		onClick = function()
			if gifPanel then
				gifPanel.Visible = not gifPanel.Visible
				return
			end
			gifPanel = Make.frame({ Size = UDim2.new(1, 0, 1, -44), fill = "Panel", radius = 14, ZIndex = 5 }, root)
			Neon.border(gifPanel, 2)
			local inner = Make.frame({ Size = UDim2.new(1, -16, 1, -12), Position = UDim2.fromOffset(8, 6) }, gifPanel)
			App.gifPicker(inner)
			Make.button({ Text = "X", ZIndex = 6, Size = UDim2.fromOffset(26, 26), Position = UDim2.new(1, -26, 0, 0), radius = 13, onClick = function()
				gifPanel.Visible = false
			end }, inner)
			App.closeGifPicker = function()
				gifPanel.Visible = false
			end
		end,
	}, composer)
	local function send()
		if Chat.send(box.Text) then
			box.Text = ""
		end
	end
	Make.button({
		Size = UDim2.fromOffset(58, 36),
		Position = UDim2.new(1, -58, 0, 0),
		Text = "➤",
		fill = "Accent",
		color = "White",
		radius = 8,
		onClick = send,
	}, composer)
	box.FocusLost:Connect(function(enter)
		if enter then
			send()
		end
	end)

	local function layoutComposer()
		local y = 0
		local extra = 0
		replyBar.Visible = Chat.replyTo ~= nil
		gifBar.Visible = Chat.pendingGif ~= nil
		if Chat.replyTo then
			replyText.Text = T("Replying to ", "Yanıt: ") .. tostring(Chat.replyTo.name or "?") .. ": " .. tostring(Chat.replyTo.text or "")
			replyBar.Position = UDim2.fromOffset(0, y)
			y += 26
			extra += 26
		end
		if Chat.pendingGif then
			gifBar.Position = UDim2.fromOffset(0, y)
			extra += 26
		end
		bottom.Size = UDim2.new(1, 0, 0, 38 + extra)
		scroll.Size = UDim2.new(1, 0, 1, -(78 + extra))
	end

	local function renderStatus()
		local info = STATUS_TEXT[Chat.status] or STATUS_TEXT.offline
		Theme.bind(dot, "BackgroundColor3", info[1])
		local txt = info[2]()
		if Chat.status == "online" and Chat.online then
			txt = txt .. "  ·  " .. tostring(Chat.online)
		end
		pillText.Text = txt
	end

	local function stickBottom()
		task.defer(function()
			if scroll.Parent then
				scroll.CanvasPosition = Vector2.new(0, math.max(0, scroll.AbsoluteCanvasSize.Y))
			end
		end)
	end

local order = 0
local rows = {}
local function renderMessage(msg)
order += 1
		if msg.system then
			Make.text({
				Text = tostring(msg.text),
				TextSize = 11,
				color = "Dim",
				TextXAlignment = Enum.TextXAlignment.Center,
				LayoutOrder = order,
			}, scroll)
			return
		end
local row = Make.frame({ Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = order }, scroll)
if msg.id then
rows[msg.id] = row
end
local avatar = New("ImageLabel", {
			Size = UDim2.fromOffset(28, 28),
			BackgroundColor3 = Theme.Field,
			Image = msg.userId and string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48", msg.userId) or "",
		}, row)
		Corner(avatar, 14)
		local col = Make.frame({ Position = UDim2.fromOffset(36, 0), Size = UDim2.new(1, -36, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }, row)
		List(col, 2)
		local head = Make.frame({ Size = UDim2.new(1, 0, 0, 14), LayoutOrder = 1 }, col)
		local info = Make.frame({ Size = UDim2.fromOffset(0, 14), AutomaticSize = Enum.AutomaticSize.X }, head)
		List(info, 6, Enum.FillDirection.Horizontal)
		local nm = Make.label({
			Text = tostring(msg.name or "?"),
			Font = Enum.Font.GothamBold,
			TextSize = 12,
			Size = UDim2.fromOffset(0, 14),
			AutomaticSize = Enum.AutomaticSize.X,
			TextTruncate = Enum.TextTruncate.None,
			LayoutOrder = 1,
		}, info)
		nm.TextColor3 = nameColor(msg)
		if msg.userId then
			showProfile(msg, avatar, nm)
		end
if msg.rank and msg.rank ~= "" then
Make.label({
Text = "[" .. tostring(msg.rank) .. "]",
TextSize = 10,
color = "Accent",
Size = UDim2.fromOffset(0, 14),
AutomaticSize = Enum.AutomaticSize.X,
TextTruncate = Enum.TextTruncate.None,
LayoutOrder = 2,
}, info)
end
if Store.data.chatTimestamps then
Make.label({
Text = os.date("%H:%M", msg.time),
TextSize = 10,
color = "Dim",
Size = UDim2.fromOffset(0, 14),
AutomaticSize = Enum.AutomaticSize.X,
TextTruncate = Enum.TextTruncate.None,
LayoutOrder = 3,
}, info)
end
		Make.ghost({
			Size = UDim2.fromOffset(20, 14),
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -26, 0, 0),
			Text = "←",
			TextSize = 10,
			Font = Enum.Font.GothamMedium,
			TextColor3 = Theme.Dim,
			TextXAlignment = Enum.TextXAlignment.Right,
			onClick = function()
				Chat.setReply(msg)
			end,
		}, head)
		Make.ghost({
			Size = UDim2.fromOffset(20, 14),
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -48, 0, 0),
			Text = "C",
			TextSize = 12,
			Font = Enum.Font.GothamBold,
			TextColor3 = Theme.Accent,
			onClick = function()
				local text = msg.text
				if not text or text == "" then
					local song = msg.track and Chat.sharedTrack(msg.track)
					local gif = msg.gif
					text = song and ("https://youtu.be/" .. song.id) or (type(gif) == "table" and gif.url or gif) or ""
				end
				local clip = setclipboard or toclipboard
				local ok = clip and text ~= "" and pcall(clip, tostring(text))
				App.notify(ok and "Copied message" or "Could not copy.", ok and "ok" or "warn")
			end,
		}, head)
		if msg.replyTo then
			Make.label({
				Text = "│ " .. tostring(msg.replyTo.name or "?") .. ": " .. tostring(msg.replyTo.text or ""),
				TextSize = 10,
				color = "Dim",
				Size = UDim2.new(1, 0, 0, 12),
				LayoutOrder = 2,
			}, col)
		end
		if msg.userId and msg.userId ~= lp.UserId then
			Make.ghost({
				Size = UDim2.fromOffset(20, 14),
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -4, 0, 0),
				Text = "B",
				TextSize = 10,
				Font = Enum.Font.GothamMedium,
				TextColor3 = Theme.Dim,
				TextXAlignment = Enum.TextXAlignment.Right,
				onClick = function()
					local list = Store.data.blocked
					list[tostring(msg.userId)] = true
					Store.set("blocked", list)
					for _, m in ipairs(Chat.messages) do
						if m.userId == msg.userId and m.id and rows[m.id] then
							rows[m.id]:Destroy()
						end
					end
					App.notify(T("User blocked. Unblock in Private Chats > Blocked.", "Kullanıcı engellendi. Ayarlar > Sohbet'ten engelleri kaldırabilirsin."), "ok")
				end,
			}, head)
		end
		local shared = msg.track and Chat.sharedTrack(msg.track)
		if shared then
			local mid = msg.id and tostring(msg.id)
			local card = Make.frame({ Size = UDim2.fromOffset(205, 78), fill = "Card", radius = 6, stroke = "Stroke", LayoutOrder = 3 }, col)
			Make.label({ Text = T("SHARED SONG", "PAYLAŞILAN ŞARKI"), Font = Enum.Font.GothamBold, TextSize = 9, color = "Accent", Position = UDim2.fromOffset(9, 4), Size = UDim2.new(1, -18, 0, 12) }, card)
			local cover = New("ImageLabel", { Size = UDim2.fromOffset(34, 34), Position = UDim2.fromOffset(9, 20), BackgroundColor3 = Theme.Field, ScaleType = Enum.ScaleType.Crop }, card)
			Corner(cover, 5)
			if shared.thumbUrl then
				Img.load(cover, shared.thumbUrl)
			end
			Make.label({ Text = shared.title, Font = Enum.Font.GothamBold, TextSize = 12, Position = UDim2.fromOffset(50, 19), Size = UDim2.new(1, -58, 0, 16) }, card)
			Make.label({ Text = shared.artist, TextSize = 10, color = "Sub", Position = UDim2.fromOffset(50, 36), Size = UDim2.new(1, -58, 0, 14) }, card)
			Make.button({ Size = UDim2.fromOffset(84, 20), Position = UDim2.fromOffset(9, 55), Text = "▶  " .. T("Listen", "Dinle"), TextSize = 11, fill = "Accent", radius = 5, onClick = function()
				if mid then
					Chat.listen(mid)
				end
				Player.playTrack(shared)
			end }, card)
			Make.button({ Size = UDim2.fromOffset(22, 20), Position = UDim2.fromOffset(98, 55), Text = "+", TextSize = 13, fill = "Field", radius = 5, onClick = function()
				Player.enqueue(shared)
			end }, card)
			local count = Make.label({ Text = "", TextSize = 11, color = "Sub", Position = UDim2.fromOffset(126, 55), Size = UDim2.new(1, -132, 0, 20), TextXAlignment = Enum.TextXAlignment.Right }, card)
			local function paintCount()
				local n = mid and (Chat.listens[mid] or (Chat.reactions[mid] and tonumber(Chat.reactions[mid].listens))) or 0
				count.Text = "🎧 " .. tostring(n or 0)
			end
			paintCount()
			if mid then
				onSignal(Chat.onReactions, function(changed)
					if changed == mid and count.Parent then
						paintCount()
					end
				end)
			end
		elseif msg.text and msg.text ~= "" then
			Make.text({ Text = tostring(msg.text), TextSize = 12, LayoutOrder = 3 }, col)
			local tl = Make.text({ Text = "", TextSize = 11, color = "Sub", LayoutOrder = 5, Visible = false }, col)
			local function doTranslate()
				translate(tostring(msg.text), function(out)
					if tl.Parent and out then
						tl.Text = "🌐 " .. out
						tl.Visible = true
					end
				end)
			end
			Make.ghost({
				Size = UDim2.fromOffset(20, 14),
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -72, 0, 0),
				Text = "🌐",
				TextSize = 10,
				Font = Enum.Font.GothamMedium,
				TextColor3 = Theme.Dim,
				TextXAlignment = Enum.TextXAlignment.Right,
				onClick = doTranslate,
			}, head)
			if Store.data.autoTranslate then
				doTranslate()
			end
		end
		if msg.id and tostring(msg.id):match("^[1-9]%d*$") then
			local mid = tostring(msg.id)
			local react = Make.frame({ Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 6 }, col)
			List(react, 4, Enum.FillDirection.Horizontal)
			local picker = false
			local function paint()
				clear(react)
				local byEmoji = {}
				local state = Chat.reactions[mid]
				for _, item in ipairs(state and state.items or {}) do
					byEmoji[item.emoji] = item
				end
				for i, e in ipairs(EMOJIS) do
					local item = byEmoji[e]
					if item and (tonumber(item.count) or 0) > 0 then
						Make.button({ LayoutOrder = i, Size = UDim2.fromOffset(44, 20), Text = e .. " " .. item.count, TextSize = 11, radius = 5, fill = item.mine and "Accent" or "Field", onClick = function()
							Chat.react(mid, e)
						end }, react)
					end
				end
				Make.button({ LayoutOrder = 20, Size = UDim2.fromOffset(24, 20), Text = picker and "×" or "☺", TextSize = 11, radius = 5, fill = "Field", onClick = function()
					picker = not picker
					paint()
				end }, react)
				if picker then
					for i, e in ipairs(EMOJIS) do
						Make.button({ LayoutOrder = 30 + i, Size = UDim2.fromOffset(24, 20), Text = e, TextSize = 13, radius = 5, fill = "Card", onClick = function()
							picker = false
							Chat.react(mid, e)
							paint()
						end }, react)
					end
				end
			end
			paint()
			onSignal(Chat.onReactions, function(changed)
				if changed == mid and react.Parent then
					paint()
				end
			end)
			Chat.queueReactions(mid)
		end
if msg.gif and not Store.data.chatGifs then
Make.text({ Text = "GIF  " .. tostring(msg.gif.url or ""), TextSize = 11, color = "Dim", LayoutOrder = 4 }, col)
elseif msg.gif then
			local holder = Make.frame({ Size = UDim2.fromOffset(160, 110), fill = "Field", radius = 8, ClipsDescendants = true, LayoutOrder = 4 }, col)
			Make.label({ Text = "GIF", TextSize = 11, color = "Dim", Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center }, holder)
			local img = New("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit }, holder)
			if Gif.loader then
				task.spawn(Gif.loader, img, msg.gif)
			end
		end
	end

	for _, m in ipairs(Chat.messages) do
		renderMessage(m)
	end
	renderStatus()
	layoutComposer()
	stickBottom()
	onSignal(Chat.onMessage, function(msg)
		renderMessage(msg)
		stickBottom()
	end)
onSignal(Chat.onStatus, renderStatus)
onSignal(Chat.onRemove, function(id)
local r = rows[id]
if r then
r:Destroy()
rows[id] = nil
end
end)
	onSignal(Chat.onComposer, layoutComposer)
end

-- ─── PAGE: GIF ───
App.gifPicker = function(root)
	pageHeader(root, "GIF", T("Pick one and it is attached to your next chat message", "Birini seç, sonraki sohbet mesajına eklensin"))
	local bar = Make.frame({ Size = UDim2.new(1, 0, 0, 34), Position = UDim2.fromOffset(0, 44) }, root)
	local input = Make.input({
		Size = UDim2.new(1, -90, 1, 0),
		PlaceholderText = T("Search GIFs…", "GIF ara…"),
		Text = Gif.query,
		radius = 8,
		stroke = "Stroke",
	}, bar)
	local function go()
		Gif.run(input.Text, false)
	end
	Make.button({
		Size = UDim2.fromOffset(82, 34),
		Position = UDim2.new(1, -82, 0, 0),
		fill = "Accent",
		color = "White",
		Text = T("Search", "Ara"),
		radius = 8,
		onClick = go,
	}, bar)
	input.FocusLost:Connect(function(enter)
		if enter then
			go()
		end
	end)

	local grid = Make.scroll({ Size = UDim2.new(1, 0, 1, -122), Position = UDim2.fromOffset(0, 86) }, root)
	local layout = New("UIGridLayout", {
		CellSize = UDim2.fromOffset(112, 84),
		CellPadding = UDim2.fromOffset(6, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, grid)
	Pad(grid, 0, 0, 6, 6)
	local more = Make.button({
		Size = UDim2.fromOffset(110, 28),
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, 0),
		Text = T("Load more", "Daha fazla"),
		TextSize = 11,
		radius = 14,
		onClick = function()
			Gif.run(Gif.query, true)
		end,
	}, root)

	local shown = 0
	local note
	local function addCell(item, i)
		local cell = Make.button({ fill = "Field", radius = 8, stroke = "Stroke", LayoutOrder = i, Text = "" }, grid)
		Make.label({ Text = "GIF", TextSize = 11, color = "Dim", Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center }, cell)
		local img = New("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Fit }, cell)
		Corner(img, 8)
		cell.Activated:Connect(function()
			Chat.setGif(item)
			App.notify(T("GIF attached. Write a message and send.", "GIF eklendi. Mesaj yazıp gönder."), "ok")
			App.closeGifPicker()
		end)
		if Gif.loader then
			task.spawn(Gif.loader, img, item)
		end
	end
	local function render(append)
		if note then
			note:Destroy()
			note = nil
		end
		if not append then
			for _, c in ipairs(grid:GetChildren()) do
				if c:IsA("GuiObject") then
					c:Destroy()
				end
			end
			shown = 0
		end
		for i = shown + 1, #Gif.results do
			addCell(Gif.results[i], i)
		end
		shown = #Gif.results
		more.Visible = shown > 0
		if shown == 0 then
			local msg = {
				loading = { "⏳", T("Searching…", "Aranıyor…"), "" },
				empty = { "🎬", T("No GIFs found", "GIF bulunamadı"), T("Try another word.", "Başka bir kelime dene.") },
				idle = { "🎬", T("Find the perfect GIF", "Mükemmel GIF'i bul"), T("Search above to see GIFs.", "GIF görmek için yukarıdan ara.") },
				error = { "⚠", T("Search failed", "Arama başarısız"), "" },
			}
			local m = msg[Gif.status] or msg.idle
			note = emptyState(root, m[1], m[2], m[3])
			note.Position = UDim2.fromOffset(0, 90)
		end
	end
render(false)
onSignal(Gif.onResults, render)
if Gif.status == "idle" and #Gif.results == 0 and Gif.query == "" then
input.Text = "trending"
task.defer(Gif.run, "trending", false)
end
end

-- ─── WINDOW ───
local UI = { win = nil, scale = nil, fab = nil, content = nil, frames = {}, railBtns = {}, current = nil }

local TAB_H = 46
local FAB_W, FAB_H = 236, 46

local function navItems()
	return {
		{ "player", "▶", "Media Player" },
		{ "audio", "🎚", "Audio Settings" },
		{ "search", "🔍", "Add Music" },
		{ "chat", "💬", "Global Chat" },
		{ "private", "✉", "Private Chats" },
	}
end
local NAV_W, LIST_W = 140, 176

App.unread = 0
function App.renderBadge()
	local total = App.unread + (App.dmUnread or 0)
	for _, badge in ipairs({ UI.fabBadge, UI.tabBadge }) do
		badge.Visible = total > 0
		badge.Text = total > 9 and "9+" or tostring(total)
	end
end
function App.markRead()
	if App.visible and UI.current == "chat" then
		App.unread = 0
		App.renderBadge()
	end
end

local function makeBadge(parent, pos)
	local badge = New("TextLabel", { Size = UDim2.fromOffset(20, 18), AnchorPoint = Vector2.new(0.5, 0.5), Position = pos, BackgroundColor3 = Color3.fromRGB(235, 45, 65), BorderSizePixel = 0, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 11, Text = "", Visible = false, ZIndex = 40 }, parent)
	Corner(badge, 9)
	return badge
end

function App.scaleValue()
	return (Store.data.scale / 100) * (IS_MOBILE and 0.9 or 1)
end

local function winLimits()
	local vp, s = viewport(), App.scaleValue()
	return math.max(300, vp.X / s - 8), math.max(240, vp.Y / s - 8)
end

local function winSize()
	local maxW, maxH = winLimits()
	local w, h = Store.data.winW, Store.data.winH
	if w <= 0 or h <= 0 then
		w, h = 700, 340
	end
	return clamp(w, math.min(560, maxW), maxW), clamp(h, math.min(300, maxH), maxH)
end

local function clampWinPos(x, y)
	local vp = viewport()
	local s = App.scaleValue()
	local w, h = UI.win.Size.X.Offset * s, UI.win.Size.Y.Offset * s
	return clamp(x, 0, math.max(0, vp.X - w)), clamp(y, 0, math.max(0, vp.Y - h))
end

function App.applyScale()
	if not UI.win then
		return
	end
	UI.scale.Scale = App.scaleValue()
	local w, h = winSize()
	UI.win.Size = UDim2.fromOffset(w, h)
	local x, y = clampWinPos(UI.win.AbsolutePosition.X, UI.win.AbsolutePosition.Y)
	UI.win.Position = UDim2.fromOffset(x, y)
end

function App.openPage(id)
	if not UI.content or UI.current == id then
		return
	end
	local frame = UI.frames[id]
	if not frame then
		frame = Make.frame({ Name = id, Size = UDim2.fromScale(1, 1), Visible = false }, UI.content)
		Pad(frame, 8, 8, 6, 6)
		UI.frames[id] = frame
		local build = App.pages[id]
		local ok, err = pcall(build, frame)
		if not ok then
			warn("[NovaTunes] page " .. id .. ": " .. tostring(err))
			Make.text({ Text = T("This page failed to load.", "Bu sayfa yüklenemedi.") .. "\n" .. tostring(err), color = "Danger", TextSize = 11 }, frame)
		end
	end
	local prev = UI.frames[UI.current]
	UI.current = id
	Store.set("page", id)
	if prev then
		prev.Visible = false
	end
	frame.Position = UDim2.fromOffset(0, 12)
	frame.Visible = true
	tween(frame, 0.22, { Position = UDim2.fromOffset(0, 0) })
	for pid, b in pairs(UI.railBtns) do
		local on = pid == id
		Make.rest(b.btn, on and Theme.Card or Theme.Panel)
		b.bar.Visible = on
		b.name.TextColor3 = on and Theme.Text or Theme.Sub
	end
	App.markRead()
end

function App.setVisible(v)
	if not v then
		Lists.closePicker()
	end
	App.visible = v
	if not UI.win then
		return
	end
	if v then
		UI.win.Visible = true
		UI.fab.Visible = false
		App.markRead()
		UI.scale.Scale = App.scaleValue() * 0.94
		tween(UI.scale, 0.22, { Scale = App.scaleValue() }, Enum.EasingStyle.Back)
	else
		UI.fab.Visible = true
		tween(UI.scale, 0.15, { Scale = App.scaleValue() * 0.94 })
		task.delay(Store.data.animations == false and 0 or 0.15, function()
			if not App.visible and UI.win then
				UI.win.Visible = false
			end
		end)
	end
end

local function buildHeader(win)
	local header = Make.frame({ Name = "Header", Size = UDim2.new(1, -14, 0, 32), Position = UDim2.fromOffset(7, 6), fill = "Panel", radius = 5, ClipsDescendants = true }, win)
	local logo = Make.frame({ Size = UDim2.fromOffset(24, 24), Position = UDim2.new(0, 12, 0.5, -12), fill = "Accent", radius = 12 }, header)
	Make.label({ Text = "🎵", TextSize = 13, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center }, logo)
	Neon.text(Make.label({ Text = "NovaTunes", Font = Enum.Font.GothamBold, TextSize = 14, Position = UDim2.fromOffset(44, 0), Size = UDim2.fromOffset(90, HEADER_H) }, header))

	Make.button({ Text = "✕", Font = Enum.Font.GothamBold, TextSize = 11, Size = UDim2.fromOffset(30, 30), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), fill = "Accent", radius = 15, stroke = "Stroke", onClick = function()
		App.setVisible(false)
	end }, header)

	dragger(header, {
		onStart = function()
			return { pos = UI.win.AbsolutePosition }
		end,
		onMove = function(s, dx, dy)
			local x, y = clampWinPos(s.pos.X + dx, s.pos.Y + dy)
			UI.win.Position = UDim2.fromOffset(x, y)
		end,
		onEnd = function()
			Store.set("winX", UI.win.AbsolutePosition.X)
			Store.set("winY", UI.win.AbsolutePosition.Y)
		end,
	})
end

local function pill(parent, text)
	local head = Make.frame({ Size = UDim2.new(1, -8, 0, 30), Position = UDim2.fromOffset(4, 4), fill = "Accent", radius = 15 }, parent)
	Make.label({ Text = text, Font = Enum.Font.GothamBlack, TextSize = 14, color = "White", Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center }, head)
end

local function buildNav(win)
	local side = Make.frame({ Position = UDim2.fromOffset(6, 48), Size = UDim2.new(0, NAV_W, 1, -54), fill = "Panel", radius = 8 }, win)
	Neon.border(side, 1.5)
	pill(side, "🚀 Navigation")
	local list = Make.scroll({ Position = UDim2.fromOffset(4, 40), Size = UDim2.new(1, -8, 1, -44), ScrollBarThickness = 0 }, side)
	List(list, 5)
	for i, item in ipairs(navItems()) do
		local btn = Make.button({ LayoutOrder = i, Size = UDim2.new(1, 0, 0, 40), fill = "Panel", radius = 8, stroke = "Stroke", onClick = function()
			App.openPage(item[1])
		end }, list)
		local mark = Make.frame({ Size = UDim2.new(0, 3, 1, -12), Position = UDim2.fromOffset(2, 6), fill = "Accent", radius = 2, Visible = false }, btn)
		Make.label({ Text = item[2], TextSize = 15, Position = UDim2.fromOffset(6, 0), Size = UDim2.new(0, 24, 1, 0), TextXAlignment = Enum.TextXAlignment.Center }, btn)
		local name = Make.label({ Text = item[3], Font = Enum.Font.GothamBold, TextSize = 11, color = "Sub", Position = UDim2.fromOffset(33, 0), Size = UDim2.new(1, -35, 1, 0) }, btn)
		UI.railBtns[item[1]] = { btn = btn, bar = mark, name = name }
		if item[1] == "chat" then
			UI.tabBadge = makeBadge(btn, UDim2.new(1, -10, 0, 8))
		end
	end
end

local function buildPlaylist(win)
	local side = Make.frame({ AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -6, 0, 48), Size = UDim2.new(0, LIST_W, 1, -54), fill = "Panel", radius = 8 }, win)
	Neon.border(side, 1.5)
	pill(side, "♫ Playlist")
	local list = Make.scroll({ Position = UDim2.fromOffset(4, 40), Size = UDim2.new(1, -8, 1, -78) }, side)
	List(list, 5)
	local index = 1
	local query = Make.input({ Position = UDim2.fromOffset(4, 38), Size = UDim2.new(1, -8, 0, 24), PlaceholderText = "Search playlist…", radius = 6, Visible = false }, side)

	local function unique(sources, keep)
		local out, seen = {}, {}
		for _, source in ipairs(sources) do
			for _, t in ipairs(source) do
				if not seen[t.id] and (not keep or keep(t)) then
					seen[t.id] = true
					out[#out + 1] = t
				end
			end
		end
		return out
	end
	local function categories()
		local sources = { Lists.favorites, Downloads.items, Store.data.recent }
		local out = {
			{ "All", unique(sources), "all" },
			{ "Favorites", Lists.favorites, "fav" },
			{ "Saved", Downloads.items, "saved" },
			{ "Roblox IDs", unique(sources, function(t) return t.rbxId ~= nil end), "all" },
			{ "Local Audios", Audio.localTracks(), "local" },
			{ "Search", unique(sources, function(t)
				return string.find(string.lower(tostring(t.title)), string.lower(query.Text), 1, true) ~= nil
			end), "all" },
			{ "Queue", Player.queue, "queue" },
		}
		for _, pl in ipairs(Lists.playlists) do
			out[#out + 1] = { pl.name, pl.tracks, "user", pl.id }
		end
		return out
	end

	local armed
	local label
	local function render()
		local cats = categories()
		index = (index - 1) % #cats + 1
		local cat = cats[index]
		local kind = cat[3]
		label.Text = tostring(cat[1])
		query.Visible = cat[1] == "Search"
		list.Position = UDim2.fromOffset(4, query.Visible and 66 or 40)
		list.Size = UDim2.new(1, -8, 1, query.Visible and -104 or -78)
		clear(list)
		if #cat[2] == 0 then
			local hint = kind == "local" and ("Add mp3/ogg files to the " .. tostring(Audio.localDir) .. " folder.") or "There is nothing in this category at the moment."
			Make.text({ Text = "📁\nEmpty\n" .. hint, TextSize = 11, color = "Sub", TextXAlignment = Enum.TextXAlignment.Center }, list)
		end
		for i, t in ipairs(cat[2]) do
			local on = Player.track and Player.track.id == t.id
			local row = Make.button({ LayoutOrder = i, Size = UDim2.new(1, -4, 0, 34), fill = on and "Accent" or "Card", radius = 7, onClick = function()
				if kind == "queue" then
					Player.playIndex(i)
				else
					Player.playTrack(t)
				end
			end }, list)
			Make.label({ Text = "♪ " .. tostring(t.title or "?"), TextSize = 10, Font = Enum.Font.GothamBold, color = on and "White" or "Text", Position = UDim2.fromOffset(6, 0), Size = UDim2.new(1, -56, 1, 0) }, row)
			Make.button({ Text = Lists.isFav(t.id) and "★" or "☆", TextSize = 14, Size = UDim2.fromOffset(22, 24), Position = UDim2.new(1, -48, 0, 5), radius = 6, fill = "Field", onClick = function()
				Lists.toggleFav(t)
			end }, row)
			Make.button({ Text = "🗑", TextSize = 11, Size = UDim2.fromOffset(22, 24), Position = UDim2.new(1, -24, 0, 5), radius = 6, fill = "Field", onClick = function()
				if kind == "queue" then
					Player.removeAt(i)
				elseif kind == "fav" then
					Lists.toggleFav(t)
				elseif kind == "user" then
					Lists.removeFrom(cat[4], t.id)
				elseif kind == "local" then
					App.notify("Delete local files from the folder.", "info")
				elseif armed ~= t.id then
					armed = t.id
					App.notify("Tap the bin again to remove it.", "warn")
				else
					armed = nil
					local recent = {}
					for _, old in ipairs(Store.data.recent) do
						if old.id ~= t.id then
							recent[#recent + 1] = old
						end
					end
					Store.set("recent", recent)
					if Lists.isFav(t.id) then
						Lists.toggleFav(t)
					end
					Downloads.remove(t.id)
					render()
				end
			end }, row)
		end
	end
	query:GetPropertyChangedSignal("Text"):Connect(function()
		if query.Visible then
			render()
		end
	end)

	local function arrow(text, pos, step)
		Make.button({ Text = text, Size = UDim2.fromOffset(32, 28), Position = pos, fill = "Accent", color = "White", radius = 7, onClick = function()
			index += step
			render()
		end }, side)
	end
	arrow("←", UDim2.new(0, 4, 1, -34), -1)
	arrow("→", UDim2.new(1, -36, 1, -34), 1)
	label = Make.label({ Font = Enum.Font.GothamBold, TextSize = 12, color = "Accent", Position = UDim2.new(0, 40, 1, -34), Size = UDim2.new(1, -80, 0, 28), TextXAlignment = Enum.TextXAlignment.Center }, side)
	render()
	onSignal(Player.onTrack, render)
	onSignal(Player.onQueue, render)
	onSignal(Lists.onChange, render)
	onSignal(Downloads.onChange, render)
end

local function buildMini(win)
	local mini = Make.frame({ Name = "Mini", Position = UDim2.new(0, 6, 1, -(MINI_H + TAB_H)), Size = UDim2.new(1, -12, 0, MINI_H - 6), fill = "Panel", radius = 12, ClipsDescendants = true }, win)
	local progressBg = Make.frame({ Size = UDim2.new(1, 0, 0, 2), Position = UDim2.fromOffset(0, 1), fill = "Field" }, mini)
	local progress = Neon.line(progressBg, UDim2.fromScale(0, 1))

	local info = Make.ghost({ Size = UDim2.new(0.34, 0, 1, 0), Position = UDim2.fromOffset(0, 3) }, mini)
	info.Activated:Connect(function()
		App.openPage("player")
	end)
	local thumb = Make.frame({ Size = UDim2.fromOffset(36, 36), Position = UDim2.new(0, 12, 0.5, -18), fill = "Card", radius = 6, ClipsDescendants = true }, info)
	Make.label({ Text = "🎵", TextSize = 15, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center }, thumb)
	local thumbImg = New("ImageLabel", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop }, thumb)
	local title = Make.label({ Font = Enum.Font.GothamBold, TextSize = 12, Position = UDim2.new(0, 56, 0.5, -16), Size = UDim2.new(1, -62, 0, 16) }, info)
	local artist = Make.label({ TextSize = 10, color = "Sub", Position = UDim2.new(0, 56, 0.5, 1), Size = UDim2.new(1, -62, 0, 14) }, info)

	local center = Make.frame({ AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 1), Size = UDim2.fromOffset(130, 40) }, mini)
	local prev = Make.ghost({ Size = UDim2.fromOffset(30, 30), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.12, 0, 0.5, 0) }, center)
	Icons.prev(prev, 14, "Text")
	prev.Activated:Connect(function()
		Player.prev()
	end)
	local play = Make.button({
		Size = UDim2.fromOffset(36, 36),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		fill = "Accent",
		radius = 18,
		onClick = Player.togglePlay,
	}, center)
	Neon.border(play, 2)
	local playIcon = Icons.play(play, 15, "White")
	local pauseIcon = Icons.pause(play, 15, "White")
	local nxt = Make.ghost({ Size = UDim2.fromOffset(30, 30), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.88, 0, 0.5, 0) }, center)
	Icons.next(nxt, 14, "Text")
	nxt.Activated:Connect(function()
		Player.next(false)
	end)

	local timeLbl = Make.label({
		Text = "0:00 / 0:00",
		TextSize = 11,
		color = "Sub",
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -14, 0.5, 1),
		Size = UDim2.fromOffset(90, 16),
		TextXAlignment = Enum.TextXAlignment.Right,
		Visible = not IS_MOBILE,
	}, mini)

	local function renderTrack()
		local tr = Player.track
		title.Text = tr and tostring(tr.title) or "NovaTunes"
		artist.Text = tr and tostring(tr.artist or "") or T("Nothing playing", "Hiçbir şey çalmıyor")
		thumbImg.Image = ""
		if tr and tr.thumbUrl then
			Img.load(thumbImg, tr.thumbUrl)
		end
	end
	local function renderState()
		playIcon.Visible = not Player.playing
		pauseIcon.Visible = Player.playing
	end
	renderTrack()
	renderState()
	onSignal(Player.onTrack, renderTrack)
	onSignal(Player.onState, renderState)
	onSignal(Player.onProgress, function()
		timeLbl.Text = fmtTime(Player.position) .. " / " .. fmtTime(Player.length)
		progress.Size = UDim2.fromScale(Player.length > 0 and clamp(Player.position / Player.length, 0, 1) or 0, 1)
	end)
end

local function buildGrip(win)
	local grip = Make.ghost({ Name = "Grip", Size = UDim2.fromOffset(20, 20), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 0, 1, 0), ZIndex = 20 }, win)
	for i = 0, 1 do
		Make.frame({
			Size = UDim2.fromOffset(10 - i * 4, 1),
			AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -3, 1, -4 - i * 3),
			Rotation = -45,
			fill = "Dim",
			ZIndex = 21,
		}, grip)
	end
	dragger(grip, {
		onStart = function()
			local w, h = winSize()
			return { w = w, h = h }
		end,
		onMove = function(s, dx, dy)
			local maxW, maxH = winLimits()
			local sc = App.scaleValue()
			UI.win.Size = UDim2.fromOffset(clamp(s.w + dx / sc, math.min(560, maxW), maxW), clamp(s.h + dy / sc, math.min(300, maxH), maxH))
		end,
		onEnd = function()
			Store.set("winW", UI.win.Size.X.Offset)
			Store.set("winH", UI.win.Size.Y.Offset)
		end,
	})
end

local function buildFab()
	local fab = Make.button({ Name = "Fab", Size = UDim2.fromOffset(FAB_W, FAB_H), fill = "Panel", radius = 23, stroke = "Accent", Text = "", ZIndex = 30, Visible = false }, Gui)
	local dot = Make.frame({ Size = UDim2.fromOffset(34, 34), Position = UDim2.fromOffset(6, 6), fill = "Accent", radius = 17, ZIndex = 31 }, fab)
	Make.label({ Text = "🎵", TextSize = 16, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 32 }, dot)
	Make.label({ Text = "NovaTunes", Font = Enum.Font.GothamBold, TextSize = 12, Position = UDim2.fromOffset(48, 7), Size = UDim2.new(1, -130, 0, 16), ZIndex = 31 }, fab)
	local sub = Make.label({ TextSize = 10, color = "Sub", Position = UDim2.fromOffset(48, 24), Size = UDim2.new(1, -130, 0, 14), ZIndex = 31 }, fab)
	local function renderSong()
		sub.Text = Player.track and tostring(Player.track.title or "?") or "Tap to open"
	end
	renderSong()
	onSignal(Player.onTrack, renderSong)
	UI.fabBadge = makeBadge(fab, UDim2.new(1, -6, 0, 3))
	-- play / next without opening the menu
	local play = Make.button({ Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -76, 0, 7), fill = "Accent", radius = 16, ZIndex = 33, onClick = Player.togglePlay }, fab)
	local playIcon = Icons.play(play, 13, "White")
	local pauseIcon = Icons.pause(play, 13, "White")
	local nxt = Make.button({ Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -40, 0, 7), fill = "Field", radius = 16, ZIndex = 33, onClick = function()
		Player.next(false)
	end }, fab)
	Icons.next(nxt, 13, "Text")
	local function renderPlay()
		playIcon.Visible = not Player.playing
		pauseIcon.Visible = Player.playing
	end
	renderPlay()
	onSignal(Player.onState, renderPlay)
	local vp = viewport()
	local x = Store.data.fabX >= 0 and Store.data.fabX or 16
	local y = Store.data.fabY >= 0 and Store.data.fabY or vp.Y - 78
	fab.Position = UDim2.fromOffset(clamp(x, 0, vp.X - FAB_W), clamp(y, 0, vp.Y - FAB_H))
	dragger(fab, {
		threshold = 6,
		onStart = function()
			return { pos = fab.AbsolutePosition }
		end,
		onMove = function(s, dx, dy)
			local v = viewport()
			fab.Position = UDim2.fromOffset(clamp(s.pos.X + dx, 0, v.X - FAB_W), clamp(s.pos.Y + dy, 0, v.Y - FAB_H))
		end,
		onEnd = function(_, moved)
			if moved then
				Store.set("fabX", fab.AbsolutePosition.X)
				Store.set("fabY", fab.AbsolutePosition.Y)
			else
				App.setVisible(true)
			end
		end,
	})
	return fab
end

local function buildUI()
	local w, h = winSize()
	local vp = viewport()
	local sc = App.scaleValue()
	local px = Store.data.winX >= 0 and Store.data.winX or (vp.X - w * sc) / 2
	local py = Store.data.winY >= 0 and Store.data.winY or (vp.Y - h * sc) / 2
	local win = Make.frame({
		Name = "Window",
		Size = UDim2.fromOffset(w, h),
		Position = UDim2.fromOffset(px, py),
		fill = "Bg",
		radius = 12,
		stroke = "Stroke",
		ClipsDescendants = true,
		Visible = App.visible,
	}, Gui)
	UI.win = win
	Neon.border(win, 3)
	UI.scale = New("UIScale", { Scale = sc }, win)
	UI.frames, UI.railBtns, UI.current = {}, {}, nil
	local x2, y2 = clampWinPos(px, py)
	win.Position = UDim2.fromOffset(x2, y2)

	UI.content = Make.frame({
		Name = "Content",
		Position = UDim2.fromOffset(NAV_W + 12, 48),
		Size = UDim2.new(1, -(NAV_W + LIST_W + 24), 1, -54),
		ClipsDescendants = true,
		fill = "Panel",
		radius = 5,
	}, win)
	buildHeader(win)
	buildNav(win)
	buildPlaylist(win)
	Make.frame({ Position = UDim2.fromOffset(0, 42), Size = UDim2.new(1, 0, 0, 3), fill = "Accent" }, win)
	buildGrip(win)
	UI.fab = buildFab()
	UI.fab.Visible = not App.visible
	local start = Store.data.page
	if not UI.railBtns[start] then
		start = "player"
	end
	App.openPage(start)
	App.renderBadge()
end

function App.rebuild()
	if not App.alive then
		return
	end
	UIJ:clean()
	Lists.closePicker()
	if UI.win then
		UI.win:Destroy()
	end
	if UI.fab then
		UI.fab:Destroy()
	end
	UI.win, UI.fab, UI.content = nil, nil, nil
	Theme.prune()
	local ok, err = pcall(buildUI)
	if not ok then
		warn("[NovaTunes] rebuild: " .. tostring(err))
	end
end

function App.unload()
	if not App.alive then
		return
	end
	App.alive = false
	Store.flush()
	UIJ:clean()
	AppJan:clean()
	if Player.sound then
		pcall(function()
			Player.sound:Destroy()
		end)
	end
	Gui:Destroy()
	if genv.NovaTunes and genv.NovaTunes.App == App then
		genv.NovaTunes = nil
	end
end

-- Show / hide key (not while the key is being rebound or typed into a box)
AppJan:add(UserInputService.InputBegan:Connect(function(input, processed)
	if processed or App.capturing or input.UserInputType ~= Enum.UserInputType.Keyboard then
		return
	end
	if input.KeyCode.Name == Store.data.toggleKey then
		App.setVisible(not App.visible)
	end
end))

-- ─── RECENTLY PLAYED ───
AppJan:add(Player.onTrack:Connect(function()
	local t = Player.track
	if not t then
		return
	end
	local list = { t }
	for _, old in ipairs(Store.data.recent) do
		if old.id ~= t.id and #list < 5 then
			list[#list + 1] = old
		end
	end
	Store.set("recent", list)
end))

-- ─── AUDIO SETTINGS TAB ───
do
	local FX = {
		off = { 1, 0, 0, 0 },
		reverb = { 1, 0, 0, 0, "ReverbSoundEffect", { DecayTime = 3, WetLevel = -6 } },
		echo = { 1, 0, 0, 0, "EchoSoundEffect", { Delay = 0.35, Feedback = 0.35, WetLevel = -8 } },
		distortion = { 1, -4, 2, -2, "DistortionSoundEffect", { Level = 0.5 } },
		chorus = { 1, 0, 0, 0, "ChorusSoundEffect", { Depth = 0.45, Mix = 0.5, Rate = 1.5 } },
		flanger = { 1, 0, 0, 0, "FlangeSoundEffect", { Depth = 0.5, Mix = 0.8, Rate = 0.5 } },
		underwater = { 1, 4, -12, -30 },
		kid = { 1.45, -5, 2, 4 },
		bug = { 1, 0, 0, 0, "TremoloSoundEffect", { Depth = 1, Frequency = 18 } },
		slowed = { 0.85, 0, 0, 0, "ReverbSoundEffect", { DecayTime = 2.5, WetLevel = -10 } },
		nightcore = { 1.22, 0, 0, 0 },
		bass = { 1, 8, 0, -2 },
	}
	local extra
	local function apply()
		local s = Player.sound
		if not s then
			return
		end
		local f = FX[Store.data.fx] or FX.off
		if extra then
			extra:Destroy()
			extra = nil
		end
		s.PlaybackSpeed = Store.data.speed
		if Player.eq then
			Player.eq.LowGain, Player.eq.MidGain, Player.eq.HighGain = Store.data.eqLow, Store.data.eqMid, Store.data.eqHigh
		end
		if f[5] then
			extra = New(f[5], f[6], s)
		end
	end
	local ensure = Player.ensureSound
	function Player.ensureSound()
		local old = Player.sound
		local s = ensure()
		if s ~= old then
			apply()
		end
		return s
	end
	App.pages.audio = function(root)
		local list = Make.scroll({ Size = UDim2.fromScale(1, 1) }, root)
		List(list, 6)
		local sliders, buttons = {}, {}
		local function paint()
			for id, b in pairs(buttons) do
				Make.rest(b, Store.data.fx == id and Theme.Accent or Theme.Card)
			end
		end
		local function choose(id)
			local f = FX[id]
			Store.set("fx", id)
			for i, key in ipairs({ "speed", "eqLow", "eqMid", "eqHigh" }) do
				Store.set(key, f[i])
				sliders[key](f[i])
			end
			apply()
			paint()
		end
		for i, o in ipairs({ { "off", "None" }, { "reverb", "Reverb" }, { "echo", "Echo" }, { "distortion", "Distortion" }, { "chorus", "Chorus" }, { "flanger", "Flanger" }, { "underwater", "Underwater" }, { "kid", "Kid" }, { "bug", "Bug" }, { "slowed", "Slowed" }, { "nightcore", "Nightcore" }, { "bass", "Bass" } }) do
			buttons[o[1]] = Make.button({ LayoutOrder = i, Size = UDim2.new(1, -8, 0, 30), Text = "✨  " .. o[2], TextSize = 12, radius = 7, fill = "Card", onClick = function()
				choose(o[1])
			end }, list)
		end
		Make.button({ LayoutOrder = 20, Size = UDim2.new(1, -8, 0, 30), Text = "Reset", TextSize = 12, radius = 7, fill = "Field", onClick = function()
			choose("off")
			App.notify("Audio changes removed.", "ok")
		end }, list)
		paint()
		local function line(order, name, key, lo, hi, value, change)
			local box = Make.frame({ Size = UDim2.new(1, -8, 0, 38), LayoutOrder = order }, list)
			local label = Make.label({ TextSize = 11, Font = Enum.Font.GothamBold, Size = UDim2.new(1, 0, 0, 14) }, box)
			local wrap = Make.frame({ Position = UDim2.fromOffset(6, 16), Size = UDim2.new(1, -12, 0, 20) }, box)
			local function show(v)
				label.Text = name .. ": " .. string.format("%.2f", v)
			end
			local slider = Widgets.slider(wrap, { min = lo, max = hi, value = value, onChange = function(v)
				show(v)
				change(v)
			end })
			show(value)
			sliders[key] = function(v)
				slider.set(v)
				show(v)
			end
		end
		line(30, "Volume", "volume", 0, 1, Store.data.volume, Player.setVolume)
		for i, d in ipairs({ { "Speed", "speed", 0.5, 2 }, { "Low frequencies", "eqLow", -30, 10 }, { "Mid frequencies", "eqMid", -30, 10 }, { "High frequencies", "eqHigh", -30, 10 } }) do
			line(30 + i, d[1], d[2], d[3], d[4], Store.data[d[2]], function(v)
				Store.set(d[2], v)
				apply()
			end)
		end
	end
end

-- ─── PRIVATE MESSAGES (second view of the Chat tab) ───
do
	local identity, ready, busy, peer
	local convs = {}
	local changed = Signal.new()
	local function base()
		return Config.chat.servers[1]
	end
	local file = Config.folder .. "/pm_" .. base():gsub("[^%w]", "_") .. "_" .. tostring(lp.UserId) .. ".json"

	local function api(path, body, anonymous) -- yields
		local headers = { ["Content-Type"] = "application/json" }
		if identity and not anonymous then
			headers.Authorization = "Bearer " .. identity.token
		end
		local res = Env.http({ Url = base() .. path, Method = body and "POST" or "GET", Headers = headers, Body = body and HttpService:JSONEncode(body) or nil })
		if not res then
			return nil
		end
		local ok, d = pcall(HttpService.JSONDecode, HttpService, res.body)
		if ok and type(d) == "table" then
			d._status = res.status
			return d
		end
		return nil
	end

	local function login() -- yields; registers only when there is no saved account
		while busy do
			task.wait(0.1)
		end
		if ready then
			return true
		end
		busy = true
		local ok = pcall(function()
			if not identity and Env.hasFs and isfile(file) then
				identity = HttpService:JSONDecode(readfile(file))
			end
			local d
			if identity then
				d = api("/private/session", {})
				if d and d.ok then
					ready = true
					return
				end
				if not (d and d._status == 401 and identity.recovery) then
					return
				end
				d = api("/private/recover", { uid = identity.uid, recovery = identity.recovery }, true)
			else
				d = api("/private/register", { name = lp.DisplayName, robloxId = tostring(lp.UserId) }, true)
			end
			if d and d.ok and d.uid and d.token then
				identity = { uid = tostring(d.uid), token = d.token, recovery = d.recovery }
				ready = true
				if Env.hasFs then
					if Env.hasFolders and not isfolder(Config.folder) then
						makefolder(Config.folder)
					end
					writefile(file, HttpService:JSONEncode(identity))
				end
			end
		end)
		busy = false
		return ok and ready == true
	end

	local function refresh() -- yields
		local d = api("/private/convs?uid=" .. identity.uid)
		if d and type(d.convs) == "table" then
			convs = d.convs
			local total = 0
			for _, c in ipairs(convs) do
				if tostring(c.peer) ~= peer then
					total += tonumber(c.unread) or 0
				end
			end
			App.dmUnread = total
			App.renderBadge()
			changed:Fire()
		end
	end

	local function build(root)
		local top = Make.frame({ Size = UDim2.new(1, 0, 0, 26), fill = "Card", radius = 6 }, root)
		Make.label({ Text = "Messages", Font = Enum.Font.GothamBold, TextSize = 12, Position = UDim2.fromOffset(40, 0), Size = UDim2.new(1, -140, 1, 0) }, top)
		local bar = Make.frame({ Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 0, 30) }, root)
		local input = Make.input({ Size = UDim2.new(1, -66, 1, 0), PlaceholderText = "Username or ID", Text = "", radius = 8, stroke = "Stroke" }, bar)
		local action = Make.button({ Size = UDim2.fromOffset(60, 30), Position = UDim2.new(1, -60, 0, 0), Text = "Open", fill = "Accent", color = "White", radius = 8 }, bar)
		local back = Make.button({ Size = UDim2.fromOffset(32, 22), Position = UDim2.fromOffset(2, 2), Text = "‹", TextSize = 16, fill = "Field", radius = 6 }, top)
		local list = Make.scroll({ Position = UDim2.fromOffset(0, 66), Size = UDim2.new(1, 0, 1, -66) }, root)
		List(list, 4)
		local showingBlocked = false
		Make.button({ Text = "Blocked", TextSize = 11, Size = UDim2.fromOffset(62, 22), Position = UDim2.new(1, -96, 0, 2), fill = "Field", radius = 6, onClick = function()
			showingBlocked, peer, signature = true, nil, nil
			back.Visible = true
			clear(list)
			local count = 0
			for id in pairs(Store.data.blocked) do
				count += 1
				Make.button({ Size = UDim2.new(1, -4, 0, 28), TextSize = 11, radius = 6, fill = "Card", Text = "Unblock " .. id, onClick = function(...)
					local blocked = Store.data.blocked
					blocked[id] = nil
					Store.set("blocked", blocked)
					App.notify("Unblocked.", "ok")
					count -= 1
				end }, list)
			end
			if count == 0 then
				Make.text({ Text = "Nobody is blocked.", TextSize = 11, color = "Sub" }, list)
			end
		end }, top)
		local bell
		bell = Make.button({ Text = Store.data.chatBell and "🔔" or "🔕", Size = UDim2.fromOffset(28, 22), Position = UDim2.new(1, -30, 0, 2), fill = "Field", radius = 6, onClick = function()
			Store.set("chatBell", not Store.data.chatBell)
			bell.Text = Store.data.chatBell and "🔔" or "🔕"
		end }, top)
		local signature

		local function note(text)
			signature = nil
			clear(list)
			Make.text({ Text = text, TextSize = 11, color = "Sub" }, list)
		end
		local openThread
		local function showList()
			if peer or showingBlocked then
				return
			end
			signature = nil
			input.PlaceholderText, action.Text, back.Visible = "Username or ID", "Open", false
			clear(list)
			if #convs == 0 then
				note("👥  Start a conversation\nEnter a username or ID above. Your conversations will appear here.")
			end
			for i, c in ipairs(convs) do
				local n = tonumber(c.unread) or 0
				Make.button({ LayoutOrder = i, Size = UDim2.new(1, -4, 0, 30), fill = "Card", radius = 6, TextSize = 12, Text = tostring(c.name or "Listener") .. (n > 0 and "  (" .. (n > 9 and "9+" or n) .. ")" or ""), onClick = function()
					openThread(tostring(c.peer))
				end }, list)
			end
		end
		local function loadThread() -- yields
			local id = peer
			local d = api("/private/history?uid=" .. identity.uid .. "&peer=" .. id)
			if peer ~= id or not (d and type(d.messages) == "table") then
				return
			end
			local last = d.messages[#d.messages]
			local sig = id .. ":" .. #d.messages .. ":" .. tostring(last and last.id)
			if sig == signature then
				return
			end
			signature = sig
			clear(list)
			for i, m in ipairs(d.messages) do
				local mine = tostring(m.from) == identity.uid
				local text = tostring(m.message or "")
				Make.text({ LayoutOrder = i, TextSize = 12, color = mine and "Accent2" or "Text", Text = (mine and "You: " or "Them: ") .. (text ~= "" and text or "[attachment]") }, list)
			end
			task.defer(function()
				list.CanvasPosition = Vector2.new(0, 1e6)
			end)
			api("/private/read", { Userid = identity.uid, peer = id })
		end
		openThread = function(id)
			showingBlocked = false
			peer = id
			input.Text, input.PlaceholderText, action.Text, back.Visible = "", "Message…", "Send", true
			note("Loading…")
			task.spawn(loadThread)
		end
		local function submit()
			local text = input.Text:match("^%s*(.-)%s*$")
			if text == "" or not ready then
				return
			end
			input.Text = ""
			task.spawn(function()
				if peer then
					local d = api("/private/send", { Userid = identity.uid, to = peer, msg = text })
					if d and d.success then
						loadThread()
					else
						input.Text = text
						App.notify(d and d.error and tostring(d.error) or "Message not sent.", "warn")
					end
				else
					local ok, userId = true, tonumber(text)
					if not userId then
						ok, userId = pcall(Players.GetUserIdFromNameAsync, Players, text)
					end
					local d = ok and api("/private/resolve?robloxId=" .. tostring(userId))
					if d and d.ok and d.peer then
						openThread(tostring(d.peer))
					else
						App.notify("That player was not found or has not used private messages yet.", "warn")
					end
				end
			end)
		end
		action.Activated:Connect(submit)
		input.FocusLost:Connect(function(enter)
			if enter then
				submit()
			end
		end)
		back.Activated:Connect(function()
			showingBlocked, peer = false, nil
			showList()
			task.spawn(refresh)
		end)
		onSignal(changed, showList)
		peer = nil
		back.Visible = false
		note("Connecting…")
		task.spawn(function()
			if login() then
				showList()
				refresh()
				while App.alive and root.Parent do
					task.wait(4)
					if peer and App.visible and UI.current == "private" and root.Visible then
						loadThread()
					end
				end
			else
				note("Private messages are not reachable right now. Reopen the menu later.")
			end
		end)
	end

	App.pages.private = build
	local globalPage = App.pages.chat
	App.pages.chat = function(root)
		globalPage(root)
		local bar = Make.frame({ Size = UDim2.new(1, 0, 0, 28), fill = "Card", radius = 6, ZIndex = 3 }, root)
		local function small(text, pos, click)
			return Make.button({ Text = text, TextSize = 12, Size = UDim2.fromOffset(28, 24), Position = pos, radius = 6, fill = "Field", ZIndex = 4, onClick = click }, bar)
		end
		small("R", UDim2.fromOffset(2, 2), function()
			App.notify("Rules: be respectful, no spam, no hate, never share personal information.", "info")
		end)
		Make.label({ Text = "Please Read Rules", Font = Enum.Font.GothamBold, TextSize = 11, Position = UDim2.fromOffset(34, 0), Size = UDim2.new(1, -98, 1, 0), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 4 }, bar)
		small("♫", UDim2.new(1, -60, 0, 2), function()
			if Player.track then
				Chat.shareTrack(Player.track)
			else
				App.notify("Play a song first.", "warn")
			end
		end)
		local bell
		bell = small(Store.data.chatBell and "🔔" or "🔕", UDim2.new(1, -30, 0, 2), function()
			Store.set("chatBell", not Store.data.chatBell)
			bell.Text = Store.data.chatBell and "🔔" or "🔕"
		end)
	end

	task.spawn(function()
		-- only people who already opened Private once are signed in at start
		if Env.hasFs and isfile(file) then
			login()
		end
		while App.alive do
			if ready then
				pcall(refresh)
			end
			task.wait(15)
		end
	end)
end

-- ─── SESSION: queue and current song survive a rejoin ───
do
	local file = Config.folder .. "/session.json"
	if Env.hasFs then
		local ok, data = pcall(function()
			return isfile(file) and HttpService:JSONDecode(readfile(file)) or nil
		end)
		if ok and type(data) == "table" and type(data.queue) == "table" then
			for _, t in ipairs(data.queue) do
				if type(t) == "table" and type(t.id) == "string" and t.id:match("^[%w_%-]+$") then
					table.insert(Player.queue, t)
				end
			end
			if #Player.queue > 0 then
				Player.index = clamp(math.floor(tonumber(data.index) or 1), 1, #Player.queue)
				Player.track = Player.queue[Player.index]
				Player.position = tonumber(data.position) or 0
				Player.length = tonumber(Player.track.duration) or 0
				Player.resume = { id = Player.track.id, at = Player.position }
			end
		end
	end
	local function save()
		if Env.hasFs then
			pcall(function()
				if Env.hasFolders and not isfolder(Config.folder) then
					makefolder(Config.folder)
				end
				local at = Player.resume and Player.resume.at or Player.position
				writefile(file, HttpService:JSONEncode({ queue = Player.queue, index = Player.index, position = at }))
			end)
		end
	end
	AppJan:add(Player.onTrack:Connect(save))
	AppJan:add(Player.onQueue:Connect(save))
	task.spawn(function()
		while App.alive do
			task.wait(5)
			if App.alive then
				save()
			end
		end
	end)
end

-- ─── UNREAD CHAT MESSAGES ───
AppJan:add(Chat.onMessage:Connect(function(msg)
	if not Store.data.chatBell or msg.system or msg.userId == lp.UserId or os.clock() < (Chat.quietUntil or 0) then
		return
	end
	if App.visible and UI.current == "chat" then
		return
	end
	App.unread += 1
	App.renderBadge()
end))

-- ─── START ───
local okBuild, errBuild = pcall(buildUI)
if not okBuild then
	warn("[NovaTunes] could not build the interface: " .. tostring(errBuild))
	Gui:Destroy()
	return
end

genv.NovaTunes = {
	version = NT_VERSION,
	unload = App.unload,
	App = App,
	Config = Config,
	Env = Env,
	Store = Store,
	Player = Player,
	Search = Search,
	Downloads = Downloads,
	Lists = Lists,
	Chat = Chat,
	Gif = Gif,
}

App.setVisible(true)
App.notify(
	string.format(T("NovaTunes %s is ready. %s shows or hides it.", "NovaTunes %s hazır. %s ile gösterip gizleyebilirsin."), NT_VERSION, IS_MOBILE and T("The floating button", "Yüzen düğme") or Store.data.toggleKey),
	"ok"
)
