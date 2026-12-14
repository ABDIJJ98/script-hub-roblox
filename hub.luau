-- FL Glass HUB v2.5.1 // Unified Theme + Shadow + Glow + HealthBar + Keybinds + Config
local Players = game:GetService("Players")
local RS = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local TP = game:GetService("TeleportService")
local L = game:GetService("Lighting")
local VU = game:GetService("VirtualUser")
local RepS = game:GetService("ReplicatedStorage")
local TCS = game:GetService("TextChatService")
local HttpS = game:GetService("HttpService")
local LP = Players.LocalPlayer
local Cam = workspace.CurrentCamera

-- === СЛОТ ПОД ТВОЮ ФОТКУ ===
-- После загрузки картинки в Roblox впиши: CUSTOM_ICON = "rbxassetid://ТВОЙ_ID"
local CUSTOM_ICON = ""

local Conns = {}
local function Track(c) if c then table.insert(Conns, c) end return c end

local function New(c, p, par)
	local o = Instance.new(c)
	if p then for k, v in pairs(p) do o[k] = v end end
	if par then o.Parent = par end
	return o
end

local function GetPar()
	local p = nil
	pcall(function() if typeof(gethui) == "function" then p = gethui() end end)
	if not p then pcall(function() p = LP:FindFirstChildOfClass("PlayerGui") end) end
	return p or game:GetService("CoreGui")
end

local GP = GetPar()
pcall(function() if GP:FindFirstChild("FL_Glass") then GP.FL_Glass:Destroy() end end)
pcall(function() if GP:FindFirstChild("FL_N") then GP.FL_N:Destroy() end end)

local Th = {
	Panel = Color3.fromRGB(20, 22, 30),
	PanelTop = Color3.fromRGB(28, 32, 46),
	Row = Color3.fromRGB(30, 34, 46),
	RowHover = Color3.fromRGB(46, 52, 68),
	Act = Color3.fromRGB(195, 110, 35),
	ActT = Color3.fromRGB(255, 244, 225),
	Txt = Color3.fromRGB(236, 240, 250),
	Sub = Color3.fromRGB(140, 150, 170),
	Br = Color3.fromRGB(65, 74, 92),
	Cyan = Color3.fromRGB(72, 229, 255),
	Ice = Color3.fromRGB(238, 248, 255),
	Red = Color3.fromRGB(255, 95, 95),
	Green = Color3.fromRGB(90, 225, 120),
	Gold = Color3.fromRGB(255, 205, 75),
}

local N = New("ScreenGui", {Name = "FL_N", ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, GP)
local nS = {}

local function RepositionToasts()
	for idx, card in ipairs(nS) do
		if card and card.Parent then
			TS:Create(card, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Position = UDim2.new(0.5, -135, 0, 54 + (idx - 1) * 40)
			}):Play()
		end
	end
end

local function Notify(t, accent)
	pcall(function()
		if not N or not N.Parent then return end
		local col = accent or Th.Cyan
		local raw = tostring(t)
		local namePart, statePart = raw, nil
		local sPos = string.find(raw, ": ON", 1, true)
		if sPos then namePart = string.sub(raw, 1, sPos - 1); statePart = "ON"
		else
			local sOff = string.find(raw, ": OFF", 1, true)
			if sOff then namePart = string.sub(raw, 1, sOff - 1); statePart = "OFF" end
		end
		local card = New("Frame", {Size = UDim2.new(0, 270, 0, 34), Position = UDim2.new(0.5, -135, 0, 54 + #nS * 40), BackgroundColor3 = Th.Panel, BackgroundTransparency = 0.04, BorderSizePixel = 0, ZIndex = 120}, N)
		New("UICorner", {CornerRadius = UDim.new(0, 9)}, card)
		New("UIStroke", {Color = Th.Br, Thickness = 1, Transparency = 0.35}, card)
		New("Frame", {Size = UDim2.new(0, 4, 1, -10), Position = UDim2.new(0, 5, 0, 5), BackgroundColor3 = col, BorderSizePixel = 0, ZIndex = 121}, card)
		New("TextLabel", {Size = UDim2.new(1, statePart and -64 or -22, 1, 0), Position = UDim2.new(0, 15, 0, 0), BackgroundTransparency = 1, Text = namePart, TextColor3 = Th.Txt, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 121}, card)
		if statePart then
			local badgeCol = (statePart == "ON") and Th.Green or Color3.fromRGB(115, 125, 145)
			local badge = New("TextLabel", {Size = UDim2.new(0, 38, 0, 20), Position = UDim2.new(1, -45, 0.5, -10), BackgroundColor3 = badgeCol, BackgroundTransparency = 0.15, Text = statePart, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 10, ZIndex = 121}, card)
			New("UICorner", {CornerRadius = UDim.new(0, 5)}, badge)
		end
		table.insert(nS, card)
		RepositionToasts()
		task.delay(2.4, function()
			for i, v in ipairs(nS) do if v == card then table.remove(nS, i) break end end
			if card and card.Parent then card:Destroy() end
			RepositionToasts()
		end)
	end)
end

local Tr = {
	ru = {
		Combat = "Бой", Move = "Движение", Render = "Визуал", Player = "Игрок", Misc = "Прочее",
		SilentAim = "🎯 Тихий прицел", TriggerBot = "⚡ Авто выстрел", Fling = "🌀 Флинг", WallCheck = "🧱 Стены", TeamCheck = "🤝 Свои",
		HitBox = "📦 Хитбокс", BoxSize = "📐 Размер", Speed = "🏃 Скорость", HighJump = "🦘 Прыжок", Flight = "🕊 Полёт",
		Noclip = "👻 Noclip", SpiderClimb = "🕷 Спайдер", InfJump = "⤴ Беск.прыжок", ZeroGravity = "🌌 Без гравитации", BunnyHop = "🐇 Банни хоп",
		FOVRing = "⭕ Круг FOV", ESP = "👁 ESP", Crosshair = "➕ Прицел", CrosshairStyle = "🎨 Стиль", StatsHUD = "📊 Стата",
		Watermark = "💧 Водяной", Tracers = "📏 Трассеры", FullBright = "☀ Яркость", NoFog = "🌫 Без тумана", BigHead = "🗿 Голова",
		AntiAFK = "🛡 Анти АФК", AntiFling = "🚫 Анти Флинг", AntiVoid = "🕳 Анти пустота", AutoRespawn = "🔄 Авто респавн", SpinBot = "💫 Спин",
		TPForward = "➡ ТП Вперёд", TPUp = "⬆ ТП Вверх", TPNearest = "📍 ТП Ближний", SaveSpot = "💾 Сохранить", LoadSpot = "📂 Загрузить",
		Respawn = "💀 Респавн", Rejoin = "🔁 Рестарт", ServerHop = "🌐 Сервер", CopyPos = "📋 Копир.поз.", AutoClicker = "🖱 Авто клик",
		Theme = "🎨 Тема", PinMenu = "📌 Закрепить", Chat = "💬 Чат", ChatSpam = "📢 Спам", VulnScanner = "🔍 Сканер точек",
		ShowVulnResults = "📋 Показать", Unload = "🚪 Выгрузить", Search = "Поиск...", Send = "Отправить", Msg = "Сообщение...",
		ScanTitle = "Точки входа (тап — копировать)",
		HealthBar = "❤ Полоска HP", Keybinds = "⌨ Клавиши", SaveConfig = "💾 Сохранить конфиг", LoadConfig = "📂 Загрузить конфиг",
		BindPanelTitle = "Клавиши (тап — назначить)", PressKey = "Нажми клавишу...", ClearBind = "Сбросить"
	},
	en = {
		Combat = "Combat", Move = "Move", Render = "Render", Player = "Player", Misc = "Misc",
		SilentAim = "🎯 Silent Aim", TriggerBot = "⚡ Trigger Bot", Fling = "🌀 Fling", WallCheck = "🧱 Wall", TeamCheck = "🤝 Team",
		HitBox = "📦 HitBox", BoxSize = "📐 Size", Speed = "🏃 Speed", HighJump = "🦘 Jump", Flight = "🕊 Flight",
		Noclip = "👻 Noclip", SpiderClimb = "🕷 Spider", InfJump = "⤴ InfJump", ZeroGravity = "🌌 ZeroG", BunnyHop = "🐇 BunnyHop",
		FOVRing = "⭕ FOV", ESP = "👁 ESP", Crosshair = "➕ Crosshair", CrosshairStyle = "🎨 Style", StatsHUD = "📊 Stats",
		Watermark = "💧 Watermark", Tracers = "📏 Tracers", FullBright = "☀ Bright", NoFog = "🌫 NoFog", BigHead = "🗿 BigHead",
		AntiAFK = "🛡 AntiAFK", AntiFling = "🚫 AntiFling", AntiVoid = "🕳 AntiVoid", AutoRespawn = "🔄 AutoRespawn", SpinBot = "💫 SpinBot",
		TPForward = "➡ TP Fwd", TPUp = "⬆ TP Up", TPNearest = "📍 TP Near", SaveSpot = "💾 Save", LoadSpot = "📂 Load",
		Respawn = "💀 Respawn", Rejoin = "🔁 Rejoin", ServerHop = "🌐 Hop", CopyPos = "📋 CopyPos", AutoClicker = "🖱 AutoClick",
		Theme = "🎨 Theme", PinMenu = "📌 Pin", Chat = "💬 Chat", ChatSpam = "📢 Spam", VulnScanner = "🔍 PointScan",
		ShowVulnResults = "📋 Results", Unload = "🚪 Unload", Search = "Search...", Send = "Send", Msg = "Message...",
		ScanTitle = "Entrypoints (tap to copy)",
		HealthBar = "❤ Health Bar", Keybinds = "⌨ Keybinds", SaveConfig = "💾 Save Config", LoadConfig = "📂 Load Config",
		BindPanelTitle = "Keybinds (tap to assign)", PressKey = "Press a key...", ClearBind = "Reset"
	}
}
local Lang = "ru"
local function T(k) return (Tr[Lang] or Tr.en)[k] or k end

local Pal = {
	{n = "Cyan", c = Color3.fromRGB(72, 229, 255)},
	{n = "Pink", c = Color3.fromRGB(255, 105, 180)},
	{n = "Green", c = Color3.fromRGB(80, 220, 100)},
	{n = "Orange", c = Color3.fromRGB(255, 160, 60)}
}
local ThIdx = 1

local SG = New("ScreenGui", {Name = "FL_Glass", ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, GP)
local Blur = New("BlurEffect", {Size = 0}, L)

local OrigL = {Brightness = L.Brightness, GlobalShadows = L.GlobalShadows, FogEnd = L.FogEnd, Gravity = workspace.Gravity}

local S = {
	Open = false, Pin = false, HitBox = false, BoxSize = 6, SilentAim = false, Trig = false,
	Wall = true, Team = true, FOV = false, FOVR = 110, Speed = false, WS = 30, HJ = false, JP = 75,
	BH = false, Noclip = false, Fly = false, FlyS = 55, Spider = false, InfJ = false, ZG = false,
	ESP = false, FB = false, Tracers = false, CH = false, CHM = 1, Stats = false, NoFog = false,
	WM = false, AntiFling = false, BigHead = false, AntiVoid = false, AutoClick = false,
	Spam = false, SpamMsg = "FL Glass", SpamD = 1.5, AutoResp = false, Vuln = false,
	Spin = false, SpinS = 28, LastSafe = nil, SavedCF = nil, AFK = true, HealthBar = false,
}
local St = {TWS = 16, CWS = 16, BH = {sp = 16, max = 55, ac = 1.8, dc = 4, cd = 0, lt = 0}}
local Binds = {}
local Modules = {}
local BindWait = nil

-- SCANNER
local VRes = {}
local IgnoredRoots = {"RobloxReplicatedStorage","CoreGui","CorePackages","BubbleChat","Chat","RBXSystem","HDAdminHDClient","NexusVRCharacterModel"}
local function IsNoisePath(fullName)
	for _, root in ipairs(IgnoredRoots) do
		if string.find(fullName, root, 1, true) == 1 or string.find(fullName, "." .. root, 1, true) then return true end
	end
	return false
end
local function AnName(o)
	local ln = string.lower(o.Name); local sc, rs = 0, {}
	for _, p in ipairs({{"admin",5},{"command",5},{"execute",5},{"backdoor",5},{"exploit",5},{"give",3},{"kick",3},{"ban",3},{"money",3},{"cash",3},{"hook",3},{"debug",3},{"coin",2},{"gold",2},{"spawn",2},{"damage",2},{"teleport",2},{"sell",2},{"buy",2},{"item",1},{"health",1},{"drop",1},{"tp",1}}) do
		if string.find(ln, p[1], 1, true) then sc = sc + p[2]; table.insert(rs, p[1]) end
	end
	if sc > 0 and o:IsDescendantOf(workspace) then sc = sc + 1; table.insert(rs, "ws") end
	return sc, rs
end
local function ChkEnv()
	local f = {}
	for _, n in ipairs({"_G", "shared"}) do
		local ok, tb = pcall(function() return n == "_G" and _G or shared end)
		if ok and type(tb) == "table" then
			local c = 0
			for k in pairs(tb) do
				c = c + 1; if c > 20 then break end
				local kl = string.lower(tostring(k)); local sc, rs = 0, {}
				for _, p in ipairs({"admin","give","money","hook","remote","kick","backdoor"}) do
					if string.find(kl, p, 1, true) then sc = sc + 3; table.insert(rs, p) end
				end
				if sc >= 3 then table.insert(f, {Type = "ENV", Path = n .. "." .. tostring(k), Score = sc, Reasons = rs}) end
			end
		end
	end
	return f
end
local function ScanObj()
	local rem, scr = {}, {}
	local ok, ds = pcall(function() return game:GetDescendants() end)
	if not ok or not ds then return rem, scr end
	for _, o in ipairs(ds) do
		local full = ""; pcall(function() full = o:GetFullName() end)
		if full ~= "" and not IsNoisePath(full) then
			local okR, isR = pcall(function() return o:IsA("RemoteEvent") or o:IsA("RemoteFunction") or o:IsA("BindableEvent") or o:IsA("ClickDetector") or o:IsA("ProximityPrompt") end)
			if okR and isR then local sc, rs = AnName(o); if sc >= 2 then table.insert(rem, {Path = full, Score = sc, Reasons = rs, Type = o.ClassName}) end end
			local okM, isM = pcall(function() return o:IsA("ModuleScript") end)
			if okM and isM then
				local okS, src = pcall(function() return o.Source end)
				if okS and type(src) == "string" and #src > 0 then
					local ls = string.lower(src); local sc, rs = 0, {}
					if string.find(ls, "loadstring", 1, true) then sc = sc + 3; table.insert(rs, "loadstring") end
					if string.find(ls, "getfenv", 1, true) then sc = sc + 2; table.insert(rs, "getfenv") end
					if string.find(ls, "httpget", 1, true) then sc = sc + 3; table.insert(rs, "httpget") end
					if #src > 50000 then sc = sc + 1; table.insert(rs, "huge") end
					if sc >= 3 then table.insert(scr, {Type = "MOD", Path = full, Score = sc, Reasons = rs}) end
				end
			end
		end
	end
	return rem, scr
end

local function Drag(fr, hd, cb, pin)
	hd = hd or fr
	local dr, di, mv = false, nil, false
	local ds, sp = Vector2.zero, fr.Position
	Track(hd.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			if pin and S.Pin then return end
			dr = true; di = i; mv = false; ds = Vector2.new(i.Position.X, i.Position.Y); sp = fr.Position
		end
	end))
	Track(UIS.InputChanged:Connect(function(i)
		if dr and i == di and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = Vector2.new(i.Position.X, i.Position.Y) - ds
			if d.Magnitude > 7 then mv = true end
			if mv and fr.Parent then
				local vp = Cam and Cam.ViewportSize or Vector2.new(1280, 720)
				local nx, ny = sp.X.Offset + d.X, sp.Y.Offset + d.Y
				if sp.X.Scale == 0 then nx = math.clamp(nx, 4, math.max(4, vp.X - fr.AbsoluteSize.X - 4)) end
				if sp.Y.Scale == 0 then ny = math.clamp(ny, 48, math.max(48, vp.Y - fr.AbsoluteSize.Y - 4)) end
				fr.Position = UDim2.new(sp.X.Scale, nx, sp.Y.Scale, ny)
			end
		end
	end))
	Track(UIS.InputEnded:Connect(function(i)
		if i == di then if dr and not mv and cb then cb() end dr = false; di = nil; mv = false end
	end))
end

-- SCAN PANEL
local SPanel = New("Frame", {Size = UDim2.new(0, 360, 0, 340), Position = UDim2.new(0.5, -180, 0.5, -150), BackgroundColor3 = Th.Panel, BackgroundTransparency = 0.02, BorderSizePixel = 0, Visible = false, ZIndex = 200}, SG)
New("UICorner", {CornerRadius = UDim.new(0, 14)}, SPanel)
New("UIStroke", {Color = Th.Cyan, Thickness = 1.5, Transparency = 0.35}, SPanel)
New("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 34, 48)), ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 20, 28))}), Rotation = 90}, SPanel)
Drag(SPanel, SPanel, nil, false)
local STitle = New("TextLabel", {Size = UDim2.new(1, -90, 0, 42), Position = UDim2.new(0, 18, 0, 6), BackgroundTransparency = 1, Text = T("ScanTitle"), TextColor3 = Th.Cyan, Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 201}, SPanel)
local SCnt = New("TextLabel", {Size = UDim2.new(0, 34, 0, 24), Position = UDim2.new(1, -84, 0, 14), BackgroundColor3 = Th.Act, BackgroundTransparency = 0.15, Text = "0", TextColor3 = Th.ActT, Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 202}, SPanel)
New("UICorner", {CornerRadius = UDim.new(1, 0)}, SCnt)
local SClose = New("TextButton", {Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -40, 0, 12), BackgroundColor3 = Th.Row, BackgroundTransparency = 0.3, BorderSizePixel = 0, Text = "✕", TextColor3 = Th.Txt, Font = Enum.Font.GothamBold, TextSize = 14, ZIndex = 202}, SPanel)
New("UICorner", {CornerRadius = UDim.new(0, 6)}, SClose)
SClose.MouseButton1Click:Connect(function() SPanel.Visible = false end)
local SList = New("ScrollingFrame", {Size = UDim2.new(1, -24, 1, -64), Position = UDim2.new(0, 12, 0, 52), BackgroundTransparency = 1, ScrollBarThickness = 3, ScrollBarImageColor3 = Th.Br, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 201}, SPanel)
New("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}, SList)

local function FillScan()
	for _, c in ipairs(SList:GetChildren()) do if c:IsA("Frame") or c:IsA("TextButton") then c:Destroy() end end
	SCnt.Text = tostring(#VRes)
	for _, f in ipairs(VRes) do
		local sc = f.Score or 0
		local c = Color3.fromRGB(255, 220, 100)
		if sc >= 10 then c = Color3.fromRGB(255, 80, 80) elseif sc >= 5 then c = Color3.fromRGB(255, 160, 60) end
		local reasonsStr = (f.Reasons and #f.Reasons > 0) and (" [" .. table.concat(f.Reasons, ", ") .. "]") or ""
		local row = New("TextButton", {Size = UDim2.new(1, -4, 0, 42), BackgroundColor3 = Th.Row, BackgroundTransparency = 0.35, BorderSizePixel = 0, Text = "", ZIndex = 202}, SList)
		New("UICorner", {CornerRadius = UDim.new(0, 8)}, row)
		New("UIStroke", {Color = c, Thickness = 1, Transparency = 0.7}, row)
		New("TextLabel", {Size = UDim2.new(0, 36, 0, 24), Position = UDim2.new(0, 8, 0, 9), BackgroundColor3 = c, BackgroundTransparency = 0.1, Text = tostring(sc), TextColor3 = Color3.new(0, 0, 0), Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 203}, row)
		New("TextLabel", {Size = UDim2.new(1, -56, 0, 15), Position = UDim2.new(0, 52, 0, 5), BackgroundTransparency = 1, Text = tostring(f.Type or "?") .. reasonsStr, TextColor3 = c, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 203}, row)
		New("TextLabel", {Size = UDim2.new(1, -56, 0, 14), Position = UDim2.new(0, 52, 0, 22), BackgroundTransparency = 1, Text = tostring(f.Path or ""), TextColor3 = Th.Sub, Font = Enum.Font.GothamMedium, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 203}, row)
		row.MouseButton1Click:Connect(function()
			if typeof(setclipboard) == "function" then pcall(setclipboard, tostring(f.Path or "")); Notify("Скопирован путь", Th.Cyan)
			else Notify("Буфер недоступен", Th.Sub) end
		end)
	end
end

local ScanBusy = false
local function RunScan(resetCb)
	if ScanBusy then return end; ScanBusy = true; Notify("Сканирую...", Th.Cyan)
	task.spawn(function()
		task.wait(0.15); local a = {}
		local ok1, r, s = pcall(ScanObj)
		if ok1 then if r then for _, x in ipairs(r) do table.insert(a, x) end end if s then for _, x in ipairs(s) do table.insert(a, x) end end end
		local ok2, en = pcall(ChkEnv); if ok2 and en then for _, x in ipairs(en) do table.insert(a, x) end end
		table.sort(a, function(x, y) return x.Score > y.Score end)
		VRes = a; ScanBusy = false; S.Vuln = false; if resetCb then resetCb(false) end
		if #a == 0 then Notify("Совпадений нет", Th.Green); return end
		Notify("Найдено: " .. #a, Color3.fromRGB(255, 180, 60)); FillScan(); SPanel.Visible = true
	end)
end

-- KEYBINDS PANEL
local BPanel = New("Frame", {Size = UDim2.new(0, 300, 0, 360), Position = UDim2.new(0.5, -150, 0.5, -180), BackgroundColor3 = Th.Panel, BackgroundTransparency = 0.02, BorderSizePixel = 0, Visible = false, ZIndex = 180}, SG)
New("UICorner", {CornerRadius = UDim.new(0, 14)}, BPanel)
New("UIStroke", {Color = Th.Cyan, Thickness = 1.5, Transparency = 0.35}, BPanel)
New("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 34, 48)), ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 20, 28))}), Rotation = 90}, BPanel)
Drag(BPanel, BPanel, nil, false)
local BTitle = New("TextLabel", {Size = UDim2.new(1, -80, 0, 40), Position = UDim2.new(0, 16, 0, 4), BackgroundTransparency = 1, Text = T("BindPanelTitle"), TextColor3 = Th.Cyan, Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 181}, BPanel)
local BClose = New("TextButton", {Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, -34, 0, 10), BackgroundColor3 = Th.Row, BackgroundTransparency = 0.3, BorderSizePixel = 0, Text = "✕", TextColor3 = Th.Txt, Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 181}, BPanel)
New("UICorner", {CornerRadius = UDim.new(0, 5)}, BClose)
BClose.MouseButton1Click:Connect(function() BPanel.Visible = false end)
local BClear = New("TextButton", {Size = UDim2.new(0, 86, 0, 24), Position = UDim2.new(1, -122, 0, 40), BackgroundColor3 = Th.Row, BackgroundTransparency = 0.35, BorderSizePixel = 0, Text = T("ClearBind"), TextColor3 = Th.Sub, Font = Enum.Font.GothamBold, TextSize = 10, ZIndex = 181}, BPanel)
New("UICorner", {CornerRadius = UDim.new(0, 5)}, BClear)
BClear.MouseButton1Click:Connect(function()
	Binds = {}
	if typeof(writefile) == "function" then pcall(writefile, "fl_binds.json", "{}") end
	Notify("Клавиши сброшены", Th.Sub)
end)
local BList = New("ScrollingFrame", {Size = UDim2.new(1, -20, 1, -76), Position = UDim2.new(0, 10, 0, 68), BackgroundTransparency = 1, ScrollBarThickness = 3, ScrollBarImageColor3 = Th.Br, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 181}, BPanel)
New("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, BList)

local function RefreshBinds()
	for _, c in ipairs(BList:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
	for key, _ in pairs(Modules) do
		local row = New("TextButton", {Size = UDim2.new(1, -4, 0, 30), BackgroundColor3 = Th.Row, BackgroundTransparency = 0.35, BorderSizePixel = 0, Text = "", ZIndex = 182}, BList)
		New("UICorner", {CornerRadius = UDim.new(0, 6)}, row)
		New("TextLabel", {Size = UDim2.new(1, -90, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = T(key), TextColor3 = Th.Txt, Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 183}, row)
		local bd = Binds[key]; local bdTxt = bd and bd.Name or "—"
		local bdLbl = New("TextLabel", {Size = UDim2.new(0, 70, 0, 22), Position = UDim2.new(1, -78, 0.5, -11), BackgroundColor3 = bd and Th.Act or Th.Panel, BackgroundTransparency = bd and 0.15 or 0.4, Text = bdTxt, TextColor3 = bd and Th.ActT or Th.Sub, Font = Enum.Font.GothamBold, TextSize = 10, ZIndex = 183}, row)
		New("UICorner", {CornerRadius = UDim.new(0, 5)}, bdLbl)
		row.MouseButton1Click:Connect(function()
			BindWait = key; bdLbl.Text = T("PressKey"); bdLbl.BackgroundColor3 = Th.Cyan; bdLbl.TextColor3 = Color3.fromRGB(10, 12, 18)
		end)
	end
end

-- CONFIG
local CONFIG_PATH = "fl_glass_config.json"
local function IsJsonSafe(val) local tv = type(val); return tv == "number" or tv == "boolean" or tv == "string" end
local function SaveConfig()
	pcall(function()
		if typeof(writefile) ~= "function" then Notify("writefile недоступен", Th.Sub); return end
		local cfg = {Settings = {}, Modules = {}, Binds = {}, Lang = Lang, Theme = ThIdx}
		for k, v in pairs(S) do if IsJsonSafe(v) then cfg.Settings[k] = v end end
		for k, mod in pairs(Modules) do if mod and type(mod.get) == "function" then local okG, val = pcall(mod.get); if okG and IsJsonSafe(val) then cfg.Modules[k] = val end end end
		for k, bd in pairs(Binds) do if typeof(bd) == "EnumItem" then cfg.Binds[k] = bd.Name end end
		writefile(CONFIG_PATH, HttpS:JSONEncode(cfg)); Notify("Конфиг сохранён", Th.Green)
	end)
end
local function LoadConfig()
	pcall(function()
		if typeof(readfile) ~= "function" or typeof(isfile) ~= "function" then Notify("readfile недоступен", Th.Sub); return end
		if not isfile(CONFIG_PATH) then Notify("Конфиг не найден", Th.Sub); return end
		local raw = readfile(CONFIG_PATH); if type(raw) ~= "string" or raw == "" then Notify("Конфиг пуст", Th.Sub); return end
		local cfg = HttpS:JSONDecode(raw); if type(cfg) ~= "table" then Notify("Ошибка конфига", Th.Sub); return end
		if type(cfg.Settings) == "table" then for k, v in pairs(cfg.Settings) do if S[k] ~= nil and IsJsonSafe(v) then S[k] = v end end end
		if type(cfg.Binds) == "table" then Binds = {}; for k, v in pairs(cfg.Binds) do if type(k) == "string" and type(v) == "string" then pcall(function() if Enum.KeyCode[v] then Binds[k] = Enum.KeyCode[v] end end) end end end
		if type(cfg.Modules) == "table" then for k, val in pairs(cfg.Modules) do local mod = Modules[k]; if mod and type(mod.set) == "function" and IsJsonSafe(val) then pcall(mod.set, val) end end end
		Notify("Конфиг загружен", Th.Green)
	end)
end

-- КРУЖОК + СВЕЧЕНИЕ
local Glow = New("Frame", {Size = UDim2.new(0, 68, 0, 68), Position = UDim2.new(0, 11, 0.24, 0), BackgroundColor3 = Th.Cyan, BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 29}, SG)
New("UICorner", {CornerRadius = UDim.new(1, 0)}, Glow)

local CI = New("TextButton", {Size = UDim2.new(0, 54, 0, 54), Position = UDim2.new(0, 18, 0.24, 0), BackgroundColor3 = Color3.fromRGB(18, 22, 32), BackgroundTransparency = 0.12, Text = CUSTOM_ICON ~= "" and "" or "✦", TextColor3 = Th.Cyan, Font = Enum.Font.GothamBold, TextSize = 22, ZIndex = 30}, SG)
New("UICorner", {CornerRadius = UDim.new(1, 0)}, CI)
local iS = New("UIStroke", {Color = Th.Cyan, Thickness = 1.8, Transparency = 0.15}, CI)
New("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 42, 58)), ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 18, 28))}), Rotation = 90}, CI)

if CUSTOM_ICON ~= "" then
	local img = New("ImageLabel", {Size = UDim2.new(1, -4, 1, -4), Position = UDim2.new(0, 2, 0, 2), BackgroundTransparency = 1, Image = CUSTOM_ICON, ScaleType = Enum.ScaleType.Crop, ZIndex = 31}, CI)
	New("UICorner", {CornerRadius = UDim.new(1, 0)}, img)
end

-- HUB STAGE
local HS = New("Frame", {Size = UDim2.new(0, 760, 0, 360), Position = UDim2.new(0.5, -380, 0.5, -170), BackgroundTransparency = 1, Visible = false, ZIndex = 10}, SG)
local HSc = New("UIScale", {Scale = 0.86}, HS)

local Shadow = New("Frame", {Size = UDim2.new(1, 14, 1, 2), Position = UDim2.new(0, -7, 0, 16), BackgroundColor3 = Color3.fromRGB(0, 0, 0), BackgroundTransparency = 0.6, BorderSizePixel = 0, ZIndex = 9}, HS)
New("UICorner", {CornerRadius = UDim.new(0, 18)}, Shadow)

local function FitS()
	local vp = Cam and Cam.ViewportSize or Vector2.new(1280, 720)
	return math.clamp(math.min((vp.X - 24) / 760, (vp.Y - 48) / 360, 1), 0.42, 1)
end
if Cam then
	Track(Cam:GetPropertyChangedSignal("ViewportSize"):Connect(function() if S.Open then HSc.Scale = FitS() end end))
end

local Dt = New("Folder", {Name = "Dots"}, HS)
local OrD = {}
for i = 1, 16 do
	local d = New("Frame", {Size = UDim2.new(0, math.random(5, 11), 0, math.random(5, 11)), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = (i % 2 == 0) and Th.Cyan or Th.Ice, BackgroundTransparency = 0.5, BorderSizePixel = 0, ZIndex = 8}, Dt)
	New("UICorner", {CornerRadius = UDim.new(1, 0)}, d)
	table.insert(OrD, {D = d, A = (i / 16) * math.pi * 2, Sp = (0.55 + math.random() * 0.75) * ((i % 2 == 0) and 1 or -1), Rx = 355 + math.random(-20, 24), Ry = 160 + math.random(-15, 20)})
end

local CR = New("Frame", {Size = UDim2.new(1, 0, 1, -60), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1, ZIndex = 12}, HS)
New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, Padding = UDim.new(0, 10)}, CR)
local AItems = {}; local ACols = {}
local SlD = nil
Track(UIS.InputChanged:Connect(function(i) if SlD and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then SlD(i.Position.X) end end))
Track(UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then SlD = nil end end))

local function Col(k, g)
	local baseCol = Th.Cyan
	local c = New("Frame", {Size = UDim2.new(0, 142, 1, 0), BackgroundColor3 = Th.Panel, BackgroundTransparency = 0.10, BorderSizePixel = 0, ZIndex = 12}, CR)
	New("UICorner", {CornerRadius = UDim.new(0, 12)}, c)
	New("UIStroke", {Color = Th.Br, Transparency = 0.55, Thickness = 1}, c)
	New("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Th.PanelTop), ColorSequenceKeypoint.new(1, Th.Panel)}), Rotation = 90}, c)

	local dot = New("Frame", {Size = UDim2.new(0, 6, 0, 6), Position = UDim2.new(0, 8, 0, 15), BackgroundColor3 = baseCol, BorderSizePixel = 0, ZIndex = 14}, c)
	New("UICorner", {CornerRadius = UDim.new(1, 0)}, dot)

	local h = New("TextLabel", {Size = UDim2.new(1, -22, 0, 28), Position = UDim2.new(0, 18, 0, 4), BackgroundTransparency = 1, Text = g .. "  " .. T(k), TextColor3 = Th.Txt, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 13}, c)

	local ln = New("Frame", {Size = UDim2.new(1, -16, 0, 1), Position = UDim2.new(0, 8, 0, 32), BackgroundColor3 = baseCol, BackgroundTransparency = 0.5, BorderSizePixel = 0, ZIndex = 13}, c)
	local lnGrad = New("UIGradient", {Color = ColorSequence.new({ColorSequenceKeypoint.new(0, baseCol), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 105, 180))}), Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1)})}, ln)

	table.insert(ACols, {K = k, H = h, G = g, Dot = dot, Line = ln, LineGrad = lnGrad})

	local sc = New("ScrollingFrame", {Size = UDim2.new(1, -10, 1, -38), Position = UDim2.new(0, 5, 0, 38), BackgroundTransparency = 1, ScrollBarThickness = 2, ScrollBarImageColor3 = Th.Br, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 13}, c)
	New("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, sc)

	local function Add(key, tog, init, cb, sl)
		local act = init or false
		local ct = New("Frame", {Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 14}, sc)
		local r = New("TextButton", {Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = act and Th.Act or Th.Row, BackgroundTransparency = act and 0.1 or 0.4, BorderSizePixel = 0, Text = "", ZIndex = 14}, ct)
		New("UICorner", {CornerRadius = UDim.new(0, 6)}, r)
		local lb = New("TextLabel", {Size = UDim2.new(1, -26, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = T(key), TextColor3 = act and Th.ActT or Th.Txt, Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 15}, r)
		local ar = New("TextLabel", {Size = UDim2.new(0, 18, 1, 0), Position = UDim2.new(1, -20, 0, 0), BackgroundTransparency = 1, Text = tog and (act and "•" or "›") or "→", TextColor3 = act and Th.ActT or Th.Sub, Font = Enum.Font.GothamBold, TextSize = 13, ZIndex = 15}, r)

		local sb, sbH, stw = nil, 30, nil
		if tog and sl then
			sb = New("Frame", {Size = UDim2.new(1, 0, 0, sbH), Position = UDim2.new(0, 0, 0, 26), BackgroundColor3 = Th.Panel, BackgroundTransparency = 0.15, BorderSizePixel = 0, ZIndex = 14}, ct)
			New("UICorner", {CornerRadius = UDim.new(0, 6)}, sb)
			New("UIStroke", {Color = Th.Br, Transparency = 0.6, Thickness = 1}, sb)
			local sL = New("TextLabel", {Size = UDim2.new(1, -12, 0, 13), Position = UDim2.new(0, 8, 0, 3), BackgroundTransparency = 1, Text = (sl.L or "V") .. ": " .. tostring(sl.D), TextColor3 = Th.Cyan, Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 15}, sb)
			local tk = New("TextButton", {Size = UDim2.new(1, -16, 0, 10), Position = UDim2.new(0, 8, 0, 16), BackgroundColor3 = Th.Panel, BackgroundTransparency = 0.2, BorderSizePixel = 0, Text = "", ZIndex = 15}, sb)
			New("UICorner", {CornerRadius = UDim.new(1, 0)}, tk)
			New("UIStroke", {Color = Th.Br, Transparency = 0.5, Thickness = 1}, tk)
			local ir = math.clamp((sl.D - sl.Mn) / math.max(sl.Mx - sl.Mn, 0.0001), 0, 1)
			local fl = New("Frame", {Size = UDim2.new(ir, 0, 1, 0), BackgroundColor3 = Th.Cyan, BorderSizePixel = 0, ZIndex = 16}, tk)
			New("UICorner", {CornerRadius = UDim.new(1, 0)}, fl)
			local function AX(px)
				local ap = tk.AbsolutePosition.X; local as = math.max(tk.AbsoluteSize.X, 1)
				local rr = math.clamp((px - ap) / as, 0, 1); local rv = sl.Mn + rr * (sl.Mx - sl.Mn)
				local stp = sl.S or 1; local sn = math.floor((rv / stp) + 0.5) * stp
				if sl.Dc then local m = 10 ^ sl.Dc; sn = math.floor(sn * m + 0.5) / m else sn = math.floor(sn + 0.5) end
				sn = math.clamp(sn, sl.Mn, sl.Mx)
				TS:Create(fl, TweenInfo.new(0.08), {Size = UDim2.new((sn - sl.Mn) / math.max(sl.Mx - sl.Mn, 0.0001), 0, 1, 0)}):Play()
				sL.Text = (sl.L or "V") .. ": " .. tostring(sn)
				if sl.C then pcall(sl.C, sn) end
			end
			tk.InputBegan:Connect(function(inp) if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then AX(inp.Position.X); SlD = AX end end)
		end

		local function Ref(anim)
			local tgtBg, tgtTr = act and Th.Act or Th.Row, act and 0.1 or 0.4
			local tgtTxt, tgtArr = act and Th.ActT or Th.Txt, act and Th.ActT or Th.Sub
			if anim then
				TS:Create(r, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {BackgroundColor3 = tgtBg, BackgroundTransparency = tgtTr}):Play()
				TS:Create(lb, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {TextColor3 = tgtTxt}):Play()
				TS:Create(ar, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {TextColor3 = tgtArr}):Play()
			else r.BackgroundColor3 = tgtBg; r.BackgroundTransparency = tgtTr; lb.TextColor3 = tgtTxt; ar.TextColor3 = tgtArr end
			if tog then ar.Text = act and "•" or "›" end
			if sb then
				local th = act and (26 + sbH + 2) or 26
				if stw then stw:Cancel() end
				stw = TS:Create(ct, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, th)}); stw:Play()
			end
		end

		local function SetState(val) act = val; Ref(true) end
		r.MouseEnter:Connect(function() if not act then TS:Create(r, TweenInfo.new(0.15), {BackgroundColor3 = Th.RowHover, BackgroundTransparency = 0.25}):Play() end end)
		r.MouseLeave:Connect(function() if not act then TS:Create(r, TweenInfo.new(0.15), {BackgroundColor3 = Th.Row, BackgroundTransparency = 0.4}):Play() end end)
		if act and sb then ct.Size = UDim2.new(1, 0, 0, 26 + sbH + 2) end
		local db = false
		r.Activated:Connect(function()
			if db then return end; db = true; task.delay(0.08, function() db = false end)
			if tog then act = not act; Ref(true); pcall(cb, act, SetState); pcall(Notify, T(key) .. (act and ": ON" or ": OFF"), act and Th.Cyan or Th.Sub)
			else pcall(cb, lb) end
		end)
		if tog then
			Modules[key] = {get = function() return act end, set = function(val) if act ~= val then act = val; Ref(true); pcall(cb, act, SetState) end end}
		end
		table.insert(AItems, {R = ct, L = lb, K = key})
	end
	return Add
end

-- SEARCH + STATUS
local SB = New("TextBox", {Size = UDim2.new(0, 240, 0, 28), Position = UDim2.new(0.5, -120, 1, -44), BackgroundColor3 = Th.Panel, BackgroundTransparency = 0.12, Text = "", PlaceholderText = T("Search"), TextColor3 = Th.Txt, PlaceholderColor3 = Th.Sub, Font = Enum.Font.GothamMedium, TextSize = 11, ClearTextOnFocus = false, ZIndex = 14}, HS)
New("UICorner", {CornerRadius = UDim.new(0, 14)}, SB)
New("UIStroke", {Color = Th.Br, Transparency = 0.4, Thickness = 1}, SB)
SB:GetPropertyChangedSignal("Text"):Connect(function()
	local q = string.lower(SB.Text or "")
	for _, e in ipairs(AItems) do local l = string.lower(T(e.K)); e.R.Visible = (q == "") or (string.find(l, q, 1, true) ~= nil) end
end)

local StatusLbl = New("TextLabel", {Size = UDim2.new(0, 260, 0, 16), Position = UDim2.new(0, 12, 1, -22), BackgroundTransparency = 1, Text = "FL Glass v2.5.1", TextColor3 = Color3.fromRGB(110, 125, 150), Font = Enum.Font.GothamMedium, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 15}, HS)

local LR = New("Frame", {Size = UDim2.new(0, 132, 0, 28), Position = UDim2.new(1, -146, 1, -44), BackgroundTransparency = 1, ZIndex = 14}, HS)
New("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Right, Padding = UDim.new(0, 4)}, LR)
local LBs = {}
local function AddL(cd)
	local b = New("TextButton", {Size = UDim2.new(0, 30, 1, 0), BackgroundColor3 = (Lang == cd) and Th.Act or Th.Row, BackgroundTransparency = (Lang == cd) and 0.1 or 0.4, BorderSizePixel = 0, Text = string.upper(cd), TextColor3 = (Lang == cd) and Th.ActT or Th.Sub, Font = Enum.Font.GothamBold, TextSize = 9, ZIndex = 15}, LR)
	New("UICorner", {CornerRadius = UDim.new(0, 5)}, b)
	b.MouseButton1Click:Connect(function()
		Lang = cd
		for c, bt in pairs(LBs) do TS:Create(bt, TweenInfo.new(0.15), {BackgroundColor3 = (c == cd) and Th.Act or Th.Row, TextColor3 = (c == cd) and Th.ActT or Th.Sub}):Play() end
		for _, it in ipairs(AItems) do if it.L then it.L.Text = T(it.K) end end
		for _, c in ipairs(ACols) do c.H.Text = c.G .. "  " .. T(c.K) end
		SB.PlaceholderText = T("Search"); STitle.Text = T("ScanTitle"); BTitle.Text = T("BindPanelTitle")
	end)
	LBs[cd] = b
end
AddL("ru"); AddL("en")

-- HUD / CHAT / FLIGHT / SPIDER / NOCLIP / FLING / ESP
local CH = New("Frame", {Size = UDim2.new(0, 7, 0, 7), Position = UDim2.new(0.5, -3.5, 0.5, -3.5), BackgroundColor3 = Th.Cyan, BorderSizePixel = 0, Visible = false, ZIndex = 7}, SG)
New("UICorner", {CornerRadius = UDim.new(1, 0)}, CH)
local ChH = New("Frame", {Size = UDim2.new(0, 16, 0, 2), Position = UDim2.new(0.5, -8, 0.5, -1), BackgroundColor3 = Th.Cyan, BorderSizePixel = 0, Visible = false, ZIndex = 7}, SG)
local ChV = New("Frame", {Size = UDim2.new(0, 2, 0, 16), Position = UDim2.new(0.5, -1, 0.5, -8), BackgroundColor3 = Th.Cyan, BorderSizePixel = 0, Visible = false, ZIndex = 7}, SG)
local ChC = New("Frame", {Size = UDim2.new(0, 24, 0, 24), Position = UDim2.new(0.5, -12, 0.5, -12), BackgroundTransparency = 1, Visible = false, ZIndex = 7}, SG)
New("UICorner", {CornerRadius = UDim.new(1, 0)}, ChC)
local ChSt = New("UIStroke", {Color = Th.Cyan, Thickness = 1.5}, ChC)
local function UpCH() local m = S.CHM; CH.Visible = S.CH and m == 1; ChH.Visible = S.CH and m == 2; ChV.Visible = S.CH and m == 2; ChC.Visible = S.CH and m == 3 end

local FOV = New("Frame", {Size = UDim2.new(0, S.FOVR * 2, 0, S.FOVR * 2), Position = UDim2.new(0.5, -S.FOVR, 0.5, -S.FOVR), BackgroundTransparency = 1, Visible = false, ZIndex = 6}, SG)
New("UICorner", {CornerRadius = UDim.new(1, 0)}, FOV)
local FSt = New("UIStroke", {Color = Th.Cyan, Thickness = 1.2, Transparency = 0.4}, FOV)
local function UpFOV() FOV.Size = UDim2.new(0, S.FOVR * 2, 0, S.FOVR * 2); FOV.Position = UDim2.new(0.5, -S.FOVR, 0.5, -S.FOVR); FOV.Visible = S.FOV end

local STB = New("TextLabel", {Size = UDim2.new(0, 160, 0, 28), Position = UDim2.new(1, -172, 0, 52), BackgroundColor3 = Th.Panel, BackgroundTransparency = 0.15, TextColor3 = Th.Txt, Font = Enum.Font.GothamBold, TextSize = 11, Visible = false, ZIndex = 15}, SG)
New("UICorner", {CornerRadius = UDim.new(0, 8)}, STB); New("UIStroke", {Color = Th.Br, Thickness = 1, Transparency = 0.4}, STB)

local WM = New("TextLabel", {Size = UDim2.new(0, 240, 0, 24), Position = UDim2.new(0, 10, 0, 52), BackgroundColor3 = Th.Panel, BackgroundTransparency = 0.2, TextColor3 = Th.Cyan, Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, Visible = false, ZIndex = 15}, SG)
New("UICorner", {CornerRadius = UDim.new(0, 6)}, WM); local WMSt = New("UIStroke", {Color = Th.Cyan, Transparency = 0.5, Thickness = 1}, WM)

local function SendC(m)
	if not m or m == "" then return end
	local sent = false
	pcall(function() if TCS and TCS.ChatVersion == Enum.ChatVersion.TextChatService then local ch = TCS:FindFirstChild("TextChannels") and TCS.TextChannels:FindFirstChild("RBXGeneral"); if ch then ch:SendAsync(m); sent = true end end end)
	if not sent then pcall(function() local ev = RepS:FindFirstChild("DefaultChatSystemChatEvents"); local req = ev and ev:FindFirstChild("SayMessageRequest"); if req then req:FireServer(m, "All") end end) end
end
local SpRun = false
local function SetSp(on) S.Spam = on; if on and not SpRun then SpRun = true; task.spawn(function() while S.Spam do SendC(S.SpamMsg); task.wait(math.max(S.SpamD, 0.6)) end SpRun = false end) end end

local CP = New("Frame", {Size = UDim2.new(0, 280, 0, 162), Position = UDim2.new(0.5, -140, 0.5, -81), BackgroundColor3 = Th.Panel, BackgroundTransparency = 0.02, BorderSizePixel = 0, Visible = false, ZIndex = 150}, SG)
New("UICorner", {CornerRadius = UDim.new(0, 12)}, CP); New("UIStroke", {Color = Th.Cyan, Thickness = 1.5, Transparency = 0.35}, CP)
Drag(CP, CP, nil, false)
New("TextLabel", {Size = UDim2.new(1, -40, 0, 32), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1, Text = T("Chat"), TextColor3 = Th.Cyan, Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 151}, CP)
local CC = New("TextButton", {Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(1, -34, 0, 3), BackgroundColor3 = Th.Row, BackgroundTransparency = 0.3, BorderSizePixel = 0, Text = "✕", TextColor3 = Th.Txt, Font = Enum.Font.GothamBold, TextSize = 12, ZIndex = 151}, CP)
New("UICorner", {CornerRadius = UDim.new(0, 5)}, CC); CC.MouseButton1Click:Connect(function() CP.Visible = false end)
local CI2 = New("TextBox", {Size = UDim2.new(1, -24, 0, 32), Position = UDim2.new(0, 12, 0, 40), BackgroundColor3 = Th.Row, BackgroundTransparency = 0.3, Text = "", PlaceholderText = T("Msg"), TextColor3 = Th.Txt, PlaceholderColor3 = Th.Sub, Font = Enum.Font.GothamMedium, TextSize = 12, ClearTextOnFocus = false, ZIndex = 151}, CP)
New("UICorner", {CornerRadius = UDim.new(0, 6)}, CI2)
local CSB = New("TextButton", {Size = UDim2.new(1, -24, 0, 30), Position = UDim2.new(0, 12, 0, 78), BackgroundColor3 = Th.Cyan, BackgroundTransparency = 0.15, BorderSizePixel = 0, Text = T("Send"), TextColor3 = Color3.fromRGB(10, 12, 18), Font = Enum.Font.GothamBold, TextSize = 11, ZIndex = 151}, CP)
New("UICorner", {CornerRadius = UDim.new(0, 6)}, CSB); CSB.MouseButton1Click:Connect(function() if CI2.Text ~= "" then SendC(CI2.Text); S.SpamMsg = CI2.Text; CI2.Text = "" end end)
local STog = New("TextButton", {Size = UDim2.new(1, -24, 0, 28), Position = UDim2.new(0, 12, 0, 114), BackgroundColor3 = Th.Row, BackgroundTransparency = 0.35, BorderSizePixel = 0, Text = T("ChatSpam") .. ": OFF", TextColor3 = Th.Txt, Font = Enum.Font.GothamBold, TextSize = 11, ZIndex = 151}, CP)
New("UICorner", {CornerRadius = UDim.new(0, 6)}, STog); STog.MouseButton1Click:Connect(function() S.Spam = not S.Spam; SetSp(S.Spam); STog.Text = T("ChatSpam") .. ": " .. (S.Spam and "ON" or "OFF"); STog.BackgroundColor3 = S.Spam and Th.Act or Th.Row end)

local FlyC = nil
local function SetFly(on)
	S.Fly = on
	pcall(function()
		local ch = LP.Character; local hr = ch and ch:FindFirstChild("HumanoidRootPart"); local hm = ch and ch:FindFirstChildOfClass("Humanoid")
		if FlyC then FlyC:Disconnect(); FlyC = nil end
		if hr then local o = hr:FindFirstChild("FL_BV"); if o then o:Destroy() end end
		if on and hr and hm then
			local bv = New("BodyVelocity", {Name = "FL_BV", MaxForce = Vector3.new(1e5, 1e5, 1e5), Velocity = Vector3.zero}, hr)
			FlyC = RS.RenderStepped:Connect(function()
				if not S.Fly or not hr or not hr.Parent then if FlyC then FlyC:Disconnect(); FlyC = nil end; if bv and bv.Parent then bv:Destroy() end; return end
				local mv = Vector3.zero
				if UIS:IsKeyDown(Enum.KeyCode.W) then mv = mv + Cam.CFrame.LookVector end
				if UIS:IsKeyDown(Enum.KeyCode.S) then mv = mv - Cam.CFrame.LookVector end
				if UIS:IsKeyDown(Enum.KeyCode.A) then mv = mv - Cam.CFrame.RightVector end
				if UIS:IsKeyDown(Enum.KeyCode.D) then mv = mv + Cam.CFrame.RightVector end
				if UIS:IsKeyDown(Enum.KeyCode.Space) then mv = mv + Vector3.new(0, 1, 0) end
				if mv.Magnitude < 0.1 and hm.MoveDirection.Magnitude > 0.1 then mv = Vector3.new(hm.MoveDirection.X, Cam.CFrame.LookVector.Y * 0.8, hm.MoveDirection.Z) end
				bv.Velocity = mv.Magnitude > 0.1 and (mv.Unit * S.FlyS) or Vector3.zero
			end)
		end
	end)
end

local spA, spAO, spL, spW = nil, nil, nil, false
local function ClSp()
	if spA then pcall(function() spA:Destroy() end); spA = nil end
	if spAO then pcall(function() spAO:Destroy() end); spAO = nil end
	if spL then pcall(function() spL:Destroy() end); spL = nil end
	local hm = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if hm then hm.AutoRotate = true end; spW = false
end
local function UpSp(ch, hr, hm)
	if not S.Spider then if spW then ClSp() end return end
	if not ch or not hr or not hm then return end
	local p = RaycastParams.new(); p.FilterType = Enum.RaycastFilterType.Exclude; p.FilterDescendantsInstances = {ch}
	local sd = (hm.MoveDirection.Magnitude > 0.1) and hm.MoveDirection.Unit or hr.CFrame.LookVector
	local h = workspace:Raycast(hr.Position, sd * 3.5, p)
	if h and math.abs(h.Normal.Y) < 0.5 then
		local wn = h.Normal.Unit; local md = hm.MoveDirection; if md.Magnitude < 0.1 then md = Vector3.new(0, 1, 0) end
		local cd = md - wn * md:Dot(wn); if cd.Magnitude < 0.1 then cd = Vector3.new(0, 1, 0) - wn * wn.Y end; if cd.Magnitude < 0.1 then cd = Vector3.new(0, 1, 0) end; cd = cd.Unit
		if not spA then spA = New("Attachment", {}, hr); spAO = New("AlignOrientation", {Attachment0 = spA, Mode = Enum.OrientationAlignmentMode.OneAttachment, MaxTorque = 1e7, RigidityEnabled = true}, hr); spL = New("LinearVelocity", {Attachment0 = spA, MaxForce = 1e5}, hr) end
		hm.AutoRotate = false; spAO.CFrame = CFrame.lookAt(Vector3.zero, cd, wn); spL.VectorVelocity = cd * 28; spW = true
	elseif spW then ClSp() end
end

local ncParts = {}
local function ClNoclip() for pt, orig in pairs(ncParts) do pcall(function() if pt and pt.Parent then pt.CanCollide = orig end end); ncParts[pt] = nil end end

local function FlingNear()
	local ch = LP.Character; local hr = ch and ch:FindFirstChild("HumanoidRootPart"); if not hr then return end
	local nr, mn = nil, 25
	for _, p in ipairs(Players:GetPlayers()) do if p ~= LP and p.Character then local th = p.Character:FindFirstChild("HumanoidRootPart"); if th then local d = (th.Position - hr.Position).Magnitude; if d < mn then mn = d; nr = th end end end end
	if not nr then Notify("Нет игроков рядом", Th.Sub); return end
	hr.CFrame = nr.CFrame * CFrame.new(0, 0, 1)
	local sc; local c = 0; sc = RS.Heartbeat:Connect(function() c = c + 1; if c > 60 or not hr or not hr.Parent then if sc then sc:Disconnect() end; return end; hr.CFrame = hr.CFrame * CFrame.Angles(0, math.rad(60), 0) end)
end

local sHeads = {}
local function ClHeads() for h, i in pairs(sHeads) do pcall(function() if h and h.Parent then h.Size = i.S; h.Transparency = i.T; h.CanCollide = i.C end end); sHeads[h] = nil end end
local eS = {}
local function ClESP(p) if eS[p] then pcall(function() if eS[p].H then eS[p].H:Destroy() end if eS[p].B then eS[p].B:Destroy() end if eS[p].HB then eS[p].HB:Destroy() end end); eS[p] = nil end end
local trS = {}
local function ClTr() for p, l in pairs(trS) do pcall(function() l:Remove() end); trS[p] = nil end end

local function UpTr()
	if not Cam then return end
	local vp = Cam.ViewportSize; local bt = Vector2.new(vp.X / 2, vp.Y)
	if not S.Tracers then if next(trS) ~= nil then ClTr() end return end
	for _, pl in ipairs(Players:GetPlayers()) do if pl ~= LP then
		local ch = pl.Character; local hr = ch and ch:FindFirstChild("HumanoidRootPart"); local hm = ch and ch:FindFirstChildOfClass("Humanoid")
		if hr and hm and hm.Health > 0 then
			if not trS[pl] then pcall(function() local l = Drawing.new("Line"); l.Thickness = 1.3; l.Color = Th.Cyan; trS[pl] = l end) end
			local l = trS[pl]; if l then local pos, os = Cam:WorldToViewportPoint(hr.Position); if os then pcall(function() l.From = bt; l.To = Vector2.new(pos.X, pos.Y); l.Color = Th.Cyan; l.Visible = true end) else pcall(function() l.Visible = false end) end end
		elseif trS[pl] then pcall(function() trS[pl]:Remove() end); trS[pl] = nil end
	end end
end

local function UpESP()
	if not Cam then return end
	for _, pl in ipairs(Players:GetPlayers()) do if pl ~= LP then
		local ch = pl.Character; local hr = ch and ch:FindFirstChild("HumanoidRootPart"); local hm = ch and ch:FindFirstChildOfClass("Humanoid")
		if S.ESP and ch and hr and hm and hm.Health > 0 then
			eS[pl] = eS[pl] or {}
			if not eS[pl].H or eS[pl].H.Parent ~= ch then if eS[pl].H then eS[pl].H:Destroy() end; eS[pl].H = New("Highlight", {FillColor = Th.Act, OutlineColor = Th.Txt, FillTransparency = 0.6}, ch) end
			if not eS[pl].B or eS[pl].B.Adornee ~= hr then
				if eS[pl].B then eS[pl].B:Destroy() end
				local bb = New("BillboardGui", {Adornee = hr, Size = UDim2.new(0, 120, 0, 22), StudsOffset = Vector3.new(0, 3, 0), AlwaysOnTop = true}, hr)
				New("TextLabel", {Name = "T", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, TextColor3 = Th.Txt, Font = Enum.Font.GothamBold, TextSize = 11}, bb)
				eS[pl].B = bb
			end
			local d = math.floor((Cam.CFrame.Position - hr.Position).Magnitude)
			local tl = eS[pl].B:FindFirstChild("T"); if tl then tl.Text = pl.Name .. " [" .. d .. "m]" end
		else ClESP(pl) end

		if S.HealthBar and ch and hr and hm and hm.Health > 0 then
			eS[pl] = eS[pl] or {}
			if not eS[pl].HB or eS[pl].HB.Adornee ~= hr then
				if eS[pl].HB then eS[pl].HB:Destroy() end
				local hb = New("BillboardGui", {Adornee = hr, Size = UDim2.new(0, 70, 0, 6), StudsOffset = Vector3.new(0, 3.6, 0), AlwaysOnTop = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, hr)
				local bg = New("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(20, 20, 28), BorderSizePixel = 0}, hb)
				New("UICorner", {CornerRadius = UDim.new(1, 0)}, bg)
				New("UIStroke", {Color = Color3.fromRGB(10, 10, 14), Thickness = 1}, bg)
				local fill = New("Frame", {Name = "Fill", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Th.Green, BorderSizePixel = 0, ZIndex = 2}, bg)
				New("UICorner", {CornerRadius = UDim.new(1, 0)}, fill)
				eS[pl].HB = hb
			end
			local fill = eS[pl].HB:FindFirstChild("Fill", true)
			if fill then
				local ratio = math.clamp(hm.Health / math.max(hm.MaxHealth, 1), 0, 1)
				fill.Size = UDim2.new(ratio, 0, 1, 0)
				if ratio > 0.6 then fill.BackgroundColor3 = Th.Green elseif ratio > 0.3 then fill.BackgroundColor3 = Th.Gold else fill.BackgroundColor3 = Th.Red end
			end
		elseif eS[pl] and eS[pl].HB then eS[pl].HB:Destroy(); eS[pl].HB = nil end
	end end
end

Track(Players.PlayerRemoving:Connect(function(p) ClESP(p); if trS[p] then pcall(function() trS[p]:Remove() end); trS[p] = nil end end))

local function BestT()
	if not (S.SilentAim or S.Trig) or not Cam then return nil end
	local ct = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)
	local bh = nil; local bd = S.FOVR
	for _, pl in ipairs(Players:GetPlayers()) do if pl ~= LP then
		local ch = pl.Character; local hd = ch and ch:FindFirstChild("Head"); local hm = ch and ch:FindFirstChildOfClass("Humanoid")
		if hd and hm and hm.Health > 0 and not (S.Team and LP.Team and pl.Team == LP.Team) then
			local pos, vs = Cam:WorldToViewportPoint(hd.Position)
			if vs then local d = (Vector2.new(pos.X, pos.Y) - ct).Magnitude
				if d < bd then
					local ok = true
					if S.Wall then local rp = RaycastParams.new(); rp.FilterType = Enum.RaycastFilterType.Exclude; rp.FilterDescendantsInstances = LP.Character and {LP.Character} or {}; local h = workspace:Raycast(Cam.CFrame.Position, hd.Position - Cam.CFrame.Position, rp); if h and not h.Instance:IsDescendantOf(ch) then ok = false end end
					if ok then bd = d; bh = hd end
				end
			end
		end
	end end
	return bh
end

local function IsAimingMobileOrPC()
	if UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then return true end
	local vp = Cam and Cam.ViewportSize or Vector2.new(1280, 720)
	for _, touch in ipairs(UIS:GetTouches()) do if touch.Position.X > vp.X * 0.5 then return true end end
	return false
end

local function HookResp()
	local ch = LP.Character; if not ch then return end; local hm = ch:FindFirstChildOfClass("Humanoid"); if not hm then return end
	hm.Died:Connect(function() if S.AutoResp then task.wait(0.5); pcall(function() LP:LoadCharacter() end) end end)
end
Track(LP.CharacterAdded:Connect(function()
	task.wait(0.6); pcall(HookResp)
	if S.Fly then SetFly(true) end
	if S.ZG then pcall(function() workspace.Gravity = 38 end) end
	if S.FB then pcall(function() L.Brightness = 2; L.GlobalShadows = false end) end
	if S.NoFog then pcall(function() L.FogEnd = 100000 end) end
end))

local function AppTh(i)
	ThIdx = i; local p = Pal[i]; if not p then return end; Th.Cyan = p.c
	iS.Color = p.c; CI.TextColor3 = p.c; CH.BackgroundColor3 = p.c; ChH.BackgroundColor3 = p.c; ChV.BackgroundColor3 = p.c; ChSt.Color = p.c; FSt.Color = p.c; WM.TextColor3 = p.c; WMSt.Color = p.c; Glow.BackgroundColor3 = p.c
	for _, col in ipairs(ACols) do
		if col.Dot then pcall(function() col.Dot.BackgroundColor3 = p.c end) end
		if col.Line then pcall(function() col.Line.BackgroundColor3 = p.c end) end
		if col.LineGrad then pcall(function()
			col.LineGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, p.c), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 105, 180))})
		end) end
	end
	for _, l in pairs(trS) do pcall(function() l.Color = p.c end) end
end

-- COLUMNS (единый акцент)
local AddC = Col("Combat", "⚔")
local AddM = Col("Move", "⚡")
local AddR = Col("Render", "👁")
local AddP = Col("Player", "👤")
local AddX = Col("Misc", "⚙")

-- MODULES
AddC("SilentAim", true, false, function(v) S.SilentAim = v end)
AddC("TriggerBot", true, false, function(v) S.Trig = v end)
AddC("Fling", false, false, function() FlingNear() end)
AddC("WallCheck", true, true, function(v) S.Wall = v end)
AddC("TeamCheck", true, true, function(v) S.Team = v end)
AddC("HitBox", true, false, function(v) S.HitBox = v; if not v then ClHeads() end end, {L = "Size", Mn = 2, Mx = 25, S = 1, D = S.BoxSize, C = function(v) S.BoxSize = v end})
AddC("BoxSize", false, false, function(l) S.BoxSize = (S.BoxSize == 6) and 10 or 6; if l then l.Text = T("BoxSize") .. ": " .. S.BoxSize end end)
AddC("FOVRing", true, false, function(v) S.FOV = v; UpFOV() end, {L = "FOV", Mn = 40, Mx = 240, S = 5, D = S.FOVR, C = function(v) S.FOVR = v; UpFOV() end})

AddM("Speed", true, false, function(v) S.Speed = v; if not v then St.TWS = 16 end end, {L = "Speed", Mn = 16, Mx = 200, S = 2, D = S.WS, C = function(v) S.WS = v; St.TWS = v end})
AddM("HighJump", true, false, function(v) S.HJ = v end, {L = "Jump", Mn = 50, Mx = 300, S = 5, D = S.JP, C = function(v) S.JP = v end})
AddM("BunnyHop", true, false, function(v) S.BH = v; if not v then St.BH.sp = 16; local hm = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if hm then hm.WalkSpeed = 16 end end end)
AddM("Flight", true, false, function(v) SetFly(v) end, {L = "Fly", Mn = 20, Mx = 180, S = 5, D = S.FlyS, C = function(v) S.FlyS = v end})
AddM("Noclip", true, false, function(v) S.Noclip = v; if not v then ClNoclip() end end)
AddM("SpiderClimb", true, false, function(v) S.Spider = v; if not v then ClSp() end end)
AddM("InfJump", true, false, function(v) S.InfJ = v end)
AddM("ZeroGravity", true, false, function(v) S.ZG = v; pcall(function() workspace.Gravity = v and 38 or OrigL.Gravity end) end)

AddR("ESP", true, false, function(v) S.ESP = v; if not v then for p in pairs(eS) do ClESP(p) end end end)
AddR("HealthBar", true, false, function(v) S.HealthBar = v; if not v then for p in pairs(eS) do if eS[p] and eS[p].HB then eS[p].HB:Destroy(); eS[p].HB = nil end end end end)
AddR("Tracers", true, false, function(v) S.Tracers = v; if not v then ClTr() end end)
AddR("Crosshair", true, false, function(v) S.CH = v; UpCH() end)
AddR("CrosshairStyle", false, false, function(l) S.CHM = S.CHM + 1; if S.CHM > 3 then S.CHM = 1 end; local nm = {"Dot", "Cross", "Circle"}; if l then l.Text = T("CrosshairStyle") .. ": " .. nm[S.CHM] end; UpCH() end)
AddR("StatsHUD", true, false, function(v) S.Stats = v; STB.Visible = v end)
AddR("Watermark", true, false, function(v) S.WM = v; WM.Visible = v end)
AddR("BigHead", true, false, function(v)
	S.BigHead = v; local ch = LP.Character; local hd = ch and ch:FindFirstChild("Head")
	if hd then local m = hd:FindFirstChild("FL_BH"); if v then if not m then New("SpecialMesh", {Name = "FL_BH", Scale = Vector3.new(3, 3, 3)}, hd) end elseif m then m:Destroy() end end
end)
AddR("FullBright", true, false, function(v) S.FB = v; pcall(function() L.Brightness = v and 2 or OrigL.Brightness; L.GlobalShadows = v and false or OrigL.GlobalShadows end) end)
AddR("NoFog", true, false, function(v) S.NoFog = v; pcall(function() L.FogEnd = v and 100000 or OrigL.FogEnd end) end)

AddP("AntiVoid", true, false, function(v) S.AntiVoid = v end)
AddP("AntiFling", true, false, function(v) S.AntiFling = v end)
AddP("AutoRespawn", true, false, function(v) S.AutoResp = v; if v then pcall(HookResp) end end)
AddP("AntiAFK", true, true, function(v) S.AFK = v end)
AddP("SpinBot", true, false, function(v) S.Spin = v end, {L = "Spin", Mn = 1, Mx = 80, S = 1, D = S.SpinS, C = function(v) S.SpinS = v end})
AddP("TPForward", false, false, function() local hr = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if hr and Cam then hr.CFrame = hr.CFrame + Cam.CFrame.LookVector * 30 end end)
AddP("TPUp", false, false, function() local hr = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if hr then hr.CFrame = hr.CFrame + Vector3.new(0, 25, 0) end end)
AddP("TPNearest", false, false, function()
	local hr = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if not hr then return end
	local b, md = nil, math.huge
	for _, p in ipairs(Players:GetPlayers()) do if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then local d = (p.Character.HumanoidRootPart.Position - hr.Position).Magnitude; if d < md then md = d; b = p.Character.HumanoidRootPart end end end
	if b then hr.CFrame = b.CFrame * CFrame.new(0, 0, 3) end
end)
AddP("SaveSpot", false, false, function(l) local hr = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if hr then S.SavedCF = hr.CFrame; if l then l.Text = "✓" end end end)
AddP("LoadSpot", false, false, function(l) local hr = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if hr and S.SavedCF then hr.CFrame = S.SavedCF; if l then l.Text = "✓" end end end)
AddP("Respawn", false, false, function() local hm = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if hm then hm.Health = 0 end end)

AddX("Chat", false, false, function() CP.Visible = not CP.Visible end)
AddX("AutoClicker", true, false, function(v) S.AutoClick = v end)
AddX("VulnScanner", true, false, function(v, setState) S.Vuln = v; if v then RunScan(setState) end end)
AddX("ShowVulnResults", false, false, function() if #VRes > 0 then FillScan(); SPanel.Visible = not SPanel.Visible else Notify("Нет данных", Th.Sub) end end)
AddX("Keybinds", false, false, function() RefreshBinds(); BPanel.Visible = not BPanel.Visible end)
AddX("SaveConfig", false, false, function() SaveConfig() end)
AddX("LoadConfig", false, false, function() LoadConfig() end)
AddX("Theme", false, false, function(l) local n = ThIdx + 1; if n > #Pal then n = 1 end; AppTh(n); if l then l.Text = T("Theme") .. ": " .. Pal[n].n end end)
AddX("PinMenu", true, false, function(v) S.Pin = v end)
AddX("Rejoin", false, false, function() TP:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end)
AddX("ServerHop", false, false, function() TP:Teleport(game.PlaceId, LP) end)
AddX("CopyPos", false, false, function(l) local hr = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); if hr and typeof(setclipboard) == "function" then local p = hr.Position; setclipboard(string.format("%.1f, %.1f, %.1f", p.X, p.Y, p.Z)); if l then l.Text = "✓" end end end)
AddX("Unload", false, false, function()
	S.Open = false; S.Fly = false; S.Spam = false; S.Noclip = false; S.HitBox = false; S.ESP = false; S.Tracers = false; S.HealthBar = false
	SetFly(false); ClSp(); ClNoclip(); ClHeads(); ClTr(); SetSp(false)
	for p in pairs(eS) do ClESP(p) end
	pcall(function() workspace.Gravity = OrigL.Gravity; L.Brightness = OrigL.Brightness; L.GlobalShadows = OrigL.GlobalShadows; L.FogEnd = OrigL.FogEnd; local hm = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if hm then hm.WalkSpeed = 16; hm.JumpPower = 50 end end)
	for _, c in ipairs(Conns) do pcall(function() c:Disconnect() end) end
	table.clear(Conns); if Blur then pcall(function() Blur:Destroy() end) end; if SG then pcall(function() SG:Destroy() end) end; if N then pcall(function() N:Destroy() end) end
end)

-- TOGGLE
local function Toggle()
	S.Open = not S.Open; local t = FitS()
	if S.Open then
		HS.Visible = true; HSc.Scale = t * 0.86
		TS:Create(HSc, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = t}):Play()
		TS:Create(Blur, TweenInfo.new(0.3), {Size = 14}):Play()
		TS:Create(Glow, TweenInfo.new(0.3), {BackgroundTransparency = 0.65, Size = UDim2.new(0, 74, 0, 74), Position = UDim2.new(0, 8, 0.24, 0)}):Play()
	else
		local tw = TS:Create(HSc, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = t * 0.86})
		tw:Play(); tw.Completed:Connect(function() if not S.Open then HS.Visible = false end end)
		TS:Create(Blur, TweenInfo.new(0.3), {Size = 0}):Play()
		TS:Create(Glow, TweenInfo.new(0.3), {BackgroundTransparency = 0.82, Size = UDim2.new(0, 68, 0, 68), Position = UDim2.new(0, 11, 0.24, 0)}):Play()
	end
end
Drag(CI, CI, Toggle, false); Drag(HS, HS, nil, true)

Track(UIS.InputBegan:Connect(function(i, p)
	if p then return end
	if BindWait then
		if i.KeyCode == Enum.KeyCode.Escape then BindWait = nil; RefreshBinds(); return end
		if i.KeyCode == Enum.KeyCode.Backspace or i.KeyCode == Enum.KeyCode.Delete then Binds[BindWait] = nil
		elseif i.KeyCode ~= Enum.KeyCode.Unknown then Binds[BindWait] = i.KeyCode end
		local key = BindWait; BindWait = nil; RefreshBinds()
		Notify(T(key) .. " → " .. (Binds[key] and Binds[key].Name or "—"), Th.Cyan)
		pcall(function() if typeof(writefile) == "function" then local s = {}; for k, bd in pairs(Binds) do if typeof(bd) == "EnumItem" then s[k] = bd.Name end end; writefile("fl_binds.json", HttpS:JSONEncode(s)) end end)
		return
	end
	for modKey, bd in pairs(Binds) do
		if bd == i.KeyCode then
			local mod = Modules[modKey]
			if mod then local newVal = not mod.get(); pcall(mod.set, newVal); pcall(Notify, T(modKey) .. (newVal and ": ON" or ": OFF"), newVal and Th.Cyan or Th.Sub) end
			break
		end
	end
	if i.KeyCode == Enum.KeyCode.RightShift then Toggle() end
end))

pcall(function()
	if typeof(readfile) == "function" and typeof(isfile) == "function" and isfile("fl_binds.json") then
		local s = HttpS:JSONDecode(readfile("fl_binds.json"))
		if type(s) == "table" then for k, v in pairs(s) do if type(k) == "string" and type(v) == "string" then pcall(function() if Enum.KeyCode[v] then Binds[k] = Enum.KeyCode[v] end end) end end end
	end
end)

Track(LP.Idled:Connect(function() if S.AFK then pcall(function() VU:CaptureController(); VU:ClickButton2(Vector2.zero) end) end end))
Track(UIS.JumpRequest:Connect(function() if S.InfJ then pcall(function() local hm = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if hm then hm:ChangeState(Enum.HumanoidStateType.Jumping) end end) end end))

local clA = 0
Track(RS.Stepped:Connect(function(_, dt)
	pcall(function()
		local ch = LP.Character; local hm = ch and ch:FindFirstChildOfClass("Humanoid"); local hr = ch and ch:FindFirstChild("HumanoidRootPart")
		if hm then
			St.TWS = S.Speed and S.WS or 16
			if S.BH then
				local bh = St.BH; bh.cd = math.max(bh.cd - dt, 0); local og = hm.FloorMaterial ~= Enum.Material.Air; local mv = hm.MoveDirection.Magnitude > 0.1
				if og and mv and bh.cd <= 0 and hm:GetState() ~= Enum.HumanoidStateType.Jumping then
					hm:ChangeState(Enum.HumanoidStateType.Jumping); bh.sp = math.min(bh.sp + bh.ac * (0.8 + math.random() * 0.4), bh.max); hm.WalkSpeed = hm.WalkSpeed + (bh.sp - hm.WalkSpeed) * 0.35; bh.cd = 0.28 + math.random() * 0.08; bh.lt = tick()
				elseif not mv or (tick() - bh.lt > 1.5) then bh.sp = math.max(bh.sp - bh.dc * dt, 16); hm.WalkSpeed = hm.WalkSpeed + (bh.sp - hm.WalkSpeed) * 0.1 end
			else
				local df = St.TWS - St.CWS
				if math.abs(df) > 0.1 then St.CWS = St.CWS + df * math.min(dt * 4, 1); hm.WalkSpeed = St.CWS elseif math.abs(hm.WalkSpeed - St.TWS) > 0.5 then hm.WalkSpeed = St.TWS end
			end
			if S.HJ then hm.UseJumpPower = true; hm.JumpPower = S.JP elseif hm.JumpPower > 50 then hm.JumpPower = 50 end
		end
		if hr and hm then UpSp(ch, hr, hm) end
		if S.Noclip and ch then for _, pt in ipairs(ch:GetDescendants()) do if pt:IsA("BasePart") then if ncParts[pt] == nil then ncParts[pt] = pt.CanCollide end; pt.CanCollide = false end end end
		if S.AntiVoid and hr then if hr.Position.Y > -30 then S.LastSafe = hr.CFrame elseif hr.Position.Y < -50 and S.LastSafe then hr.CFrame = S.LastSafe end end
		if S.AntiFling and ch then for _, pt in ipairs(ch:GetDescendants()) do if pt:IsA("BasePart") and pt.AssemblyLinearVelocity.Magnitude > 150 then pt.AssemblyLinearVelocity = Vector3.zero; pt.AssemblyAngularVelocity = Vector3.zero end end end
		if S.Spin and hr then hr.CFrame = hr.CFrame * CFrame.Angles(0, math.rad(S.SpinS), 0) end
		if S.HitBox then for _, pl in ipairs(Players:GetPlayers()) do if pl ~= LP and not (S.Team and LP.Team and pl.Team == LP.Team) then local hd = pl.Character and pl.Character:FindFirstChild("Head"); if hd and hd:IsA("BasePart") then if not sHeads[hd] then sHeads[hd] = {S = hd.Size, T = hd.Transparency, C = hd.CanCollide} end; hd.Size = Vector3.new(S.BoxSize, S.BoxSize, S.BoxSize); hd.Transparency = 0.6; hd.CanCollide = false end end end end
		if S.AutoClick and Cam then clA = clA + dt; if clA >= 0.1 then clA = 0; pcall(function() VU:CaptureController(); VU:ClickButton1(Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)) end) end end
	end)
end))

local eA, trA, tCd = 0, 0, 0
Track(RS.RenderStepped:Connect(function(dt)
	pcall(function()
		Cam = workspace.CurrentCamera
		if HS.Visible then for _, it in ipairs(OrD) do it.A = it.A + it.Sp * dt; it.D.Position = UDim2.new(0.5, math.cos(it.A) * it.Rx, 0.5, math.sin(it.A) * it.Ry) end end
		if S.Stats then STB.Text = "FPS: " .. math.floor(1 / math.max(dt, 0.0001)) .. " | Ping: " .. math.floor(LP:GetNetworkPing() * 1000) .. "ms" end
		if S.WM then WM.Text = "  ✦ FL Glass | " .. LP.Name .. " | " .. os.date("%H:%M:%S") end
		StatusLbl.Text = "FL Glass v2.5.1 • Job: " .. tostring(game.JobId):sub(1, 8) .. " • Ping: " .. math.floor(LP:GetNetworkPing() * 1000) .. "ms"
		eA = eA + dt; if eA >= 0.12 then eA = 0; UpESP() end
		trA = trA + dt; if trA >= 0.05 then trA = 0; pcall(UpTr) end
		local bh = BestT()
		if bh and Cam then
			if S.SilentAim and IsAimingMobileOrPC() then Cam.CFrame = Cam.CFrame:Lerp(CFrame.new(Cam.CFrame.Position, bh.Position), 0.35) end
			tCd = math.max(tCd - dt, 0)
			if S.Trig and tCd <= 0 then local pos = Cam:WorldToViewportPoint(bh.Position); local d = (Vector2.new(pos.X, pos.Y) - Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)).Magnitude; if d <= 30 then tCd = 0.18; VU:CaptureController(); VU:ClickButton1(Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)) end end
		end
	end)
end))

pcall(HookResp)
Notify("FL HUB v2.5.1 LOADED", Th.Green)
