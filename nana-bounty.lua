--đang lỗi nếu thấy lỗi thì tự fix
local fn8, StarterGui, sendnoti, v78, v80, playerSetting, v81
local Players, VirtualUser, HttpService, RunService

do
	local v84, v85

	do
		do
			local CoreGui = game:GetService("CoreGui")
			local screenGui = Instance.new("ScreenGui")
			screenGui.Name = "NaNaCopyButton"
			screenGui.ResetOnSpawn = false
			screenGui.Parent = CoreGui
			local textButton = Instance.new("TextButton")
			textButton.Name = "CopyButton"
			textButton.Parent = screenGui
			textButton.AnchorPoint = Vector2.new(1, 0)
			textButton.Size = UDim2.new(0, 100, 0, 38)
			textButton.Position = UDim2.new(1, -12, 0, 55)
			textButton.BackgroundColor3 = Color3.fromRGB(255, 170, 200)
			textButton.BackgroundTransparency = 0.15
			textButton.BorderSizePixel = 0
			textButton.Text = "join discord"
			textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
			textButton.TextSize = 16
			textButton.Font = Enum.Font.GothamBold
			local uiCorner = Instance.new("UICorner")
			uiCorner.CornerRadius = UDim.new(0, 10)
			uiCorner.Parent = textButton
			local uiStroke = Instance.new("UIStroke")
			uiStroke.Color = Color3.fromRGB(255, 130, 180)
			uiStroke.Thickness = 1.5
			uiStroke.Parent = textButton

			textButton.MouseButton1Click:Connect(function()
				if setclipboard then
					setclipboard("https://discord.gg/cZbkaZKK4T")
					textButton.Text = "đã copy link"
					task.wait(1)
					textButton.Text = "join discord"
				else
					textButton.Text = "yamate"
					task.wait(1)
					textButton.Text = "join discord"
				end
			end)
		end

		local v87

		do
			local v88 = v77
			local v93 = syn and syn.request or http_request or request or http and http.request

			fn8 = function(arg, arg2)
				local flag13 = type(v93) ~= "function"
				if flag13 or type(arg) ~= "string" or arg == "" then
					return false
				end

				local function fn10()
					return v93({
						Url = arg,
						Method = "POST",
						Headers = { ["Content-Type"] = "application/json" },
						Body = game:GetService("HttpService"):JSONEncode(arg2),
					})
				end

				local v94 = pcall
				local v95, v96 = v94(fn10)
				local v97 = v95

				if v95 then
					local flag15 = type(v96) == "table"
					local v99 = flag15

					if flag15 then
						local v100 = tonumber
						local statusCode = v96.StatusCode
						v99 = v100(statusCode or v96.Status)
					end

					v97 = v99
				end

				local v98 = v97
				if not v98 or v98 < 200 or v98 >= 300 then
					warn("[nana hub] Progress webhook failed (HTTP " .. tostring(v98 or "unavailable") .. ")")
					return false
				end
				return true
			end

			local genv = getgenv()
			local n_8 = 4
			local vapeHunterCapeController = genv.VapeHunterCapeController
			local v94 = v88
			local flag14 = not vapeHunterCapeController or vapeHunterCapeController.Version ~= n_8
			v87 = v94

			if flag14 then
				if vapeHunterCapeController then
					vapeHunterCapeController.equipped = false
				end

				local vapeHunterCapeController2 = { Version = n_8, equipped = false, nextInventory = 0, nextEquip = 0 }

				local bonuses = {
					["Pilot Helmet"] = 130,
					["Hunter Cape (Black)"] = 80,
					["Hunter Cape (Green)"] = 80,
					["Hunter Cape (Red)"] = 80,
					["Bandanna (Black)"] = 80,
					["Bandanna (Green)"] = 80,
					["Bandanna (Red)"] = 80,
					["Dojo Belt (Black)"] = 80,
					["Headband (Black)"] = 70,
					["Dojo Belt (Red)"] = 60,
					["Headband (Red)"] = 60,
					["Jaw Shield"] = 50,
					["Pretty Helmet"] = 50,
					["Shark Tooth Necklace"] = 50,
					["Tooth Necklace"] = 50,
					["Dino Hood"] = 50,
					["Easter Bunny Cape"] = 50,
					["Frosty Helmet"] = 50,
					["Dojo Belt (Purple)"] = 40,
					["Headband (Purple)"] = 40,
					["Ghoul Mask"] = 35,
					["Dojo Belt (Blue)"] = 30,
					["Headband (Blue)"] = 30,
					["Santa Hat"] = 30,
					["Kitsune Ribbon"] = 30,
					["Divine Cloak"] = 30,
					["Oni Helmet"] = 30,
					["Swan Glasses"] = 25,
					["Feathered Visage"] = 25,
					["Dojo Belt (Green)"] = 20,
					["Headband (Green)"] = 20,
					["Elf Hat"] = 20,
					["Peppermint Helmet"] = 20,
					["Pumpkin Mask"] = 20,
					["Red Ribbon"] = 20,
					["Cool Shades"] = 17.5,
					["Dojo Belt (Yellow)"] = 15,
					["Dojo Belt (Orange)"] = 15,
					["Headband (Yellow)"] = 15,
					["Headband (Orange)"] = 15,
					["Cupid's Top Hat"] = 14,
					["Romantic Bouquet"] = 14,
					["Dojo Belt (White)"] = 10,
					["Headband (White)"] = 10,
				}

				local tbl4 = {}
				local v95 = bonuses

				for v98 in pairs(bonuses) do
					table.insert(tbl4, v98)
				end

				table.sort(tbl4, function(arg, arg2)
					if bonuses[arg] == bonuses[arg2] then
						local pos = arg:find("Hunter Cape", 1, true)
						if pos ~= nil ~= (arg2:find("Hunter Cape", 1, true) ~= nil) then
							return pos ~= nil
						end
						return arg < arg2
					end

					return bonuses[arg] > bonuses[arg2]
				end)

				vapeHunterCapeController2.Bonuses = bonuses
				local module = nil
				local KEYS = nil
				local module2 = nil
				genv.VapeHunterCapeController = vapeHunterCapeController2

				local function vapeHunterTweenSpeed(arg)
					return vapeHunterCapeController2.equipped and 325 or arg
				end

				genv.VapeHunterTweenSpeed = vapeHunterTweenSpeed

				local function fn10(arg)
					local ReplicatedStorage_ = game:GetService("ReplicatedStorage")
					local itemReplicationService = ReplicatedStorage_:FindFirstChild("ItemReplicationService")
					local flag15 = not itemReplicationService
					local itemConfig = ReplicatedStorage_:FindFirstChild("ItemConfig")
					local flag16 = flag15
					local v99 = itemConfig

					if not flag15 then
						flag16 = not v99 or not itemReplicationService:FindFirstChild("KEYS")
					end

					if flag16 then
						return nil
					end
					module = module or require(itemReplicationService)
					KEYS = KEYS or require(itemReplicationService.KEYS)
					module2 = module2 or require(v99)
					if module.IsInitialized == false then
						return nil
					end
					local items = pcall

					local v100 = table.pack(items(function()
						return module:GetItems(KEYS.QUANTITY)
					end))

					local v101 = v100[2]

					if not v100[1] or type(v101) ~= "table" or next(v101) == nil then
						local userCache = module._UserCache or module.UserCache
						local v102 = userCache and userCache[arg.UserId]

						if v102 then
							items = v102:GetItems(KEYS.QUANTITY)
							v101 = items
						end
					end

					if type(v101) ~= "table" then
						return nil
					end
					local tbl5 = {}

					for v104, v105 in pairs(v101) do
						local v106 = v105
						local flag19 = v106.ItemId and (tonumber(v106.Value) or 0) > 0

						if flag19 then
							local ok2, result = pcall(function()
								return module2.match(v106.ItemId):unwrap()
							end)

							flag19 = ok2 and result

							if flag19 then
								local v109 = items
								local index = result.Index or {}
								local display = result.Display
								local v110 = v109
								local tbl6 = display
								local v111 = v110

								if not display then
									tbl6 = {}
								end

								items = v111

								for v114, v115 in pairs({ index.DebugLabel, index.StorageKey, tbl6.Name }) do
									if type(v115) == "string" then
										local str6 = v115:gsub("%s*%[.-%]%s*$", "")

										if v95[str6] then
											tbl5[str6] = v106
										end
									end
								end

								flag19 = nil
							end
						end
					end

					for v107, v108 in ipairs(tbl4) do
						if tbl5[v108] then
							return v108, tbl5[v108]
						end
					end
				end

				local function fn11()
					local localPlayer2 = game:GetService("Players").LocalPlayer
					local character = localPlayer2 and localPlayer2.Character
					local humanoid = character and character:FindFirstChildOfClass("Humanoid")
					vapeHunterCapeController2.equipped = false
					if not humanoid or humanoid.Health <= 0 then
						return
					end
					local accessory = nil
					local v99 = ipairs

					for v102, v103 in v99(character:GetChildren()) do
						if v95[v103.Name] and not v103:IsA("Tool") or v103:IsA("StringValue") and v95[v103.Value] then
							local value = v95[v103.Name] and v103.Name or v103.Value

							if not accessory or bonuses[value] > bonuses[accessory] then
								v99 = value
								accessory = v99
							end
						end
					end

					local v103 = v99
					local data = localPlayer2:FindFirstChild("Data")
					local accessory2 = data and data:FindFirstChild("Accessory")
					local v105 = v103
					local isStringValue = accessory2 and accessory2:IsA("StringValue") and v95[accessory2.Value]
					local v106 = v105

					if isStringValue then
						accessory = accessory2.Value
					end

					local ReplicatedStorage_ = game:GetService("ReplicatedStorage")
					local v107 = v106
					local itemReplicationService = ReplicatedStorage_:FindFirstChild("ItemReplicationService")
					local itemConfig = ReplicatedStorage_:FindFirstChild("ItemConfig")
					local v108 = itemReplicationService and itemConfig and itemReplicationService:FindFirstChild("KEYS")
					local v109 = v107

					if v108 then
						local module3 = module
						local v110 = v109

						if not module then
							module3 = require(itemReplicationService)
						end

						local v111 = v110
						module = module3
						KEYS = KEYS or require(itemReplicationService.KEYS)
						local v112 = v111
						local module4 = module2
						local v113 = v112

						if not module2 then
							module4 = require(itemConfig)
						end

						module2 = module4
						v109 = v113

						if module.IsInitialized ~= false then
							local v114 = v109
							local userCache = module._UserCache or module.UserCache
							local v115 = v114
							local v116 = userCache
							local v117 = v115

							if userCache then
								v116 = userCache[localPlayer2.UserId]
							end

							local items = v116
							local v118 = v117

							if v116 then
								items = v116:GetItems(KEYS.IS_EQUIPPED)
							end

							local items2 = items or module:GetItems(KEYS.IS_EQUIPPED)
							local v120 = v118
							local v121 = pairs
							local tbl5 = items2 or {}
							v109 = v120
							local v122 = table.pack(v121(tbl5))
							local v123 = v122[2]
							local v124 = v122[1]
							local v125 = v122[3]

							while true do
								local v126
								v125, v126 = v124(v123, v125)

								if v125 then
									local v127 = v126

									if v127.Value == true then
										local ok2, result = pcall(function()
											return module2.match(v127.ItemId):unwrap()
										end)

										local v128 = v109
										local v129 = ok2 and result and result.Index and result.Index.StorageKey
										local v131 = v128
										local v132 = v129 and v95[v129] and (not accessory or bonuses[v129] > bonuses[accessory])
										v109 = v131

										if v132 then
											accessory = v129
										end

										v122 = nil
									end
								else
									break
								end
							end
						end
					end

					local v110 = v109
					vapeHunterCapeController2.equipped = accessory ~= nil
					vapeHunterCapeController2.Accessory = accessory
					local v111 = vapeHunterCapeController2
					local v112 = accessory and bonuses[accessory]
					local v113 = v110
					v111.MovementBonus = v112 or 0
					vapeHunterCapeController2.LastError = nil
					local nextEquip = vapeHunterCapeController2.nextEquip
					if os.clock() < nextEquip then
						return
					end
					local backpack = localPlayer2:FindFirstChild("Backpack")

					for v116, v117 in ipairs(tbl4) do
						local v118 = backpack
						local v119 = v113

						if backpack then
							v118 = backpack:FindFirstChild(v117)
						end

						local v121 = v118 or character:FindFirstChild(v117)
						local v123 = v119
						local v124 = v121 and v121:IsA("Tool") and (not accessory or bonuses[v117] > bonuses[accessory])
						v113 = v123

						if v124 then
							vapeHunterCapeController2.nextEquip = os.clock() + 3
							humanoid:EquipTool(v121)
							return
						end
					end

					local nextInventory = vapeHunterCapeController2.nextInventory
					if os.clock() < nextInventory then
						return
					end
					vapeHunterCapeController2.nextInventory = os.clock() + 5
					local v117, v118 = fn10(localPlayer2)
					if genv.VapeHunterCapeController ~= vapeHunterCapeController2 or localPlayer2.Character ~= character then
						return
					end
					vapeHunterCapeController2.OwnedCape = v117
					if not v117 or accessory and bonuses[v117] <= bonuses[accessory] then
						return
					end
					local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
					local commF = remotes and remotes:FindFirstChild("CommF_")
					if not commF then
						return
					end
					vapeHunterCapeController2.nextEquip = os.clock() + 3
					local networkedUID = v118 and v118.NetworkedUID
					vapeHunterCapeController2.OwnedUID = networkedUID
					vapeHunterCapeController2.LastEquipResult = commF:InvokeServer("LoadItem", networkedUID or v117)
				end

				task.spawn(function()
					local v101 = setthreadidentity or setidentity or set_thread_identity

					if v101 then
						pcall(v101, 2)
					end

					while genv.VapeHunterCapeController == vapeHunterCapeController2 do
						local v102 = table.pack(pcall(fn11))
						local v103 = v102[2]

						if not v102[1] then
							vapeHunterCapeController2.equipped = false
							vapeHunterCapeController2.LastError = tostring(v103)
						end

						task.wait(1)
					end
				end)
			end
		end

		repeat
			task.wait(0.25)
		until game.Players.LocalPlayer:FindFirstChild("PlayerGui")

		local localPlayer2 = game.Players.LocalPlayer

		while not localPlayer2.Character do
			local v88 = v87
			local main_ = localPlayer2.PlayerGui:FindFirstChild("Main (minimal)") or localPlayer2.PlayerGui:FindFirstChild("Main")
			local v89 = v88
			local chooseTeam = main_ and main_:FindFirstChild("ChooseTeam")
			local v90 = v89
			local container = chooseTeam and chooseTeam:FindFirstChild("Container")
			local v91 = v90
			local v92 = container
			local v93 = v91

			if container then
				v92 = container:FindFirstChild(getgenv().Team == "Marines" and "Marines" or "Pirates")
			end

			local v94 = v93
			local frame = v92
			local v95 = v94

			if v92 then
				frame = v92:FindFirstChild("Frame")
			end

			local v96 = v95
			local textButton = frame
			local v97 = v96

			if frame then
				textButton = frame:FindFirstChild("TextButton")
			end

			local v98 = v97
			local flag13 = textButton and type(firesignal) == "function"
			v87 = v98

			if flag13 then
				pcall(firesignal, textButton.Activated)
			end

			task.wait(1)
		end

		repeat
			task.wait(0.25)
		until localPlayer2.Character:FindFirstChild("HumanoidRootPart") and localPlayer2:FindFirstChild("DataLoaded")

		getgenv().Isrunning = true
		if getgenv().Loaded then
			return
		end

		do
			local genv = getgenv()
			local RunService2 = game:GetService("RunService")
			RunService2:UnbindFromRenderStep("AutoBountyTargetCamera")

			if genv.AutoBountyCameraLock == nil then
				genv.AutoBountyCameraLock = true
			end

			RunService2:BindToRenderStep("AutoBountyTargetCamera", Enum.RenderPriority.Camera.Value + 1, function()
				if not genv.AutoBountyCameraLock then
					return
				end
				local currentTarget = genv.CurrentTarget
				local localPlayer3 = game:GetService("Players").LocalPlayer
				local v88 = currentTarget
				local v89 = localPlayer3

				if currentTarget then
					v88 = currentTarget.Parent and currentTarget.Character
				end

				local v90 = v88
				local humanoid = v90 and v90:FindFirstChildOfClass("Humanoid")
				local v91 = v90 and (v90:FindFirstChild("Head") or v90:FindFirstChild("HumanoidRootPart"))
				local humanoid2 = v89.Character and v89.Character:FindFirstChildOfClass("Humanoid")
				local currentCamera = workspace.CurrentCamera
				local flag13 = currentTarget == v89
				local v92 = flag13
				local v93 = currentCamera

				if not flag13 then
					v92 = not v93 or not v91 or not humanoid or humanoid.Health <= 0 or not humanoid2 or humanoid2.Health <= 0
				end

				if v92 then
					return
				end
				local position = v93.CFrame.Position

				if (v91.Position - position).Magnitude > 0.1 then
					v93.CFrame = CFrame.lookAt(position, v91.Position)
				end
			end)
		end

		local genv = getgenv()

		if genv.__AutoBountyESP then
			genv.__AutoBountyESP.Destroy()
		end

		local localPlayer3 = game:GetService("Players").LocalPlayer
		local billboardGui = Instance.new("BillboardGui")
		billboardGui.Name = "AutoBountyTargetESP"
		billboardGui.AlwaysOnTop = true
		billboardGui.Size = UDim2.fromOffset(260, 66)
		billboardGui.StudsOffsetWorldSpace = Vector3.new(0, 4, 0)
		billboardGui.Enabled = false
		billboardGui.ResetOnSpawn = false
		billboardGui.Parent = localPlayer3:WaitForChild("PlayerGui")

		do
			local textLabel = Instance.new("TextLabel")
			textLabel.Size = UDim2.fromScale(1, 1)
			textLabel.BackgroundColor3 = Color3.fromRGB(15, 18, 24)
			textLabel.BackgroundTransparency = 0.25
			textLabel.TextColor3 = Color3.fromRGB(255, 220, 100)
			textLabel.TextStrokeTransparency = 0.4
			textLabel.Font = Enum.Font.GothamBold
			textLabel.TextSize = 15
			textLabel.Parent = billboardGui
			local highlight = Instance.new("Highlight")
			highlight.Name = "AutoBountyTargetHighlight"
			highlight.FillColor = Color3.fromRGB(255, 70, 70)
			highlight.FillTransparency = 0.65
			highlight.OutlineColor = Color3.fromRGB(255, 220, 100)
			highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			highlight.Enabled = false
			highlight.Parent = billboardGui

			local function fn10()
				local v88 = genv.CurrentTarget
				local v90 = v88 and v88.Parent and v88.Character
				local humanoidRootPart = v90 and v90:FindFirstChild("HumanoidRootPart")
				local humanoid = v90 and v90:FindFirstChildOfClass("Humanoid")
				local character = localPlayer3.Character
				local v91 = humanoid
				local humanoidRootPart2 = character and localPlayer3.Character:FindFirstChild("HumanoidRootPart")
				local flag13 = v88 == localPlayer3
				local v92 = humanoidRootPart2

				if flag13 or not humanoidRootPart or not v91 or v91.Health <= 0 then
					billboardGui.Enabled = false
					billboardGui.Adornee = nil
					highlight.Enabled = false
					highlight.Adornee = nil
					return
				end

				billboardGui.Adornee = v90:FindFirstChild("Head") or humanoidRootPart
				billboardGui.Enabled = true
				highlight.Adornee = v90
				highlight.Enabled = true
				local magnitude = v92 and (v92.Position - humanoidRootPart.Position).Magnitude
				local v94 = magnitude
				local n_8 = math.max(0, v91.Health)
				local n_9 = math.max(1, v91.MaxHealth)
				local format = string.format
				local displayName = v88.DisplayName
				local name = v88.Name
				local v95 = textLabel

				if magnitude then
					local v96 = tostring
					v94 = v96(math.floor(magnitude + 0.5))
				end

				v95.Text = format("%s (@%s)\nDistance: %s studs | HP: %.0f / %.0f (%.0f%%)", displayName, name, v94 or "?", n_8, n_9, n_8 / n_9 * 100)
			end

			local v88 = fn10
			local n_8 = 0

			local function fn11(deltaTime)
				n_8 += deltaTime

				if n_8 >= 0.15 then
					n_8 = 0
					v88()
				end
			end

			local connection = game:GetService("RunService").Heartbeat:Connect(fn11)
			local tbl4 = nil

			tbl4 = {
				Update = v88,
				Destroy = function()
					connection:Disconnect()
					billboardGui:Destroy()

					if genv.__AutoBountyESP == tbl4 then
						genv.__AutoBountyESP = nil
					end
				end,
			}

			genv.__AutoBountyESP = tbl4
		end

		StarterGui = game:GetService("StarterGui")

		getgenv().sendnoti = function(arg, arg2)
			pcall(function()
				local setCore = StarterGui.SetCore
				local n_8 = arg2 or 10
				setCore(StarterGui, "SendNotification", { Title = "nana hub", Text = tostring(arg), Duration = n_8 })
			end)
		end

		sendnoti = getgenv().sendnoti
		print("[nana hub] Loading on process...")
		getgenv().Loaded = true

		repeat
			task.wait()
		until game:IsLoaded() and game:GetService("Players") and game:GetService("Players").LocalPlayer and game.ReplicatedStorage and game.Players.LocalPlayer:FindFirstChild("PlayerGui")

		local n_8 = 0

		while game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("LoadingScreen") and n_8 < 30 do
			task.wait(1)
			n_8 += 1
		end

		if n_8 >= 30 then
			game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", game.JobId)
		end

		isfluxus = string.find(identifyexecutor(), "Fluxus") or string.find(identifyexecutor(), "ScriptWare")
		local v93 = table.pack(identifyexecutor())
		v84 = v93[2]
		local setThreadIdentity = syn and syn.set_thread_identity
		local v97 = setThreadIdentity

		if not setThreadIdentity then
			local v99 = set_thread_identity
			local v100 = v99

			if not v99 then
				local v102 = setidentity
				local fn10 = v102

				if not v102 then
					fn10 = setthreadidentity or function()
					end
				end

				v100 = fn10
			end

			v97 = v100
		end

		v85 = v97

		if not (syn and syn.get_thread_identity) then
			if not get_thread_identity then
				local v105 = getidentity
				local fn10 = v105

				if not v105 then
					fn10 = getthreadidentity or function()
						return 8
					end
				end
			end
		end
	end

	local v87 = isfluxus
	getgenv().fluxus = v87

	local function fn10()
		if not fluxus then
			v85(8)
		end
	end

	fluxus = isfluxus
	v78 = fn10
	v78()
	local ignoreFruitTarget, playerSetting2

	if isfluxus and v84 then
		ismobile = v84 == "Android"
	end

	local VirtualUser2 = game:GetService("VirtualUser")
	VirtualUser2:CaptureController()

	if getgenv().Team ~= "Pirates" and getgenv().Team ~= "Marines" then
		getgenv().Team = "Pirates"
	end

	local playerSetting3 = getgenv().PlayerSetting or {}
	ignoreFruitTarget = playerSetting3.IgnoreFruitTarget or { "Portal-Portal", "Kitsune-Kitsune" }
	playerSetting2 = getgenv().PlayerSetting
	local tbl4 = playerSetting2 or {}

	local tbl5 = {
		IgnoreFruitTarget = ignoreFruitTarget,
		BlacklistIsland = tbl4.BlacklistIsland or { "Submerged Island" },
	}

	local playerSetting4 = getgenv().PlayerSetting or {
		ForceMelee = false,
		ForceMeleeTime = 3,
		StopAttack = true,
		StopAttackAtHealth = 40,
		FastAttack = true,
	}

	v80 = playerSetting4
	playerSetting = getgenv().PlayerSetting or {}

	local weaponsSetting = getgenv().WeaponsSetting or {
		Melee = {
			Enable = true,
			Delay = 1,
			SwitchNextWeaponIfCooldown = true,
			Skills = {
				Z = {
					Enable = true,
					Position = { false, Vector3.new(0, 0, 0), false },
					HoldTime = 0.1,
					TimeToNextSkill = 0,
				},
				X = { Enable = true, HoldTime = 0, TimeToNextSkill = 0 },
				C = { Enable = true, HoldTime = 0, TimeToNextSkill = 0 },
			},
		},
		["Blox Fruit"] = {
			Enable = true,
			Delay = 4,
			SwitchNextWeaponIfCooldown = true,
			Skills = {
				Z = { Enable = true, HoldTime = 0.5, TimeToNextSkill = 0 },
				X = { Enable = true, HoldTime = 0.5, TimeToNextSkill = 0 },
				C = { Enable = true, HoldTime = 0.5, TimeToNextSkill = 0 },
				V = { Enable = true, HoldTime = 0.5, TimeToNextSkill = 0 },
				F = { Enable = false, HoldTime = 1, TimeToNextSkill = 0 },
			},
		},
		Sword = {
			Enable = true,
			Delay = 1,
			Skills = {
				Z = { Enable = true, HoldTime = 0.1, TimeToNextSkill = 0 },
				X = { Enable = true, HoldTime = 0, TimeToNextSkill = 0 },
			},
		},
		Gun = {
			Enable = true,
			Delay = 0.5,
			Skills = {
				Z = { Enable = true, HoldTime = 0.1, TimeToNextSkill = 0 },
				X = { Enable = true, HoldTime = 0.1, TimeToNextSkill = 0 },
			},
		},
	}

	v81 = weaponsSetting

	for v92, v93 in ipairs({ "Melee", "Sword" }) do
		if v81[v93] then
			v81[v93].Enable = true
			local v95 = v81[v93]
			v95.Skills = v81[v93].Skills or {}

			for v98, v99 in pairs(v81[v93].Skills) do
				if type(v99) == "table" then
					v99.Enable = true
				end
			end
		end
	end

	if v81["Blox Fruit"] then
		v81["Blox Fruit"].Enable = false
	end

	if v81.Gun then
		v81.Gun.Enable = false
	end

	v80.ForceMelee = false

	pcall(function()
		workspace._WorldOrigin["Foam;"]:Destroy()
		workspace._WorldOrigin.WaterSplashes:Destroy()
	end)

	pcall(function()
		workspace.Map["WaterBase-Plane"]:Destroy()
	end)

	local n_8 = 0

	game:GetService("TeleportService").TeleportInitFailed:Connect(function(arg, arg2, arg3)
		if string.find(arg3, "IsTeleporting") or arg2 == Enum.TeleportResult.Flooded or arg2 == Enum.TeleportResult.IsTeleporting then
			n_8 += 1
		end
	end)

	task.spawn(function()
		if n_8 >= 10 then
			game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", game.JobId)
			game.Players.LocalPlayer:Kick("[nana hub] SERVER HOPPING ERROR")
		end
	end)

	print("[nana hub] Config loaded!")

	loadstring([[    local IsAlive = function(Object,HaveHRP,HaveHumanoid)
        if Object and Object.Parent and Object:FindFirstChild("HumanoidRootPart") and Object:FindFirstChild('Humanoid') then
            if Object:FindFirstChild('Humanoid').Health and Object:FindFirstChild('Humanoid').Health > 0 then
                return true
            end
        end
        return false
    end
    spawn(function ()
        while task.wait() do
            for i, v in pairs(game:GetService("ReplicatedStorage"):GetChildren()) do
                if IsAlive(v) and v:IsA("Model") then
                    v.Parent = game.Workspace.Enemies
                end
            end
            for i, v in pairs(game:GetService("Workspace").Boats:GetChildren()) do
                if IsAlive(v) and v:IsA("Model") then
                    v.Parent = game.Workspace.Enemies
                end
            end
        end
    end)
]])()

	fn9 = function(...)
		local v90 = table.pack(select(1, ...))

		if getgenv().Debugging then
			if getgenv().CurrentEnv == "Mushroom" or getgenv().CurrentEnv == "MagicGetPlayer" then
				print(unpack(v90))
			end
		end
	end

	local fn11

	fn11 = function(child)
		if child.Name == "ErrorPrompt" then
			if child.Visible then
				local v90 = tostring
				local v92 = v90(child.TitleFrame.ErrorTitle.Text or "")

				if v92 ~= "Teleport Failed" and not string.find(v92, "Dịch Chuyển") then
					print(child.TitleFrame.ErrorTitle.Text)
					task.wait(5)
					game:GetService("ReplicatedStorage").__ServerBrowser:InvokeServer("teleport", game.JobId)
				end
			end
		end
	end

	do
		local v90 = pairs

		for v93, v94 in v90(game.CoreGui.RobloxPromptGui.promptOverlay:GetChildren()) do
			fn11(v94)
		end
	end

	game.CoreGui.RobloxPromptGui.promptOverlay.ChildAdded:Connect(fn11)
	local tbl4

	local function fn12(arg, arg2)
		local instance = Instance.new(arg)
		local v91 = next
		local v92 = arg2
		local v93 = nil

		while true do
			local v94
			v93, v94 = v91(v92, v93)

			if v93 then
				instance[v93] = v94
			else
				break
			end
		end

		pcall(function()
			instance.AutoButtonColor = false
		end)

		if instance:IsA("ImageLabel") or instance:IsA("ImageButton") then
			if instance.Image == "http://www.roblox.com/asset/?id=108390178405430" and instance.ImageColor3 == Color3.fromRGB(93, 93, 93) then
				instance:Destroy()
			end
		end

		return instance
	end

	tbl4 = { create = fn12 }

	do
		local function fn13(arg, arg2, arg3, arg4)
			local TweenService = game:GetService("TweenService")
			local tweenInfo = TweenInfo.new
			local tween_ = TweenService:Create(arg, tweenInfo(unpack(arg2)), arg3)
			tween_:Play()

			if arg4 then
				tween_.Completed:Connect(arg4)
			end

			return tween_
		end

		tbl4.tween = fn13
	end

	do
		local function fn13(arg, arg2, arg3, arg4, arg5)
			local position = nil
			local position2 = nil
			local flag13 = nil
			local n_9 = arg3 or 0

			arg2.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					flag13 = true
					position = input.Position
					position2 = arg.Position

					if arg5 then
						getgenv()["nhin cai deo gi dit con me may"] = true
					end
				end
			end)

			local inputEnded = arg2.InputEnded

			local function fn14(arg6)
				if arg6.UserInputType == Enum.UserInputType.MouseButton1 then
					flag13 = false

					if arg5 then
						getgenv()["nhin cai deo gi dit con me may"] = false
					end
				end
			end

			inputEnded:Connect(fn14)

			game:GetService("UserInputService").InputChanged:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseMovement and flag13 then
					tbl4.tween(arg, { n_9 }, {
						Position = UDim2.new(position2.X.Scale, position2.X.Offset + (input.Position - position).X, position2.Y.Scale, position2.Y.Offset + (input.Position - position).Y),
					})

					if arg4 then
						tbl4.tween(arg4, { n_9 + 1e-07 }, {
							Position = UDim2.new(position2.X.Scale, position2.X.Offset + (input.Position - position).X, position2.Y.Scale, position2.Y.Offset + (input.Position - position).Y),
						})
					end
				end
			end)
		end

		tbl4.dragify = fn13
	end

	tbl4.create("ScreenGui", {
		Parent = game.CoreGui,
		IgnoreGuiInset = true,
		ResetOnSpawn = false,
		DisplayOrder = 100,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})

	local function fn13()
		return string.find(identifyexecutor(), "Delta") or string.find(identifyexecutor(), "Hydrogen")
	end

	print("[nana hub] Setup Team...")

	repeat
		wait()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetTeam", getgenv().Team)
	until game.Players.LocalPlayer.Team

	repeat
		wait()
	until game.Players.LocalPlayer.PlayerGui:FindFirstChild("Main")

	print("[nana hub] Team has been setup!")
	local v90, v91, v92

	do
		local v93 = v89
		local v94 = getsynasset or getcustomasset
		v90 = v93
		v91 = v90
		v92 = v94
	end

	v82 = http_request or request or HttpPost or syn.request
	Players = game:GetService("Players")
	VirtualUser = game:GetService("VirtualUser")
	VirtualInputManager_ = game:GetService("VirtualInputManager")
	game:GetService("ReplicatedStorage")
	game:GetService("UserInputService")
	game:GetService("CoreGui")
	HttpService = game:GetService("HttpService")
	RunService = game:getService("RunService")
	game:getService("Lighting")
	localPlayer = Players.LocalPlayer
	print("[nana hub] Waitting for required child/script/remote")
	getfenv().player = game:GetService("Players")
	getfenv().LocalPlayer = player.LocalPlayer
	PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
	ReplicatedStorage = game:GetService("ReplicatedStorage")
	NPCLists = ReplicatedStorage:WaitForChild("NPCs")
	Remotes = ReplicatedStorage:WaitForChild("Remotes")
	Quests = require(ReplicatedStorage.Quests)

	do
		local v93 = require
		GuideModule = v93(ReplicatedStorage:WaitForChild("GuideModule"))
	end

	CommF = Remotes:WaitForChild("CommF_")
	Modules = ReplicatedStorage:WaitForChild("Modules")
	Net = Modules:WaitForChild("Net")
	RegisterAttack = Net:WaitForChild("RE/RegisterAttack")
	RegisterHit = Net:WaitForChild("RE/RegisterHit")
	VirtualInputManager = game:GetService("VirtualInputManager")
	Enemies = workspace:WaitForChild("Enemies")
	PlrData = LocalPlayer:WaitForChild("Data")
	Level = PlrData:WaitForChild("Level")
	Fragments = PlrData:WaitForChild("Fragments")
	Beli = PlrData:WaitForChild("Beli")
	LastSpawn = PlrData:WaitForChild("LastSpawnPoint")
	Race = PlrData:WaitForChild("Race")
	LevelMax = tonumber(require(game.ReplicatedStorage.Modules.Player.PlayerConfig).LEVEL_CAP) or 2800
	local v93

	do
		local character = LocalPlayer.Character
		local result = character
		local v94 = v91

		if not character then
			result = LocalPlayer.CharacterAdded:Wait()
		end

		v93 = v94
		Character = result
	end

	if game.PlaceId == 2753915549 then
		Sea1 = true
		MaxLevelSea = 675
	else
		if game.PlaceId == 4442272183 or game.PlaceId == 79091703265657 then
			Sea2 = true
			MaxLevelSea = 1450
		else
			if game.PlaceId == 7449423635 or game.PlaceId == 100117331123089 then
				Sea3 = true
				MaxLevelSea = 2550

				Request_Places = {
					["Castle on the sea"] = CFrame.new(-5075.5092773438, 314.51550292969, -3150.0224609375),
					Mansion = CFrame.new(-12548.998046875, 332.40396118164, -7603.1865234375),
					["Hydra Island"] = CFrame.new(5661.53027, 1013.38354, -334.961914),
					["Green Tree"] = CFrame.new(3028.84082, 2281.20264, -7324.7832),
					["Temple Of Time"] = CFrame.new(28286.35546875, 14895.301757813, 102.62469482422),
				}
			end
		end
	end

	print("[nana hub] OK DONE")

	local setting = {
		OneClick = { Enable = false },
		Katakuri = { Enable = false },
		Bone = { Enable = false },
		Elite = { Enable = false },
		SubFarming = {},
		["Pirate Raid"] = { Enable = false },
		["Kill Aura"] = { Enable = false, DistanceFromAnchor = 4000, AnchorTPBack = true },
		Factory = { Enable = false },
		Mastery = { Enable = false, ["Fruit/Gun"] = false, ["Sword/Low"] = false, Sword = false },
		LocalPlayer = {
			Speed = 90,
			SpeedHack = false,
			AutoBuso = true,
			AutoEnableObservation = false,
			WaterWalker = true,
			AutoUseV4 = false,
		},
		FastAttack = {
			Enable = true,
			TimeFastAttack = 80,
			TimeToAttack = 3,
			FastAttackIfBoss = false,
			OnPlayer = true,
			OnMob = true,
			OldFastAttack = false,
		},
		Tween = { Pause = true, TimeNeedPause = 2, TimePause = 0.2, Speed = 175 },
		Pvp = { AutoShootGun = false, Method = "Nearest" },
		ESP = { Player = false, Chest = false, Boss = false, Island = false, Fruit = false },
		SeaEvents = {
			ShipSpeedModifier = false,
			ShipSpeed = 300,
			SpinDistance = 200,
			DistanceNearSeaBeast = 300,
			DistanceNearMob = 300,
		},
		Shop = { AutoBuyBribe = false, AutoRandomFruit = false, AutoRandomBone = false },
		SkillsSet2 = { ["Blox Fruit"] = true, Gun = true, Sword = true, Melee = true },
		SkillsSettingRemake = {
			ClickFruit = false,
			["Blox Fruit"] = { "Z", "X", "C", "V", "F" },
			Gun = { "Z", "X" },
			Sword = { "Z", "X" },
			Melee = { "Z", "X", "C" },
		},
		BringMob = { Enable = true, Radius = 200 },
		Fruit = { AutoStore = false, FruitsToSnipe = {} },
		GetFruit = { Enable = false },
		Trial = { Enable = false, AutoKill = false },
		AutoTrainTrial = { Enable = false, TrainPlace = "Bone" },
		FullyAutoTrial = { Enable = false },
		["Rip Indra"] = { Enable = false },
		["Black Beard"] = { Enable = false },
		["Dough King"] = { Enable = false },
		["Cake Prince"] = { Enable = false },
		["Full Dough King"] = { Enable = false },
		FullyRaceV4_Entrance = { Enable = false },
		Material = { Enable = false, Select = "" },
		Misc = { __RemoveNotification = false, __RemoveDMGCounter = false },
		Raid = { Select = "", Enable = false },
		["Winter Event"] = { Enable = false },
		RaceV4 = { CheckStatus = false },
		Bartilo = { Enable = false },
		["Race Evolve"] = { Enable = false },
		["Haki Pad"] = { Enable = false },
		["Collect Chest"] = { Enable = false },
		["Open Pad"] = { Enable = false },
		["Spawn Black Beard"] = { Enable = false },
		["Spawn Rip Indra"] = { Enable = false },
		["Mirage Snipe Fruit"] = { Enable = false },
		["Soul Guitar"] = { Enable = false },
		["Material Soul Guitar"] = { Enable = false },
		["Black Beard Hop"] = { Enable = false },
		["Tushita Hop__1"] = { Enable = false },
		["Soul Reaper"] = { Enable = false },
		["Spawn Soul Reaper"] = { Enable = false },
		Tushita = { Enable = false },
		["Hybrid Fruit Hop"] = { Enable = false },
		["Fully Cyborg"] = { Enable = false },
		["Fully Ghoul"] = { Enable = false },
		Law = { Enable = false },
		CDK = { Enable = false },
		["Level Observation"] = { Enable = false },
		["Rainbow Haki"] = { Enable = false },
		__SaberHop = { Enable = false },
		["Citizen Quest"] = { Enable = false },
		__PoleHop = { Enable = false },
		["Evolve Observation"] = { Enable = false },
		SwordSwitcher = { Enable = false },
		TrialTeam = { Enable = false },
		["Get Ghoul"] = { Enable = false },
		Webhook = { Url = "" },
		["Unlock Electric Claw"] = { Enable = false },
		["Yoru V3"] = { Enable = false },
	}

	getgenv().SettingManager = {}

	if not SettingManager then
		SettingManager = getgenv().SettingManager
	end

	local function setTheme(arg, image)
		if image then
			UIThemeCustom.ImageTransparency = 0
			UIThemeCustom.Image = image
		end
	end

	SettingManager.SetTheme = setTheme

	local function setDiscordIcon(arg)
		local str8 = arg.CurrentFolder .. "/Cache/Discord.png"

		if not isfile(str8) then
			local response = game:HttpGet("https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/DiscordIcon.png")
			writefile(str8, response)

			repeat
				wait()
			until isfile(str8)
		end

		if isfile(str8) then
			UserIcon.Image = v92(str8)
		end
	end

	SettingManager.SetDiscordIcon = setDiscordIcon

	local function setAvatar(arg, arg2, arg3)
		local v94 = nil
		local v95 = nil
		local v96 = nil

		local function fn14()
			local str8 = tostring(v96)
			local str9 = v95.CurrentFolder .. "/Cache/Avt.png"

			if not isfile(str9) then
				writefile(str9, v82({
					Url = "https://cdn.discordapp.com/avatars/" .. str8 .. "/" .. v94 .. ".png",
					Method = "GET",
					Headers = { ["Content-Type"] = "application/json" },
				}).Body)

				repeat
					wait()
				until isfile(str9)
			end

			if isfile(str9) then
				UserIcon.Image = v92(str9)
			end
		end

		v95 = arg
		v94 = arg2
		v96 = arg3

		if table.pack(pcall(fn14))[2] then
			SettingManager:SetDiscordIcon()
		end
	end

	SettingManager.SetAvatar = setAvatar

	local function setFolder(arg, currentFolder)
		if not isfolder(currentFolder) then
			makefolder(currentFolder)
		end

		arg.CurrentFolder = currentFolder
		arg.Theme = arg.CurrentFolder .. "/Theme"
		arg.Cache = arg.CurrentFolder .. "/Cache"
		arg.AutoSave = arg.CurrentFolder .. "/Main"
		arg.Config = arg.CurrentFolder .. "/ConfigMain"
		arg.Global = arg.CurrentFolder .. "/Global"
		arg.AutoLoad = arg.AutoSave .. "/" .. game.Players.LocalPlayer.Name .. ".txt"
		arg.GlobalTheme = arg.Global .. "/GlobalTheme.txt"
		arg.GlobalTrans = arg.Global .. "/GlobalTrans.txt"
		arg.AutoData = arg.Config .. "/" .. game.Players.LocalPlayer.Name .. ".json"
		arg.SameAcc = arg.CurrentFolder .. "/SameAcc"
		arg.AutoConfig = arg.AutoData

		if not isfolder(arg.Theme) then
			makefolder(arg.Theme)
		end

		if not isfolder(arg.SameAcc) then
			makefolder(arg.SameAcc)
		end

		if not isfolder(arg.Cache) then
			makefolder(arg.Cache)
		end

		if not isfolder(arg.AutoSave) then
			makefolder(arg.AutoSave)
		end

		if not isfolder(arg.Config) then
			makefolder(arg.Config)
		end
	end

	SettingManager.SetFolder = setFolder

	SettingManager.SetGlobalTrans = function(arg, arg2, arg3)
		if arg2 then
			local v94 = writefile
			local globalTrans = arg.GlobalTrans
			v94(globalTrans, HttpService:JSONEncode(arg3))
			return
		end

		local v94 = isfile(arg.GlobalTrans)
		local data = v94

		if v94 then
			local v95 = HttpService
			data = v95:JSONDecode(readfile(arg.GlobalTrans))
		end

		return data
	end

	SettingManager.SetGlobalTheme = function(arg, arg2, arg3)
		if arg2 then
			local v94 = writefile
			local globalTheme = arg.GlobalTheme
			v94(globalTheme, HttpService:JSONEncode(arg3))
			return
		end

		local v94 = isfile(arg.GlobalTheme)
		local v95 = v94

		if v94 then
			local v96 = HttpService
			local jsonDecode = v96.JSONDecode
			v95 = jsonDecode(v96, readfile(arg.GlobalTheme))
		end

		return v95
	end

	local function setSameInstance(arg)
		if isfolder(arg.SameAcc) then
			if isfile(arg.SameAcc .. "/Account.json") then
				local v94 = HttpService
				local jsonDecode = v94.JSONDecode
				local v95 = jsonDecode(v94, readfile(arg.SameAcc .. "/Account.json"))

				if not table.find(v95, localPlayer.Name) then
					table.insert(v95, localPlayer.Name)
					local v96 = writefile
					local str8 = arg.SameAcc .. "/Account.json"
					v96(str8, HttpService:JSONEncode(v95))
				end

				local v96 = pairs

				for v99, v100 in v96(Players:GetPlayers()) do
					if v100 == localPlayer then
						continue
					end

					if table.find(v95, v100.Name) then
						print("Checked Same: " .. v100.Name)
						return true
					end
				end
			else
				local v94 = writefile
				local str8 = arg.SameAcc .. "/Account.json"
				v94(str8, HttpService:JSONEncode({ localPlayer.Name }))
			end
		end
	end

	SettingManager.SetSameInstance = setSameInstance

	local function loadAutoConfig(arg)
		if not isfile(arg.AutoLoad) then
			writefile(arg.AutoLoad, arg.Config .. "/" .. game.Players.LocalPlayer.Name .. ".json")
		else
			local v94 = readfile(arg.AutoLoad)

			if isfile(v94) then
				arg.AutoConfig = v94
				print("Auto load")
				local data = nil

				local function fn14()
					local v95 = HttpService
					data = v95:JSONDecode(readfile(arg.AutoConfig))
				end

				data = nil
				local v95 = table.pack(pcall(fn14))
				return data
			end
		end
	end

	SettingManager.LoadAutoConfig = loadAutoConfig

	local function setAutoConfig(arg, arg2)
		writefile(arg.AutoLoad, arg2)
	end

	SettingManager.SetAutoConfig = setAutoConfig

	local function new(arg, arg2)
		local v94 = writefile
		local str8 = arg.Config .. "/" .. arg2
		v94(str8, HttpService:JSONEncode({}))
	end

	SettingManager.New = new

	local function save(arg, arg2, arg3)
		if arg2 and arg3 then
			return table.pack(pcall(function()
				local v95 = writefile
				local v96 = arg2
				v95(v96, HttpService:JSONEncode(arg3))
			end))[1]
		end

		local v95 = writefile
		local autoData = arg.AutoData
		v95(autoData, getgenv().Setting and HttpService:JSONEncode({ Setting = getgenv().Setting }) or HttpService:JSONEncode({}))
	end

	SettingManager.Save = save

	SettingManager.Load = function(arg, arg2)
		if isfile(arg.Config .. "/" .. arg2) then
			local v94 = HttpService
			return v94:JSONDecode(readfile(arg.AutoSave .. "/" .. arg2))
		end
	end

	local function listFile(arg, arg2)
		return listfiles(arg.CurrentFolder .. ({ Theme = "/Theme", Config = "/ConfigMain" })[arg2])
	end

	SettingManager.ListFile = listFile
	SettingManager:SetFolder("nana hub V2_Beta")

	if not getgenv().Setting then
		getgenv().Setting = {}
	end

	local v94 = SettingManager:LoadAutoConfig()
	local v95 = v93
	local flag13 = type(v94) == "table" and type(v94.Setting) == "table"
	v83 = v95

	if flag13 then
		for v98, v99 in pairs(v94.Setting) do
			getgenv().Setting[v98] = v99
		end

		for v101, v102 in pairs(setting) do
			local missing = v101

			if not getgenv().Setting[missing] then
				print("Missing: " .. missing, v102)
				getgenv().Setting[missing] = v102
				print(getgenv().Setting[missing])
			end
		end

		print("Loaded")
	else
		print("Dell load")
		getgenv().Setting = setting
		SettingManager:Save()
	end

	local enemies = game:GetService("Workspace").Enemies
end

local vector, tbl4, tbl5, v84, v85, v86, v89

do
	local tbl7, str6, str7

	do
		local fn14, fn15, alive

		do
			tick()
			local cframe = CFrame.new(28492.52734375, 14895.975585938, -422.60586547852)
			local cframe2 = CFrame.new(29019.9609375, 14891.147460938, -389.43969726563)
			local v95 = table.pack(CFrame.new(29237.48828125, 14891.052734375, -204.71849060059))

			local tbl8 = {
				Cyborg = cframe,
				Human = table.pack(cframe2, unpack(v95)),
				Mink = CFrame.new(29020.9492, 14890.6328, -380.407867, -0.0712743625, 8.85832776e-08, -0.997456729, -3.87927805e-08, 1, 9.15811214e-08, 0.997456729, 4.52215083e-08, -0.0712743625),
				Fishman = CFrame.new(28224.0938, 14891.2402, -212.507004, 0.0963651389, -3.22392211e-08, 0.995346069, 3.76359344e-09, 1, 3.20255857e-08, -0.995346069, 6.59927724e-10, 0.0963651389),
				Ghoul = CFrame.new(28673.8555, 14890.334, 454.733765, -0.999887466, -3.48198981e-09, 0.0150030479, -3.48583518e-09, 1, -2.30164096e-10, -0.0150030479, -2.82436352e-10, -0.999887466),
				Skypiea = CFrame.new(28967.8086, 14919.2803, 234.668045, -0.00638482161, 3.80502279e-08, -0.999979615, 6.83823131e-08, 1, 3.76143845e-08, 0.999979615, -6.8140757e-08, -0.00638482161),
			}

			vector = Vector3.new(-5581.2353515625, 313.76556396484, -3064.0949707031)

			tbl7 = {
				Castle = {
					CanInstaTP = true,
					Pos = Vector3.new(-5069.1215820313, 314.51550292969, -3000.4672851563),
				},
				Hydra = {
					CanInstaTP = true,
					Hitbox = function()
						return game:GetService("Workspace").Map["Boat Castle"].MapTeleportB.Hitbox
					end,
					Pos = Vector3.new(5657.0947265625, 1013.0795288086, -340.00445556641),
				},
				Mansion = {
					CanInstaTP = true,
					Pos = Vector3.new(-12547.139648438, 337.16827392578, -7471.8818359375),
				},
			}

			tbl4 = {
				InCombat = localPlayer.PlayerGui.Main.BottomHUDList.InCombat,
				InCombatBottom = localPlayer.PlayerGui.Main.BottomHUDList.InCombatBottom,
			}

			tbl5 = { "18", "19", "20", "21", "23", "24", "00", "01", "02", "03", "04" }

			local function fn16(arg)
				if arg then
					return (arg:FindFirstChild("Humanoid"))
				end
				return false
			end

			IsNight = function()
				local find = table.find
				local v96 = tbl5
				return find(v96, tostring(game:GetService("Lighting").TimeOfDay:split(":")[1]))
			end

			local tbl9 = { [4] = "Near Full Moon" }

			local function fn17()
				local attribute = game:GetService("Lighting"):GetAttribute("MoonPhase")
				local v96 = tonumber
				local v97 = v96(string.sub(tostring(attribute), #tostring(attribute)))
				if tbl9[v97] then
					return tbl9[v97]
				end

				if attribute % 5 == 0 then
					return "Full Moon OMG"
				end
				return v97
			end

			local v96 = fn17

			TimeRemain = function()
				if IsNight() then
					local find = table.find
					local v97 = table.pack(tostring(game:GetService("Lighting").TimeOfDay:split(":")[1]))
					local n_8

					if find(tbl5, unpack(v97)) >= 6 then
						local find2 = table.find
						local v98 = tbl5
						n_8 = 10 - find2(v98, tostring(game:GetService("Lighting").TimeOfDay:split(":")[1])) + 1
					else
						local find2 = table.find
						local v98 = tbl5
						n_8 = 10 - find2(v98, tostring(game:GetService("Lighting").TimeOfDay:split(":")[1]))
					end

					return n_8
				end
			end

			fn14 = function()
				if tween then
					tween:Cancel()
					tween = nil
				end

				if Noclipping then
					Noclipping:Disconnect()
					Noclipping = nil
				end
			end

			getgenv().IsServerVip = nil

			fn15 = function()
				if localPlayer.Character ~= nil then
					local str8 = pairs

					for v99, v100 in str8(localPlayer.Character:GetDescendants()) do
						if v100:IsA("BasePart") and v100.CanCollide == true and v100.Name ~= floatName then
							str8 = "CanCollide"
							v100[str8] = false
						end
					end
				end
			end

			spawn(function()
				local flag13 = false

				while not flag13 and task.wait(1) do
					local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter", "Progress")

					if response == "Sorry, you must join a public server for PvP tasks." then
						getgenv().IsServerVip = true
						flag13 = true
					end

					if tonumber(response) then
						getgenv().IsServerVip = false
						flag13 = true
					end
				end
			end)

			local function fn18()
				local tbl10 = {}
				getfenv().Encryptor = tbl10
				local tbl11 = {}
				local n_8 = 9

				for n_10 = 0, n_8 do
					tbl11[n_10] = tostring(n_10)
				end

				tbl11[10] = "A"
				tbl11[11] = "B"
				tbl11[12] = "C"
				tbl11[13] = "D"
				tbl11[14] = "E"
				tbl11[15] = "F"
				local tbl12 = {}
				local n_12 = 9

				for n_14 = 0, n_12 do
					tbl12[tostring(n_14)] = n_14
				end

				tbl12.A = 10
				tbl12.B = 11
				tbl12.C = 12
				tbl12.D = 13
				tbl12.E = 14
				tbl12.F = 15

				local function decToHex(arg)
					local str10 = ""

					while arg > 0 do
						str10 = tbl11[arg % 16] .. str10
						arg = math.floor(arg / 16)
					end

					return str10
				end

				Encryptor.decToHex = decToHex

				local function hexToDec(arg)
					local n_15 = 0
					local v97 = arg
					local v98 = string.len(v97)
					local v99 = v98

					for n_16 = 1, v99 do
						n_15 += tbl12[string.sub(v97, n_16, n_16)] * 16 ^ (v98 - n_16)
					end

					return n_15
				end

				Encryptor.hexToDec = hexToDec

				local function getUTF8Table()
					local tbl13 = {}
					local n_15 = 1

					repeat
						table.insert(tbl13, { utf8.char(n_15), n_15 })
						wait()
						n_15 += 1
					until n_15 == 127

					return tbl13
				end

				Encryptor.GetUTF8Table = getUTF8Table
				Encryptor.UTF8Table = Encryptor.GetUTF8Table()

				Encryptor.GetUTF8Number = function(arg)
					local uTF8Table = Encryptor.UTF8Table

					if string.len(arg) > 1 then
						warn("The input cannot be higher than one character")
					elseif string.len(arg) < 1 then
						warn("The input cannot be lower than one character")
					else
						local v97, v98, v99 = pairs(uTF8Table)
						local v100

						while true do
							v99, v100 = v97(v98, v99)

							if v99 then
								if arg == v100[1] then
									break
								end
							else
								return
							end
						end

						return v100[2]
					end
				end

				local function encrypt_(arg, arg2)
					local n_15 = 0
					local str11 = ""
					local tbl13 = {}
					local v97 = string.len(arg)

					for n_16 = 1, v97 do
						local insert = table.insert
						local getUTF8Number = Encryptor.GetUTF8Number
						local v98 = table.pack(getUTF8Number(string.sub(arg, n_16, n_16)))
						insert(tbl13, v98)
					end

					local v98 = string.len(arg2)

					for n_17 = 1, v98 do
						local getUTF8Number = Encryptor.GetUTF8Number
						n_15 += getUTF8Number(string.sub(arg2, n_17, n_17))
					end

					for v101, v102 in pairs(tbl13) do
						if v101 == 1 then
							str11 ..= Encryptor.decToHex(v102[1] * n_15)
						else
							str11 ..= "-" .. Encryptor.decToHex(v102[1] * n_15)
						end
					end

					return str11
				end

				Encryptor.Encrypt = encrypt_

				local function decrypt_(arg, arg2)
					local n_15 = 0
					local tbl13 = {}
					local uTF8Table = Encryptor.UTF8Table
					local v97 = string
					local v98 = string.split(arg, "-")
					local str11 = ""
					local v99 = v97.len(arg2)

					for n_16 = 1, v99 do
						local getUTF8Number = Encryptor.GetUTF8Number
						n_15 += getUTF8Number(string.sub(arg2, n_16, n_16))
					end

					for v102, v103 in pairs(v98) do
						local v104 = v102

						if v98[v104] ~= "" then
							table.insert(tbl13, { Encryptor.hexToDec(v98[v104]) / n_15 })
						end
					end

					for v105, v106 in pairs(tbl13) do
						for v109, v110 in pairs(uTF8Table) do
							if v106[1] == v110[2] then
								str11 ..= v110[1]
							end
						end
					end

					return str11
				end

				Encryptor.Decrypt = decrypt_
				local n_15 = 2345242
				local n_16 = 3223
				local tbl13 = nil

				getfenv().encode = function(arg)
					if not tbl13 then
						tbl13 = {}

						for n_18 = 0, 127 do
							local n_19 = -1
							local v97 = n_18

							repeat
								n_19 += 2
							until n_19 * (2 * v97 + 1) % 256 == 1

							tbl13[v97] = n_19
						end
					end

					local n_17 = n_15
					local n_18 = nil

					local function fn19(arg2)
						local n_19 = n_17 % 274877906944
						local n_20 = (n_17 - n_19) / 274877906944
						local n_21 = n_20 % 128
						local v97 = arg2:byte()
						local n_22 = (v97 * tbl13[n_21] - (n_20 - n_21) / 128) % 256
						n_17 = n_19 * n_18 + n_20 + n_22 + v97
						return ("%02x"):format(n_22)
					end

					n_18 = 16384 + n_16
					return arg:gsub(".", fn19)
				end

				getfenv().decode = function(arg)
					local n_17 = n_15
					local n_18 = 16384 + n_16

					return arg:gsub("%x%x", function(arg2)
						local n_19 = n_17 % 274877906944
						local n_20 = (n_17 - n_19) / 274877906944
						local n_21 = n_20 % 128
						local num = tonumber(arg2, 16)
						local n_22 = (num + (n_20 - n_21) / 128) * (2 * n_21 + 1) % 256
						n_17 = n_19 * n_18 + n_20 + num + n_22
						return string.char(n_22)
					end)
				end

				repeat
					wait()
				until getgenv().IsServerVip ~= nil

				if getgenv().IsServerVip then
					return
				end

				if string.find(identifyexecutor(), "Delta") or true then
					return
				end
				wait(5)
				local info_ = debug.info or info or false
				local n0x04 = nil

				local tbl14 = {
					["0x00"] = "Access Url",
					["0x01"] = "Dif Function",
					["0x02"] = "Constant",
					["0x03"] = "Source",
					["0x04"] = "Pairs",
					["0x05"] = "Fail",
					["0x06"] = "Too Long",
					["0x07"] = "No Headers",
					["0x08"] = "No Requests Found",
				}

				local v101 = getgenv().pairs or pairs
				local v103 = type(getgenv().table) == "table" and getgenv().table or table
				local v107 = v103 and v103.foreach

				if not http_request then
					if not request then
						if not (http and http.request) then
							local httpGet = game.HttpGet or httpget
						end
					end
				end

				local flag16 = type(v103) == "table"
				local flag17 = flag16 and type(v107) == "function"

				if flag17 then
					pcall(function()
						setreadonly(v103, false)

						local function foreach2(arg, arg2)
							if checkcaller() then
								if getmetatable(arg) then
									if getmetatable(arg).__pairs then
										for v115, v116 in getmetatable(arg).__pairs(arg) do
											arg2(v115, v116)
										end
									end
								end
							end

							if typeof(arg) == "table" and typeof(arg2) == "function" then
								return v107(arg, arg2)
							end
						end

						v103.foreach = foreach2
						setreadonly(v103, true)
					end)
				end

				local fn19 = nil

				local function pairs_2(arg)
					if checkcaller() then
						if getmetatable(arg) then
							if getmetatable(arg).__pairs then
								return getmetatable(arg).__pairs(arg)
							end
						end
					end

					if typeof(arg) == "table" then
						return v101(arg)
					end
				end

				local function fn20(arg)
					local tbl15 = { "\\", "\"", "/", "b", "f", "n", "r", "t" }

					for v115, v116 in ipairs({ "\\", "\"", "/", "\8", "\12", "\n", "\r", "\t" }) do
						arg = arg:gsub(v116, "\\" .. tbl15[v115])
					end

					return arg
				end

				getgenv().pairs = pairs_2

				local function fn21(arg, arg2)
					local v113 = next
					local v114 = nil

					while true do
						local v115
						v114, v115 = v113(arg, v114)

						if v114 then
							if v115 == arg2 then
								return true
							end
						else
							break
						end
					end

					return false
				end

				local v113 = fn21
				local tbl15 = {}

				local function fn22(arg)
					if type(arg) ~= "table" then
						return type(arg)
					end
					local n_17 = 1

					for v116 in pairs(arg) do
						if arg[n_17] ~= nil then
							n_17 += 1
							continue
						end
						return "table"
					end

					if n_17 == 1 then
						return "table"
					end
					return "array"
				end

				local v114 = fn20

				local function fn23(arg, arg2)
					local tbl16 = {}
					local v115 = fn22(arg)

					if v115 == "array" then
						if arg2 then
							error("Can't encode array as key.")
						end

						tbl16[#tbl16 + 1] = "["

						for v118, v119 in ipairs(arg) do
							if v118 > 1 then
								tbl16[#tbl16 + 1] = ", "
							end

							tbl16[#tbl16 + 1] = tbl15.encode(v119)
						end

						tbl16[#tbl16 + 1] = "]"
					elseif v115 == "table" then
						if arg2 then
							error("Can't encode table as key.")
						end

						tbl16[#tbl16 + 1] = "{"

						for v118, v119 in pairs(arg) do
							local v120 = v118

							if #tbl16 > 1 then
								tbl16[#tbl16 + 1] = ", "
							end

							tbl16[#tbl16 + 1] = tbl15.encode(v120, true)
							tbl16[#tbl16 + 1] = ":"
							tbl16[#tbl16 + 1] = tbl15.encode(v119)
						end

						tbl16[#tbl16 + 1] = "}"
					else
						if v115 == "string" then
							return "\"" .. v114(arg) .. "\""
						end

						if v115 == "number" then
							if arg2 then
								return "\"" .. tostring(arg) .. "\""
							end
							return tostring(arg)
						end

						if v115 == "boolean" then
							return tostring(arg)
						end

						if v115 == "nil" then
							return "null"
						end
						error("Unjsonifiable type: " .. v115 .. ".")
					end

					return table.concat(tbl16)
				end

				local function fn24(arg, arg2, arg3, arg4)
					local sub = arg.sub
					local n_17 = arg2 + #arg:match("^%s*", arg2)

					if sub(arg, n_17, n_17) ~= arg3 then
						if arg4 then
							error("Expected " .. arg3 .. " near position " .. n_17)
						end

						return n_17, false
					end

					return n_17 + 1, true
				end

				fn19 = function(arg, arg2, arg3)
					local str12 = arg3 or ""

					if arg2 > #arg then
						error("End of input found while parsing string.")
					end

					local str13 = arg:sub(arg2, arg2)
					if str13 == "\"" then
						return str12, arg2 + 1
					end

					if str13 ~= "\\" then
						return fn19(arg, arg2 + 1, str12 .. str13)
					end
					local tbl16 = { b = "\8", f = "\12", n = "\n", r = "\r", t = "\t" }
					local str14 = arg:sub(arg2 + 1, arg2 + 1)

					if not str14 then
						error("End of input found while parsing string.")
					end

					return fn19(arg, arg2 + 2, str12 .. (tbl16[str14] or str14))
				end

				local function fn25(arg, arg2)
					local match = arg:match("^-?%d+%.?%d*[eE]?[+-]?%d*", arg2)
					local num = tonumber(match)

					if not num then
						error("Error parsing number at position " .. arg2 .. ".")
					end

					return num, arg2 + #match
				end

				tbl15.encode = fn23

				local function fn26(arg)
					local flag18 = type(arg) == "table"
					local v115 = flag18

					if flag18 then
						local pos = tostring(arg.Url):find("discord.com/api/webhooks", 1, true)
						local flag19 = pos

						if pos then
							local playerSetting2 = getgenv().PlayerSetting or {}
							flag19 = not (playerSetting2.WebHook or {}).Enable
						end

						v115 = flag19
					end

					if v115 then
						return { StatusCode = 204, Body = "{}", Success = true }
					end
					local n_17 = 0

					local function fn27(arg2)
						n0x04 = tbl14["0x04"]
						local tbl16 = { "Url", "Method", "Headers", "Body" }
						local n_18 = 0

						return function()
							n_18 += 1
							local v116 = tbl16[n_18]

							if v116 then
								if v116 == "Url" then
									return v116, MyWebhook
								end

								if v116 == "Body" then
									return v116, EncodedFakeData
								end
								return v116, arg2[v116]
							end
						end
					end

					local url = arg.Url
					local method = arg.Method
					local headers = arg.Headers
					local body = nil
					local obj

					local function fn28(...)
						local v116 = table.pack(select(2, ...))
						local v117 = info_(2, "f")

						if is_synapse_function then
						end

						local function fn29()
							debug.getconstants(v117)
						end

						local v118 = pcall

						if v118(fn29) then
							n0x04 = tbl14["0x02"]
							print("Const")
							return
						end

						if getinfo(v117).what ~= "C" then
							n0x04 = tbl14["0x03"]
							print("H")
							return
						end

						t = v116

						if v113(t, "Url") then
							n_17 += 1
							if n0x04 and not SendingCrackLog then
								return MyWebhook
							end

							if n_17 ~= 1 then
								n0x04 = tbl14["0x00"]

								while true do
								end

								return
							end

							return url
						end

						if v113(t, "Method") then
							return v117
						end

						if v113(t, "Headers") and v117 == "POST" then
							return headers
						end

						if v113(t, "Body") and v117 == "POST" then
							if n0x04 and not SendingCrackLog then
								return EncodedFakeData
							end
							return body
						end
					end

					body = arg.Body
					local v116 = nil
					obj = setmetatable({}, { __index = fn28, __pairs = fn27 })

					local function fn29()
						v116 = obj(obj)

						if not v116.Headers then
							print("heade")
							n0x04 = tbl14["0x07"]
							return
						end
					end

					local now = tick()
					v116 = nil
					local ok2 = pcall(fn29)

					if not ok2 then
						n0x04 = tbl14["0x08"]
						print("Failed")
						return
					end

					if ok2 and tick() - now < 0.01 then
						n0x04 = tbl14["0x06"]
						print("late")
						return
					end

					return v116
				end

				WebhookUrl = {
					Mirage = "https://discord.com/api/webhooks/1479846204220375120/Q3xB9vg_iFWts8Ls5pblMJkMN5goIojl8mIwqx9fnx0fvfZo57IufPZIxp1816efJU3z",
					FullMoon = "https://discord.com/api/webhooks/1479845933494833252/Dp6lXDmjOpWfLgNoon5npX7IE4kInUosob1XOILkoxozFlBTbqfZo6d65WLZoipuXwEx",
					NearFullMoon = "https://discord.com/api/webhooks/1479846086838587713/myo27AL9APOUZ67fQf9WYODFk8Mt9dpEkea05SUxSijJeSbcclD4bup1RGpmGQhumQXt",
					HakiColorNormal = "https://discord.com/api/webhooks/1162600421861359617/YojQDnDFtVwYkwAo1_mQO-BW9-BPsMWQcU3lO3gBw2DvbgA-rbkzXZVzHS-aJCMcopFk",
					HakiColorLegend = "https://discord.com/api/webhooks/1162600567219167293/1G3GMiKMapC4OgWe580VqOxD3G461snP_7A6D3Z9L7GzlxheSsQdpq3ZsWNhuEBLJgwz",
					LegendarySword = "https://discord.com/api/webhooks/1479846300047380644/kRLyRpapFxgMKIh06o9HCT9gFgShfaTpUojpF9DL69KoNcanYy_r-h-dgyqcavwlgclH",
					BossPro = "https://discord.com/api/webhooks/1479846417370448034/LsgBytZ4_bYHZ_Yz6PIvhr7mP7MWe7s4ONjauT7ImNwILBLle0A6Bjv9wBDjv4V02aIK",
					BossRaid = "https://discord.com/api/webhooks/1479846564565356636/vHymPhyWfV6oag6cddLF-Yqn3p2g75k_GBhCeG1l0eaStXEOCktx-rNC2lx46REAjhKx",
					Kistune = "https://discord.com/api/webhooks/1506899686068453468/8liT1NN-Eq8ZgwxJ88VBLEkvxrVdnXJSWANeyuKv_DcQHGypOxYiNyJzEkZFOIUwsu2i",
				}

				local tbl16 = { "Dough King", "Darkbeard", "rip_indra True Form" }
				local tbl17 = { "Cursed Captain", "Soul Reaper" }
				local tbl18 = {}
				getfenv().PingMirage = "<@&1061564724535382056>"
				getfenv().PingHakiColor = "<@&1089099922277675008"

				SendMessage = function(arg, arg2)
					local v115 = table.pack(pcall(function()
						local tbl19 = { content = Text }

						fn26({
							Url = arg2,
							Method = "POST",
							Headers = { ["Content-Type"] = "application/json" },
							Body = game:GetService("HttpService"):JSONEncode(tbl19),
						})
					end))
				end

				TimeRemain = function()
					if IsNight() then
						local find = table.find
						local v115 = table.pack(tostring(game:GetService("Lighting").TimeOfDay:split(":")[1]))
						local n_17

						if find(tbl5, unpack(v115)) >= 6 then
							local find2 = table.find
							local v116 = tbl5
							n_17 = 10 - find2(v116, tostring(game:GetService("Lighting").TimeOfDay:split(":")[1])) + 1
						else
							local find2 = table.find
							local v116 = tbl5
							n_17 = 10 - find2(v116, tostring(game:GetService("Lighting").TimeOfDay:split(":")[1]))
						end

						return n_17
					end
				end

				getfenv().EmbedColor = { White = 16777215, Red = 15548997, Pink = 16711862 }

				local function fn27()
					while task.wait(5) do
						for v117, v118 in pairs(tbl16) do
							local v119 = game:GetService("ReplicatedStorage"):FindFirstChild(v118) or workspace.Enemies:FindFirstChild(v118)

							if v119 then
								if not tbl18[v119] then
									tbl18[v119] = true
									BossFind(v118)
								end
							end
						end

						for v120, v121 in pairs(tbl17) do
							local v122 = game:GetService("ReplicatedStorage"):FindFirstChild(v121) or workspace.Enemies:FindFirstChild(v121)

							if v122 then
								if not tbl18[v122] then
									tbl18[v122] = true
									BossFind(v121, 1)
								end
							end
						end
					end
				end

				getfenv().HakiToColor = {
					["Snow White"] = EmbedColor.White,
					["Pure Red"] = EmbedColor.Red,
					["Winter Sky"] = EmbedColor.Pink,
				}

				getfenv().SendHakiColor = function()
					local commF = game:GetService("ReplicatedStorage").Remotes.CommF_
					local response = commF:InvokeServer(unpack({ "ColorsDealer", "1" }))
					local hakiColorLegend = WebhookUrl.HakiColorNormal

					if not (response == nil or response == "" or response == oldcheckhaki or response == 1 or response == "1") then
						oldcheckhaki = response

						if table.find({ "Snow White", "Pure Red", "Winter Sky" }, response) then
							hakiColorLegend = WebhookUrl.HakiColorLegend
							SendMessage(PingHakiColor, WebhookUrl.HakiColorLegend)
						end

						local v116 = table.pack(pcall(function()
							local tbl19 = {
								embeds = {
									{
										title = "Haki Notifier",
										author = { name = "nana hub Notifier.Exe", url = "https://discord.gg/wEZmsW7BXp" },
										url = "https://www.roblox.com/games/" .. game.PlaceId,
										thumbnail = {
											url = "https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/silver.jpg",
										},
										color = HakiToColor[response] or 3447003,
										fields = {
											{
												name = "Haki Color Name",
												value = tostring("```lua\n" .. response .. "```"),
												inline = true,
											},
											{
												name = "Player Count",
												value = tostring("```" .. #game.Players:GetPlayers() .. "```"),
												inline = true,
											},
											{ name = "Job Id", value = tostring("```" .. game.JobId .. "```"), inline = false },
											{
												name = "Join Script",
												value = tostring("```lua\n" .. "game:GetService(\"TeleportService\"):TeleportToPlaceInstance(" .. game.PlaceId .. "," .. "\"" .. game.JobId .. "\", game.Players.LocalPlayer)```"),
												inline = false,
											},
										},
										timestamp = os.date("!%Y-%m-%dT%H:%M:%S"),
										footer = { text = "https://discord.gg/wEZmsW7BXp" },
									},
								},
							}

							fn26({
								Url = hakiColorLegend,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = game:GetService("HttpService"):JSONEncode(tbl19),
							})
						end))
					end
				end

				FullMoonSend = function(arg)
					if arg then
						local v115 = table.pack(pcall(function()
							local str19 = "https://www.roblox.com/games/" .. game.PlaceId

							local tbl19 = {
								name = "Player Count",
								value = tostring("```" .. #game.Players:GetPlayers() .. "```"),
								inline = true,
							}

							local v115 = tostring
							local v116 = tostring
							local v117 = table.pack(TimeRemain())

							local tbl20 = {
								embeds = {
									{
										title = "Server Full Moon",
										author = {
											name = "nana hub Notifier.Exe",
											url = "https://discord.gg/wEZmsW7BXp",
											icon_url = "https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/DiscordIcon.png",
										},
										url = str19,
										thumbnail = {
											url = "https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/silver.jpg",
										},
										color = 3447003,
										fields = {
											tbl19,
											{
												name = "Time Remaining",
												value = v115("```" .. v116(unpack(v117)) .. " Minutes```"),
												inline = true,
											},
											{
												name = "Is Night",
												value = tostring("```" .. tostring(IsNight() and "True" or "False") .. "```"),
												inline = true,
											},
											{ name = "Job Id", value = tostring("```" .. game.JobId .. "```"), inline = false },
											{
												name = "Join Script",
												value = tostring("```lua\n" .. "game:GetService(\"TeleportService\"):TeleportToPlaceInstance(" .. game.PlaceId .. "," .. "\"" .. game.JobId .. "\", game.Players.LocalPlayer)```"),
											},
										},
										timestamp = os.date("!%Y-%m-%dT%H:%M:%S"),
										footer = { text = "https://discord.gg/wEZmsW7BXp" },
									},
								},
							}

							fn26({
								Url = WebhookUrl.FullMoon,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = game:GetService("HttpService"):JSONEncode(tbl20),
							})
						end))
					else
						local v115 = table.pack(pcall(function()
							local tbl19 = {
								embeds = {
									{
										title = "Server Near Full Moon",
										author = {
											name = "nana hub Notifier.Exe",
											url = "https://discord.gg/wEZmsW7BXp",
											icon_url = "https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/DiscordIcon.png",
										},
										url = "https://www.roblox.com/games/" .. game.PlaceId,
										thumbnail = {
											url = "https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/silver.jpg",
										},
										color = 3447003,
										fields = {
											{
												name = "Player Count",
												value = tostring("```" .. #game.Players:GetPlayers() .. "```"),
												inline = true,
											},
											{
												name = "Time Till Full Moon",
												value = tostring("```" .. tostring(18 - game.Lighting.ClockTime) .. " Minutes```"),
												inline = true,
											},
											{ name = "Job Id", value = tostring("```" .. game.JobId .. "```"), inline = false },
											{
												name = "Join Script",
												value = tostring("```lua\n" .. "game:GetService(\"TeleportService\"):TeleportToPlaceInstance(" .. game.PlaceId .. "," .. "\"" .. game.JobId .. "\", game.Players.LocalPlayer)```"),
											},
										},
										timestamp = os.date("!%Y-%m-%dT%H:%M:%S"),
										footer = { text = "https://discord.gg/wEZmsW7BXp" },
									},
								},
							}

							fn26({
								Url = WebhookUrl.NearFullMoon,
								Method = "POST",
								Headers = { ["Content-Type"] = "application/json" },
								Body = game:GetService("HttpService"):JSONEncode(tbl19),
							})
						end))[2]

						if v115 then
							print(v115)
						end
					end
				end

				getfenv().BossFind = function(arg, arg2)
					local bossPro = WebhookUrl.BossPro

					if arg2 == 1 then
						bossPro = WebhookUrl.BossRaid
					end

					local v115 = table.pack(pcall(function()
						local tbl19 = { name = "Player Count", value = tostring(#game.Players:GetPlayers()), inline = true }
						local tbl20 = { name = "Boss Name", value = arg, inline = true }
						local v115 = tostring
						local v116 = encode
						local v117 = table.pack(Encryptor.Encrypt(game.JobId, "Mi22wee33422d22@@"))

						local tbl21 = {
							embeds = {
								{
									title = "Boss Notify",
									author = { name = "nana hub Notifier.Exe", url = "https://discord.gg/wEZmsW7BXp" },
									thumbnail = {
										url = "https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/silver.jpg",
									},
									color = 3447003,
									fields = {
										tbl19,
										tbl20,
										{
											name = "Server Code",
											value = v115("```lua\n" .. v116(unpack(v117)) .. "```"),
											inline = false,
										},
									},
									timestamp = os.date("!%Y-%m-%dT%H:%M:%S"),
									footer = { text = "https://discord.gg/wEZmsW7BXp" },
								},
							},
						}

						local v118 = fn26({
							Url = bossPro,
							Method = "POST",
							Headers = { ["Content-Type"] = "application/json" },
							Body = game:GetService("HttpService"):JSONEncode(tbl21),
						})
					end))
				end

				LegendarySwordSend = function()
					local v115 = table.pack(pcall(function()
						local tbl19 = { name = "Player Count", value = tostring(#game.Players:GetPlayers()), inline = true }
						local v115 = tostring
						local tbl20 = { name = "Sword Name", value = v115(game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")), inline = true }
						local v116 = tostring
						local v117 = encode
						local v118 = table.pack(Encryptor.Encrypt(game.JobId, "Mi22wee33422d22@@"))

						local tbl21 = {
							embeds = {
								{
									title = "Legendary Sword",
									author = { name = "nana hub Notifier.Exe", url = "https://discord.gg/wEZmsW7BXp" },
									thumbnail = {
										url = "https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/silver.jpg",
									},
									color = 3447003,
									fields = {
										tbl19,
										tbl20,
										{
											name = "Legendary Sword",
											value = v116("```lua\n" .. v117(unpack(v118)) .. "```"),
											inline = false,
										},
									},
									image = {
										url = "https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/silver.jpg",
									},
									timestamp = os.date("!%Y-%m-%dT%H:%M:%S"),
									footer = { text = "https://discord.gg/wEZmsW7BXp" },
								},
							},
						}

						fn26({
							Url = WebhookUrl.LegendarySword,
							Method = "POST",
							Headers = { ["Content-Type"] = "application/json" },
							Body = game:GetService("HttpService"):JSONEncode(tbl21),
						})
					end))
				end

				KitsuneSend = function()
					local v115 = table.pack(pcall(function()
						local tbl19 = { name = "Player Count", value = tostring(#game.Players:GetPlayers()), inline = true }
						local v115 = tostring
						local v116 = tostring
						local tbl20 = { name = "Time Remaining", value = v115("```" .. v116(TimeRemain()) .. " Minutes```"), inline = true }
						local v117 = tostring
						local v118 = encode
						local v119 = table.pack(Encryptor.Encrypt(game.JobId, "Mi22wee33422d22@@"))

						local tbl21 = {
							embeds = {
								{
									title = "Kitsune Island",
									author = { name = "nana hub Notifier.Exe", url = "https://discord.gg/wEZmsW7BXp" },
									thumbnail = {
										url = "https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/silver.jpg",
									},
									color = 3447003,
									fields = {
										tbl19,
										tbl20,
										{
											name = "Kitsune Island",
											value = v117("```lua\n" .. v118(unpack(v119)) .. "```"),
											inline = false,
										},
									},
									timestamp = os.date("!%Y-%m-%dT%H:%M:%S"),
									footer = { text = "https://discord.gg/wEZmsW7BXp" },
								},
							},
						}

						fn26({
							Url = WebhookUrl.Kistune,
							Method = "POST",
							Headers = { ["Content-Type"] = "application/json" },
							Body = game:GetService("HttpService"):JSONEncode(tbl21),
						})
					end))
				end

				MirageSend = function()
					if table.pack(pcall(function()
						local tbl19 = { name = "nana hub Notifier.Exe", url = "https://discord.gg/wEZmsW7BXp" }
						local tbl20 = { url = "https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/silver.jpg" }
						local v115 = IsNight
						local tbl21 = { name = "Player Count", value = tostring(#game.Players:GetPlayers()), inline = true }
						local tbl22 = { name = "Time", value = v115() and "Night" or "Day", inline = true }
						local str19 = IsNight() and "Night Time Remaining" or "Time Till Night"
						local v116 = IsNight()
						local v118 = v116

						if v116 then
							local v120 = tostring
							local v121 = tostring
							v118 = v120("```" .. v121(TimeRemain()) .. " Minutes```")
						end

						local str20 = v118 or tostring("```" .. tostring(19 - game.Lighting.ClockTime) .. " Minutes```")
						local v120 = tostring
						local v121 = encode
						local v122 = table.pack(Encryptor.Encrypt(game.JobId, "Mi22wee33422d22@@"))

						local tbl23 = {
							embeds = {
								{
									title = "Mirage Island",
									author = tbl19,
									thumbnail = tbl20,
									color = 3447003,
									fields = {
										tbl21,
										tbl22,
										{ name = str19, value = str20, inline = false },
										{
											name = "Mirage Island",
											value = v120("```lua\n" .. v121(unpack(v122)) .. "```"),
											inline = false,
										},
									},
									image = {
										url = "https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/silver.jpg",
									},
									timestamp = os.date("!%Y-%m-%dT%H:%M:%S"),
									footer = { text = "https://discord.gg/wEZmsW7BXp" },
								},
							},
						}

						fn26({
							Url = WebhookUrl.Mirage,
							Method = "POST",
							Headers = { ["Content-Type"] = "application/json" },
							Body = game:GetService("HttpService"):JSONEncode(tbl23),
						})
					end))[1] and IsNight() then
						SendMessage(PingMirage, WebhookUrl.Mirage)
					end
				end

				spawn(fn27)

				if Sea2 then
					local flag18 = false

					if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1") then
						flag18 = true
						LegendarySwordSend()

						delay(1500, function()
							flag18 = false
						end)
					end

					spawn(function()
						while Sea2 and task.wait(60) do
							if not flag18 and game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1") then
								flag18 = true
								LegendarySwordSend()

								delay(1500, function()
									flag18 = false
								end)
							end
						end
					end)

					SendHakiColor()

					while task.wait(60) do
						SendHakiColor()
					end
				elseif Sea3 then
					game.Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
						if v96() == "Full Moon OMG" then
							local v115 = IsNight

							if v115() then
								if not CheckedMoonT then
									CheckedMoonT = true
									CheckMoonT2 = false
									FullMoonSend(true)
								end
							else
								if 18 - game.Lighting.ClockTime >= 0 and game.Lighting.ClockTime < 18 and game.Lighting.ClockTime >= 12 then
									if not CheckMoonT2 then
										CheckMoonT2 = true
										FullMoonSend()
									end
								end
							end
						else
							CheckedMoonT = false
						end
					end)

					if game:GetService("Workspace").Map:FindFirstChild("KitsuneIsland") and game:GetService("Workspace").Map.KitsuneIsland:FindFirstChild("ShrineDialogPart2") and v96() == "Full Moon OMG" then
						KitsuneSend()
					end

					game.Workspace.Map.ChildAdded:Connect(function(child)
						if string.find(child.Name, "KitsuneIsland") and child:WaitForChild("ShrineDialogPart2", 60) and v96() == "Full Moon OMG" then
							KitsuneSend()
						end
					end)

					local v116 = pairs

					for v119, v120 in v116(game:GetService("Workspace").Map:GetChildren()) do
						if string.find(v120.Name, "MysticIsland") then
							MirageSend()
						end
					end

					game.Workspace.Map.ChildAdded:Connect(function(child)
						if string.find(child.Name, "MysticIsland") then
							MirageSend()
						end
					end)

					SendHakiColor()

					while task.wait(60) do
						SendHakiColor()
					end
				end
			end

			local function fn19(arg)
				if arg ~= nil then
					if DoneBeGod then
						return
					end

					repeat
						local v97 = wait
						v97()
					until localPlayer.Team and arg:FindFirstChild("LowerTorso") and arg:FindFirstChild("LowerTorso"):FindFirstChild("Root")

					local v97 = arg
					local humanoidRootPart = arg:WaitForChild("HumanoidRootPart")
					local v98 = pairs

					for v101, v102 in v98(humanoidRootPart:GetChildren()) do
						if v102.Name == "CrewBBG" or v102.Name == "MarineBBG" then
							v102:Destroy()
						end
					end

					local cFrame = humanoidRootPart.CFrame
					if not v97:FindFirstChild("LowerTorso") or v97.PrimaryPart ~= humanoidRootPart then
						return
					end
					removeNametags = true

					if removeNametags then
						local billboardGui = humanoidRootPart:FindFirstChildOfClass("BillboardGui")

						if billboardGui then
							billboardGui:Destroy()
						end

						humanoidRootPart.ChildAdded:Connect(function(child)
							if child:IsA("BillboardGui") then
								task.wait()
								child:Destroy()
							end
						end)
					end

					local clone = v97.LowerTorso.Root:Clone()
					humanoidRootPart.Parent = workspace
					v97.PrimaryPart = humanoidRootPart
					local moveTo = v97.MoveTo
					moveTo(v97, Vector3.new(cFrame.X, 9e9, cFrame.Z))
					humanoidRootPart.Parent = v97
					task.wait(0.5)
					clone.Parent = humanoidRootPart
					humanoidRootPart.CFrame = cFrame
					arg:WaitForChild("CharacterReady"):Destroy()
					DoneBeGod = true
				end
			end

			local function fn20(arg)
				return arg:FindFirstChild("HumanoidRootPart")
			end

			spawn(fn18)
			v84 = nil

			local function fn21(arg)
				local character = arg or localPlayer.Character

				if character and character.Parent and v84(character) and character:FindFirstChild("Humanoid") then
					if character:FindFirstChild("Humanoid").Health and character:FindFirstChild("Humanoid").Health > 0 then
						return true
					end
				end

				return false
			end

			local function fn22()
				local tbl10 = {}
				local v97 = pairs

				for v100, v101 in v97(Players:GetPlayers()) do
					if v101 ~= localPlayer then
						table.insert(tbl10, v101.Name)
					end
				end

				return tbl10
			end

			local function fn23()
				local players = Players:GetPlayers()
				local remove = table.remove
				remove(players, table.find(players, localPlayer))
				return players
			end

			alive = function()
				if localPlayer.Character then
					if v84(localPlayer.Character) and localPlayer.Character:FindFirstChild("Humanoid") then
						if localPlayer.Character:FindFirstChild("Humanoid").Health > 0 then
							return true
						end
					end
				end

				task.wait(5)
				return false
			end

			v84 = fn20

			local function fn24(arg)
				if arg.Parent == Players then
					arg = arg.Character
				end

				if arg then
					return (arg:FindFirstChild("Head"))
				end
				return false
			end

			v85 = fn21
		end

		local function fn16(arg)
			local position = nil

			if arg then
				if typeof(arg) == "CFrame" then
					position = arg.Position
				elseif type(arg) == "vector" then
					position = arg
				else
					if typeof(arg) == "Instance" and arg:IsA("BasePart") then
						position = arg.Position
					elseif arg:FindFirstChild("HumanoidRootPart") then
						position = arg:FindFirstChild("HumanoidRootPart").Position
					end
				end
			end

			return position
		end

		local function fn17(arg)
			local flag13 = true

			if arg == arg then
				if arg ~= 1 / 0 then
					flag13 = arg == -1 / 0
				end
			end

			return flag13
		end

		getgenv().Alive = alive

		local function fn18(arg, arg2)
			if arg and v84(arg) then
				v84(arg).Transparency = 1

				if arg2 then
					v84(arg).CanCollide = false
				end

				v84(arg).Size = Vector3.new(100, 100, 100)
			end
		end

		local function fn19(arg)
			if v84(localPlayer.Character) then
				if arg then
					if not v84(localPlayer.Character):FindFirstChild("VelocityBody") then
						local bodyVelocity = Instance.new("BodyVelocity")
						bodyVelocity.Parent = v84(localPlayer.Character)
						bodyVelocity.Name = "VelocityBody"
						bodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
						bodyVelocity.Velocity = Vector3.new(0, 0, 0)
					end
				elseif v84(localPlayer.Character):FindFirstChild("VelocityBody") then
					v84(localPlayer.Character).VelocityBody:Destroy()
				end
			end
		end

		v86 = fn19
		local v95 = fn16

		local function fn20(arg, arg2)
			local character = arg2 or localPlayer.Character
			local v96 = v95(arg)
			local v97 = v95(character)

			if v96 and v97 then
				local n_8 = v97.x - v96.x
				local n_9 = v97.z - v96.z
				return math.sqrt(n_8 * n_8 + n_9 * n_9)
			end

			local v98 = print
			return v98("Invalid Type", debug.traceback())
		end

		local function fn21()
			if v85() and localPlayer.Character.Humanoid.SeatPart and localPlayer.Character.Humanoid.SeatPart.Parent then
				local v97 = pairs

				for v100, v101 in v97(localPlayer.Character.Humanoid.SeatPart.Parent:GetDescendants()) do
					local v102 = v101

					pcall(function()
						if v102:IsA("BasePart") and v102.CanCollide == true and v102.Name ~= floatName then
							v102.CanCollide = false
						end
					end)
				end
			end
		end

		local function fn22(arg, arg2)
			local character = arg2 or localPlayer.Character
			local v96 = v95(arg)
			local v97 = v96
			local v98 = v95(character)

			if v96 then
				v97 = v98
			end

			if v97 then
				return (v96 - v98).magnitude
			end
			local v99 = print
			return v99("Invalid Type", debug.traceback())
		end

		ConvertStringToVector3 = function(arg)
			local match, v96, v97 = arg:match("([-0-9.]+),%s([-0-9.]+),%s([-0-9.]+)")
			local v98 = match
			local vector2 = Vector3.new
			local num = tonumber(v98)
			local num2 = tonumber(v96)
			return vector2(num, num2, tonumber(v97))
		end

		NewPos = function(arg, arg2)
			if v85() and v85(arg) then
				if arg2 == nil then
					arg2 = Vector3.new(0, 0, 0)
				end

				local y = arg2.Y
				local n_8 = v84(arg).Position.Y + y
				return CFrame.new(v84(arg).Position.X, n_8, v84(arg).Position.Z) * CFrame.new(arg2.X, 0, arg2.Z)
			end
		end

		local v96 = fn14

		StopTween = function()
			CancelingTween = true
			TweeningV2 = false
			v96()
			local tweenInfo = TweenInfo.new(0, Enum.EasingStyle.Linear)
			game:service("TweenService"):Create(v84(localPlayer.Character), tweenInfo, { CFrame = v84(localPlayer.Character).CFrame }):Play()
			v96()
			v86(false)
			CancelingTween = false
		end

		FixTP = function(arg)
			if arg and v85() then
				if Sea1 then
					local v99 = arg == "Fishman Warrior" or arg == "Fishman Commando" or arg == "Fishman Lord" or string.find(arg, "Fishman Commando")

					if not arg == "Fishman Warrior" then
						if not arg == "Fishman Commando" then
							local v104 = arg == "Fishman Lord" or string.find(arg, "Fishman Commando") or string.find(arg, "Fishman Warrior")
						end
					end

					if v99 and (v84(localPlayer.Character).Position - Vector3.new(61163.8515625, 11.6796875, 1819.7841796875)).magnitude >= 3000 then
						repeat
							wait()
							local commF = game:GetService("ReplicatedStorage").Remotes.CommF_
							local invokeServer = commF.InvokeServer
							invokeServer(commF, "requestEntrance", Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
						until (v84(localPlayer.Character).Position - Vector3.new(61163.8515625, 11.6796875, 1819.7841796875)).magnitude < 3000
					end

					if v99 and (v84(localPlayer.Character).Position - Vector3.new(61163.8515625, 11.6796875, 1819.7841796875)).magnitude >= 3000 then
						repeat
							wait()
							local commF = game:GetService("ReplicatedStorage").Remotes.CommF_
							local invokeServer = commF.InvokeServer
							invokeServer(commF, "requestEntrance", Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
						until (v84(localPlayer.Character).Position - Vector3.new(61163.8515625, 11.6796875, 1819.7841796875)).magnitude < 3000
					end

					if not v99 then
						local flag15 = (v84(localPlayer.Character).Position - Vector3.new(61163.8515625, 11.6796875, 1819.7841796875)).magnitude < 3000
					end
				end
			end
		end

		if not isfolder("nana hub") then
			makefolder("nana hub")
		end

		repeat
			task.wait(0.1)
		until isfolder("nana hub")

		if not isfolder("nana hub/AutoBounty") then
			makefolder("nana hub/AutoBounty")
		end

		repeat
			task.wait(0.1)
		until isfolder("nana hub/AutoBounty")

		if not isfolder("nana hub/AutoBounty/CustomTheme") then
			makefolder("nana hub/AutoBounty/CustomTheme")
		end

		str6 = "nana hub/AutoBounty"
		str7 = "nana hub/AutoBounty/CustomTheme"
		local str8 = "nana hub/AutoBounty/" .. localPlayer.Name

		if not isfolder("nana hub/AutoBounty/" .. localPlayer.Name) then
			makefolder("nana hub/AutoBounty/" .. localPlayer.Name)
		end

		local str9 = str6 .. "/Notify"

		if not isfolder(str9) then
			makefolder(str9)

			repeat
				wait()
			until isfolder(str9)
		end

		local v97 = v83
		local flag13 = type(getgenv().Setting) == "table" and type(getgenv().Setting.Config) == "table"
		v89 = v97

		if flag13 then
			for v100, v101 in pairs(getgenv().Setting.Config) do
				if localPlayer.Name == v100 and isfile(str6 .. "/" .. v101) then
					local v103 = loadstring
					v103(readfile(str6 .. "/" .. v101))()
				end
			end
		end

		if isfile(str8 .. "/webhook.txt") then
			local v98

			do
				local v99 = v89
				getgenv().Setting = getgenv().Setting or {}
				v98 = v99
			end

			local v99 = v98
			local setting = getgenv().Setting
			setting.WebHook = getgenv().Setting.WebHook or getgenv().Setting.Webhook or {}
			v89 = v99
			getgenv().Setting.WebHook.Url = readfile(str8 .. "/webhook.txt")
		end

		pcall(function()
			task.wait(1.5)
			filetr = str8 .. "/BountyEarned.json"

			if isfile(filetr) then
				local v98 = nil

				local function fn23()
					local v99 = HttpService
					local jsonDecode = v99.JSONDecode
					v98 = jsonDecode(v99, readfile(filetr))
				end

				v98 = nil

				if table.pack(pcall(fn23))[1] then
					TotalBounty = tonumber(v98.Bounty) or 0
					OldTimeElapsed = tonumber(v98.Time) or 0

					if not v98.LastBounty then
						LastBountyEarned = TotalBounty
					else
						LastBountyEarned = tonumber(v98.LastBounty) or TotalBounty
					end
				else
					TotalBounty = 0
					LastBountyEarned = 0
					OldTimeElapsed = 0
				end
			else
				TotalBounty = 0
				getfenv().LastBountyEarned = 0
				getfenv().OldTimeElapsed = 0
			end
		end)
	end

	local fn14, fn15, fn16

	do
		do
			local function fn21(arg, arg2, arg3)
				local url = playerSetting.WebHook and playerSetting.WebHook.Url
				local distributedGameTime = game.Workspace.DistributedGameTime
				local n_8 = math.floor(distributedGameTime / 60 % 60)
				local format = string.format
				local v95 = GameName
				local v96 = format("%.0fh:%.0fm:%.0fs", math.floor(distributedGameTime / 3600), n_8, distributedGameTime % 60)
				local v97 = tostring
				local v98 = tostring

				local tbl8 = {
					embeds = {
						{
							title = v95,
							author = {
								name = "nana hub Auto Bounty",
								icon_url = "https://raw.githubusercontent.com/minhhau207-hiro/rblx/main/W-azure/asset/DiscordIcon.png",
							},
							description = "You Have Dominated " .. (T_Executions or "N/A") .. " Servers",
							color = 3447003,
							fields = {
								{ name = "Player:", value = tostring("||" .. localPlayer.Name .. "||"), inline = true },
								{ name = "Current Bounty:", value = tostring("```" .. arg .. "```"), inline = true },
								{
									name = "Bounty Check:",
									value = tostring("```" .. arg3 .. ": " .. arg2 .. "```"),
									inline = true,
								},
								{ name = "Client Elapsed:", value = tostring("```" .. v96 .. "```"), inline = true },
								{
									name = "Targeted:",
									value = v97("```" .. (v98(getgenv().CurrentTarget) or "Unknown") .. "```"),
									inline = true,
								},
							},
							timestamp = os.date("!%Y-%m-%dT%H:%M:%S"),
							footer = { text = "https://discord.gg/NKUKRhUFNa" },
						},
					},
				}

				local v99 = tbl8
				fn8(str5, v99)

				if playerSetting.WebHook and playerSetting.WebHook.Enable and url and url ~= str5 then
					fn8(url, v99)
				end
			end

			local function fn22(arg)
				local n_8 = math.floor((string.len(arg) - 1) / 3)

				for n_9 = 1, n_8 do
					arg = string.sub(arg, 1, -3 * n_9 - n_9) .. "," .. string.sub(arg, -3 * n_9 - n_9 + 1)
				end

				return arg
			end

			local function fn23()
				if not filetr then
					return
				end

				pcall(function()
					local v95 = writefile
					local v96 = filetr
					local jsonEncode = HttpService.JSONEncode
					local v97 = HttpService
					local v98 = TotalBounty
					local v99 = LastBountyEarned
					local num = tonumber(TimeElapsed)
					local n_8 = num
					local v100 = v95

					if not num then
						n_8 = tonumber(OldTimeElapsed) or 0
					end

					v100(v96, jsonEncode(v97, { Bounty = v98, LastBounty = v99, Time = n_8 }))
				end)
			end

			local value = game:GetService("Players").LocalPlayer.leaderstats["Bounty/Honor"].Value
			local v95 = fn21
			local v96 = fn22
			local n_8 = 0

			getallbounty = function()
				local n_9 = 0
				local match = pairs

				for v99, v101 in match(listfiles(str6)) do
					match = v101:gsub("\\", "/"):gsub("/+$", ""):match("([^/]+)$")
					local v102 = match

					if isfolder(v101) and v102 ~= localPlayer.Name then
						local str8 = v101 .. "/BountyEarned.json"
						match = isfile

						if match(str8) then
							local function fn24()
								local v103 = HttpService
								return v103:JSONDecode(readfile(str8))
							end

							match = pcall
							local v103, v104 = match(fn24)
							local v105 = v103 and type(v104) == "table" and tonumber(v104.Bounty)
							local v106 = v105

							if v105 then
								local flag14 = v105 == v105
								local flag15 = flag14

								if flag14 then
									local huge = math.huge
									flag15 = math.abs(v105) < huge
								end

								v106 = flag15
							end

							if v106 then
								match = n_9 + v105
								n_9 = match
							end
						end
					end
				end

				n_8 = n_9
				TotalAllBounty = n_9 + (tonumber(TotalBounty) or 0)
				return TotalAllBounty
			end

			local v97 = fn23

			if getgenv().__AutoBountyStatsConnection then
				getgenv().__AutoBountyStatsConnection:Disconnect()
			end

			fn14 = function(arg)
				local fn24 = arg or function()
					return true
				end

				if v85() and fn24() then
					return true
				end
			end

			getgenv().__AutoBountyStatsConnection = game:GetService("Players").LocalPlayer.leaderstats["Bounty/Honor"].Changed:Connect(function(arg)
				local v98 = tonumber
				local v99 = v98(arg)
				local flag14 = not v99
				local v100 = flag14

				if not flag14 then
					local flag15 = v99 ~= v99
					local flag16 = flag15

					if not flag15 then
						local huge = math.huge
						flag16 = math.abs(v99) == huge
					end

					v100 = flag16
				end

				if v100 then
					return
				end
				local n_9 = v99 - value
				value = v99
				getfenv().TotalBounty = (tonumber(TotalBounty) or 0) + n_9
				TotalAllBounty = n_8 + TotalBounty
				v97()

				if n_9 ~= 0 then
					task.spawn(function()
						local v101 = pcall
						local v102 = v95
						local v103 = v96
						local v104 = v103(tostring(v99))
						local v105 = v96
						local v106 = tostring
						v101(v102, v104, v105(v106(math.abs(n_9))), n_9 > 0 and "Earned" or "Lost")
					end)
				end
			end)

			StartTime = 0

			fn15 = function(arg)
				if v85(arg) and arg:FindFirstChild("RaceTransformed") and arg.RaceTransformed.Value then
					return true
				end
				return false
			end

			local resume = coroutine.resume

			fn16 = function(arg)
				local fn24 = arg or function()
					return true
				end

				if v85() and localPlayer.Character.Humanoid.Health <= localPlayer.Character.Humanoid.MaxHealth * 80 / 100 and fn24() then
					return true
				end
			end

			resume(coroutine.create(function()
				while wait(1) do
					if StartTime then
						StartTime = StartTime + 1
					end
				end
			end))

			local function fn24()
				local genv = getgenv()
				local theme = getgenv().Theme == nil and { OldTheme = false, Name = "Zhongli", Custom = { Enable = false } } or getgenv().Theme
				genv.Theme = theme

				if type(getgenv().Theme) == "table" then
					if not getgenv().Theme.OldTheme then
						warn("12312123")

						if type(getgenv().Theme.Custom) ~= "table" then
							getgenv().Theme.Custom = { Enable = false }
						end

						Instance.new("BlurEffect", game.Lighting).Size = 35
						local RunService2 = game:GetService("RunService")
						local TweenService = game:GetService("TweenService")
						local v98 = getsynasset or getcustomasset
						local v99 = _G
						v99.SelectTheme = getgenv().Theme.Name or "Zhongli"
						_G.CurrentBounty = math.random(100, 30000000)
						_G.BountyEarned = math.random(100, 30000000)
						_G.ClientTimeElapsed = "0h:0m:0s"

						_G.CustomConfigs = {
							Properties = {
								char_size = UDim2.new(0.468, 0, 3.158, 0),
								char_pos = UDim2.new(0.563, 0, -0.175, 0),
								title_color = Color3.fromRGB(0, 0, 0),
								titleback_color = Color3.fromRGB(0, 0, 0),
								list_color = Color3.fromRGB(0, 0, 0),
								liststroke_color = Color3.fromRGB(0, 0, 0),
								button_color = Color3.fromRGB(0, 0, 0),
							},
						}

						if getgenv().Theme.Custom.Enable then
							for v102, v103 in pairs(_G.CustomConfigs.Properties) do
								local v104 = v102

								if getgenv().Theme.Custom[v104] ~= nil then
									_G.CustomConfigs.Properties[v104] = getgenv().Theme.Custom[v104]
								end
							end
						end

						local tbl9 = {
							Raiden = {
								char = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/7vq3og.png",
								button = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/0i3qmu.png",
								theme = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/RV7hNG.png",
								sticker = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/TDt20B.png",
							},
							Ayaka = {
								char = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/ekxRAB.png",
								button = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/rvI2YB.png",
								theme = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/t3cxJJ.png",
								sticker = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/TjwbgL.png",
							},
							Zhongli = {
								char = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/2CBqKj.png",
								button = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/EHgqan.png",
								theme = "https://raw.githubusercontent.com/tamdznanatv/1/refs/heads/main/IMG_8040.png",
								sticker = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/hQWSVH.png",
							},
							Yelan = {
								char = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/Sd6yN3.png",
								button = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/m8yFf3.png",
								theme = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/6IQ3Zl.png",
								sticker = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/oeXGQf.png",
							},
							Miko = {
								char = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/GvqF6Q.png",
								button = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/p3CMS1.png",
								theme = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/BPdFkg.png",
								sticker = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/gRg69O.png",
							},
							Nahida = {
								char = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/9BrrYr.png",
								button = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/MMegZP.png",
								theme = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/3XQdZc.png",
								sticker = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/o4JFQb.png",
							},
							Ganyu = {
								char = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/O5pJAq.png",
								button = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/tfOybL.png",
								theme = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/9JOXdS.png",
								sticker = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/Hv28SP.png",
							},
							Keqing = {
								char = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/C1XlLC.png",
								button = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/gmSyTj.png",
								theme = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/LK4gE5.png",
								sticker = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/h5ZaS2.png",
							},
							Barbara = {
								char = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/GEvL50.png",
								button = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/ulBIby.png",
								theme = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/opoDrs.png",
								sticker = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/XkMVVv.png",
							},
							Nilou = {
								char = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/ygOFSk.png",
								button = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/eye640.png",
								theme = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/Qx2PoK.png",
								sticker = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/nIAL8g.png",
							},
							Zhongli = {
								char = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/vIxTAb.png",
								button = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/ojUInm.png",
								theme = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/nJCuhz.png",
								sticker = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/Bp6d5J.png",
							},
							Layla = {
								char = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/vIxTAb.png",
								button = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/ojUInm.png",
								theme = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/nJCuhz.png",
								sticker = "https://raw.githubusercontent.com/minhhau207-hiro/img/main/cdn/Bp6d5J.png",
							},
						}

						local str11 = str6 .. "/kys"

						if not isfolder(str11) then
							makefolder(str11)

							repeat
								wait()
							until isfolder(str11)
						end

						local function fn25(arg)
							local tbl10 = {}
							local n_9 = #arg

							for n_10 = 1, n_9 do
								tbl10[n_10] = string.byte(arg, n_10)
							end

							return tbl10
						end

						getfenv().string_to_byte_array = fn25

						local function fn26(arg)
							local n_9 = #arg
							local tbl10 = {}

							for n_10 = 1, n_9 do
								tbl10[n_10] = string.char(arg[n_10])
							end

							return table.concat(tbl10)
						end

						getfenv().byte_array_to_string = fn26

						hash_key = function(arg, arg2)
							local v100 = string_to_byte_array(arg)
							local tbl10 = {}

							for n_9 = 1, arg2 do
								tbl10[n_9] = (v100[(n_9 - 1) % #v100 + 1] * n_9 + 37) % 256
							end

							return tbl10
						end

						custom_cipher = function(arg, arg2, arg3)
							local v100 = string_to_byte_array(arg)
							local v101 = hash_key(arg2, #arg)
							local tbl10 = {}
							local v102 = tbl10
							local n_9 = #v100

							for n_10 = 1, n_9 do
								local n_11 = arg3
								local v104 = n_10

								if arg3 then
									n_11 = v100[v104] + v101[v104]
								end

								local n_12 = n_11 or v100[v104] - v101[v104]
								local v106 = arg3 and v104
								tbl10 = (n_12 + (v106 or -v104)) % 256
								v102[v104] = tbl10
							end

							return byte_array_to_string(v102)
						end

						encrypt = function(arg, arg2)
							return custom_cipher(arg, arg2, true)
						end

						decrypt = function(arg, arg2)
							return custom_cipher(arg, arg2, false)
						end

						add_signal = function(arg, arg2)
							return arg2 .. arg
						end

						check_signal = function(arg, arg2)
							return arg:sub(1, #arg2) == arg2
						end

						remove_signal = function(arg, arg2)
							return arg:sub(arg2 + 1)
						end

						downloadasset = function()
							for v102, v103 in pairs(tbl9) do
								local v104 = v102

								if v104 == _G.SelectTheme then
									if isfolder(str11 .. "/" .. v104) then
										local v105, v106, v107 = pairs(v103)

										while true do
											local v108
											v107, v108 = v105(v106, v107)

											if v107 then
												getimg = v82({ Url = v108, Method = "GET" })
												local v109 = v107

												if getimg.Success and getimg.Body then
													writefile(str11 .. "/" .. v104 .. "/" .. v109 .. ".bin", getimg.Body)
												end
											else
												break
											end
										end
									end
								end
							end
						end

						local function fn27(arg)
							if isfile(arg) then
								return v98(arg)
							end
						end

						if not getgenv().Theme.Custom.Enable then
							if not tbl9[_G.SelectTheme] then
								_G.SelectTheme = "Zhongli"
							end

							if not isfolder(str11 .. "/" .. _G.SelectTheme) then
								makefolder(str11 .. "/" .. _G.SelectTheme)
								print("Downloading assests.")
							end

							if _G.SelectTheme ~= "Custom" then
								local str14 = str11 .. "/" .. _G.SelectTheme .. "/"

								if not isfile(str14 .. "char.bin") or not isfile(str14 .. "sticker.bin") or not isfile(str14 .. "button.bin") or not isfile(str14 .. "button.bin") then
									downloadasset()
								end
							end
						end

						print("Downloaded!")

						_G.Configs = {
							MainFrame = { Size = UDim2.new(0.6, 0, 0.6, 0), Position = UDim2.new(0.2, 0, 0.2, 0) },
							Nahida = {
								Properties = {
									char_size = UDim2.new(0.468, 0, 1.158, 0),
									char_pos = UDim2.new(0.563, 0, -0.175, 0),
									title_color = Color3.fromRGB(166, 255, 110),
									titleback_color = Color3.fromRGB(69, 104, 45),
									list_color = Color3.fromRGB(166, 255, 110),
									liststroke_color = Color3.fromRGB(69, 104, 45),
									button_color = Color3.fromRGB(166, 255, 110),
								},
							},
							Miko = {
								Properties = {
									char_size = UDim2.new(0.468, 0, 1.158, 0),
									char_pos = UDim2.new(0.563, 0, -0.175, 0),
									title_color = Color3.fromRGB(231, 158, 165),
									titleback_color = Color3.fromRGB(100, 49, 50),
									list_color = Color3.fromRGB(231, 158, 165),
									liststroke_color = Color3.fromRGB(100, 49, 50),
									button_color = Color3.fromRGB(231, 113, 115),
								},
							},
							Zhongli = {
								Properties = {
									char_size = UDim2.new(0.468, 0, 1.158, 0),
									char_pos = UDim2.new(0.563, 0, -0.175, 0),
									title_color = Color3.fromRGB(231, 85, 88),
									titleback_color = Color3.fromRGB(100, 49, 50),
									list_color = Color3.fromRGB(231, 85, 88),
									liststroke_color = Color3.fromRGB(100, 49, 50),
									button_color = Color3.fromRGB(231, 113, 115),
								},
							},
							Raiden = {
								Properties = {
									char_size = UDim2.new(0.538, 0, 1.331, 0),
									char_pos = UDim2.new(0.583, 0, -0.343, 0),
									title_color = Color3.fromRGB(255, 221, 252),
									titleback_color = Color3.fromRGB(169, 20, 255),
									list_color = Color3.fromRGB(255, 221, 252),
									liststroke_color = Color3.fromRGB(151, 123, 207),
									button_color = Color3.fromRGB(255, 221, 252),
								},
							},
							Keqing = {
								Properties = {
									char_size = UDim2.new(0.538, 0, 1.331, 0),
									char_pos = UDim2.new(0.583, 0, -0.323, 0),
									title_color = Color3.fromRGB(198, 198, 238),
									titleback_color = Color3.fromRGB(93, 71, 115),
									list_color = Color3.fromRGB(198, 198, 238),
									liststroke_color = Color3.fromRGB(93, 71, 115),
									button_color = Color3.fromRGB(198, 198, 238),
								},
							},
							Yelan = {
								Properties = {
									char_size = UDim2.new(0.561, 0, 1.389, 0),
									char_pos = UDim2.new(0.509, 0, -0.384, 0),
									title_color = Color3.fromRGB(0, 174, 255),
									titleback_color = Color3.fromRGB(4, 53, 84),
									list_color = Color3.fromRGB(0, 174, 255),
									liststroke_color = Color3.fromRGB(4, 53, 84),
									button_color = Color3.fromRGB(25, 213, 255),
								},
							},
							Barbara = {
								Properties = {
									char_size = UDim2.new(0.538, 0, 1.331, 0),
									char_pos = UDim2.new(0.583, 0, -0.343, 0),
									title_color = Color3.fromRGB(221, 249, 255),
									titleback_color = Color3.fromRGB(40, 89, 166),
									list_color = Color3.fromRGB(221, 249, 255),
									liststroke_color = Color3.fromRGB(52, 119, 207),
									button_color = Color3.fromRGB(221, 249, 255),
								},
							},
							Ayaka = {
								Properties = {
									char_size = UDim2.new(0.538, 0, 1.331, 0),
									char_pos = UDim2.new(0.583, 0, -0.343, 0),
									title_color = Color3.fromRGB(221, 249, 255),
									titleback_color = Color3.fromRGB(40, 89, 166),
									list_color = Color3.fromRGB(221, 249, 255),
									liststroke_color = Color3.fromRGB(52, 119, 207),
									button_color = Color3.fromRGB(221, 249, 255),
								},
							},
							Nilou = {
								Properties = {
									char_size = UDim2.new(0.508, 0, 1.301, 0),
									char_pos = UDim2.new(0.492, 0, -0.285, 0),
									title_color = Color3.fromRGB(255, 138, 138),
									titleback_color = Color3.fromRGB(130, 44, 44),
									list_color = Color3.fromRGB(215, 244, 255),
									liststroke_color = Color3.fromRGB(164, 187, 195),
									button_color = Color3.fromRGB(215, 244, 255),
								},
							},
							Zhongli = {
								Properties = {
									char_size = UDim2.new(0.63, 0, 1.461, 0),
									char_pos = UDim2.new(0.513, 0, -0.359, 0),
									title_color = Color3.fromRGB(250, 229, 146),
									titleback_color = Color3.fromRGB(72, 30, 16),
									list_color = Color3.fromRGB(250, 229, 146),
									liststroke_color = Color3.fromRGB(72, 30, 16),
									button_color = Color3.fromRGB(250, 229, 146),
								},
							},
							Ganyu = {
								Properties = {
									char_size = UDim2.new(0.51, 0, 1.2, 0),
									char_pos = UDim2.new(0.583, 0, -0.243, 0),
									title_color = Color3.fromRGB(221, 249, 255),
									titleback_color = Color3.fromRGB(40, 89, 166),
									list_color = Color3.fromRGB(221, 249, 255),
									liststroke_color = Color3.fromRGB(52, 119, 207),
									button_color = Color3.fromRGB(221, 249, 255),
								},
							},
							Layla = {
								Properties = {
									char_size = UDim2.new(0.588, 0, 1.488, 0),
									char_pos = UDim2.new(0.525, 0, -0.28, 0),
									title_color = Color3.fromRGB(145, 212, 235),
									titleback_color = Color3.fromRGB(110, 170, 206),
									list_color = Color3.fromRGB(216, 204, 179),
									liststroke_color = Color3.fromRGB(161, 148, 155),
									button_color = Color3.fromRGB(216, 204, 179),
								},
							},
						}

						local tbl10 = { "png", "jpg", "jpeg", "bin" }

						GetTween = function(arg, arg2, arg3, arg4, arg5)
							return TweenService:Create(arg, TweenInfo.new(arg2, arg3, arg4), arg5)
						end

						local screenGui = Instance.new("ScreenGui")
						local frame = Instance.new("Frame")
						local imageLabel = Instance.new("ImageLabel")
						local uiCorner = Instance.new("UICorner")
						local imageLabel2 = Instance.new("ImageLabel")
						local uiCorner2 = Instance.new("UICorner")
						Instance.new("TextLabel")
						local textLabel = Instance.new("TextLabel")
						local frame2 = Instance.new("Frame")
						local uiGridLayout = Instance.new("UIGridLayout")
						local frame3 = Instance.new("Frame")
						local uiListLayout = Instance.new("UIListLayout")
						local imageLabel3 = Instance.new("ImageLabel")
						print("Loading Configs/assests.")
						local str14, properties

						if not getgenv().Theme.Custom.Enable then
							local zhongli = _G.Configs[_G.SelectTheme] or _G.Configs.Zhongli
							str14 = str11 .. "/" .. _G.SelectTheme .. "/"
							properties = zhongli.Properties
						else
							properties = _G.CustomConfigs.Properties
							str14 = str7 .. "/" .. _G.SelectTheme .. "/"
						end

						local tbl11 = { char = "", theme = "", sticker = "", button = "" }

						for v102, v103 in pairs(tbl11) do
							local v104 = v102

							for v107, v108 in pairs(tbl10) do
								if isfile(str14 .. v104 .. "." .. v108) then
									tbl11[v104] = tostring(str14 .. v104 .. "." .. v108)
								end
							end
						end

						if not getgenv().Theme.Custom.Enable then
							repeat
								wait()
							until isfile(str14 .. "theme.bin")

							repeat
								wait()
							until isfile(str14 .. "char.bin")

							repeat
								wait()
							until isfile(str14 .. "sticker.bin")

							repeat
								wait()
							until isfile(str14 .. "button.bin")
						end

						print("Loaded!")
						wait()
						screenGui.Name = "HUHU"
						screenGui.Parent = game.CoreGui
						screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
						frame.Name = "Main"
						frame.Parent = screenGui
						frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						frame.BorderSizePixel = 0
						frame.Position = _G.Configs.MainFrame.Position
						frame.Size = _G.Configs.MainFrame.Size
						print("Creating Theme")
						imageLabel.Name = "Theme"
						imageLabel.Parent = frame
						imageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						imageLabel.BackgroundTransparency = 1
						imageLabel.Position = UDim2.new(0, 0, 0, 0)
						imageLabel.Size = UDim2.new(1, 0, 1, 0)

						if getgenv().Theme.Custom.Enable then
							if isfile(tbl11.theme) then
								imageLabel.Image = v98(tbl11.theme)
								print("Encrypted")
							end
						else
							imageLabel.Image = fn27(tbl11.theme)
						end

						imageLabel.ScaleType = Enum.ScaleType.Stretch
						uiCorner.Parent = imageLabel
						imageLabel2.Name = "AnhGai"
						imageLabel2.Parent = frame
						imageLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						imageLabel2.BackgroundTransparency = 1
						imageLabel2.Position = properties.char_pos
						imageLabel2.Size = properties.char_size
						imageLabel2.ZIndex = 2

						if getgenv().Theme.Custom.Enable then
							if isfile(tbl11.char) then
								imageLabel2.Image = v98(tbl11.char)
							end
						else
							imageLabel2.Image = fn27(tbl11.char)
						end

						imageLabel2.ScaleType = Enum.ScaleType.Fit
						uiCorner2.Parent = frame
						print("Creating Title")
						textLabel.Name = "TitleBack"
						textLabel.Parent = frame
						textLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						textLabel.BackgroundTransparency = 1
						textLabel.Position = UDim2.new(0.0164007973, 3, 0.00847609062, 3)
						textLabel.Size = UDim2.new(0.567269087, 0, 0.150210083, 0)
						textLabel.Font = Enum.Font.GrenzeGotisch
						textLabel.Text = "NaNa Hub Auto Bounty"
						textLabel.TextColor3 = properties.titleback_color
						textLabel.TextScaled = true
						textLabel.TextSize = 65
						textLabel.TextWrapped = true
						frame2.Name = "List"
						frame2.Parent = frame
						frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						frame2.BackgroundTransparency = 1
						frame2.Position = UDim2.new(0.0208062418, 0, 0.182481751, 0)
						frame2.Size = UDim2.new(0.540962279, 0, 0.632603407, 0)
						uiGridLayout.Parent = frame2
						uiGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
						uiGridLayout.CellPadding = UDim2.new(0, 0, 0.109999999, 0)
						uiGridLayout.CellSize = UDim2.new(1, 0, 0.109999999, 0)
						print("Creating Button / Sticker")
						frame3.Name = "Buttons"
						frame3.Parent = frame
						frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						frame3.BackgroundTransparency = 1
						frame3.Position = UDim2.new(0.00910273101, 0, 0.861313701, 0)
						frame3.Size = UDim2.new(0.650195062, 0, 0.121654518, 0)
						frame3.ZIndex = 3
						uiListLayout.Parent = frame3
						uiListLayout.FillDirection = Enum.FillDirection.Horizontal
						uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
						uiListLayout.Padding = UDim.new(0, 10)
						imageLabel3.Name = "Sticker"
						imageLabel3.Parent = frame
						imageLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
						imageLabel3.BackgroundTransparency = 1
						imageLabel3.Position = UDim2.new(0.0081274379, 0, 0.0244480707, 0)
						imageLabel3.Size = UDim2.new(0.0702210665, 0, 0.131386861, 0)

						if getgenv().Theme.Custom.Enable then
							if isfile(tbl11.sticker) then
								imageLabel3.Image = v98(tbl11.sticker)
							end
						else
							imageLabel3.Image = fn27(tbl11.sticker)
						end

						imageLabel3.ScaleType = Enum.ScaleType.Fit

						local function fn28(arg, arg2)
							local imageButton = Instance.new("ImageButton")
							local textLabel2 = Instance.new("TextLabel")
							local v103 = UDim
							local uiCorner3 = Instance.new("UICorner")
							uiCorner3.CornerRadius = v103.new(1, 0)
							uiCorner3.Parent = imageButton
							imageButton.Name = "Button"
							imageButton.Parent = frame3
							imageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							imageButton.BackgroundTransparency = 1
							imageButton.Size = UDim2.new(0.319999993, 0, 1, 0)

							if getgenv().Theme.Custom.Enable then
								if isfile(tbl11.button) then
									imageButton.Image = arg2(tbl11.button)
								end
							else
								imageButton.Image = fn27(tbl11.button)
							end

							textLabel2.Name = "ButtonText"
							textLabel2.Parent = imageButton
							textLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							textLabel2.BackgroundTransparency = 1
							textLabel2.Position = UDim2.new(0, 0, 0.179999977, 0)
							textLabel2.Size = UDim2.new(1, 0, 0.720000029, 0)
							textLabel2.Font = Enum.Font.Bodoni
							textLabel2.Text = tostring(arg)
							textLabel2.TextColor3 = textLabel2.button_color
							textLabel2.TextScaled = true
							textLabel2.TextSize = 14
							textLabel2.TextStrokeColor3 = Color3.fromRGB(255, 221, 252)
							textLabel2.TextWrapped = true

							imageButton.MouseEnter:Connect(function()
								GetTween(textLabel2, 0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, { Position = UDim2.new(0, 0, 0.11, 0) }):Play()
							end)

							imageButton.MouseLeave:Connect(function()
								GetTween(textLabel2, 0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, { Position = UDim2.new(0, 0, 0.179999977, 0) }):Play()
							end)

							imageButton.MouseButton1Click:Connect(function()
								pcall(arg2)

								spawn(function()
									GetTween(textLabel2, 0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, { Position = UDim2.new(0, 0, 0.179999977, 0) }):Play()
									wait(0.1)
									GetTween(textLabel2, 0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, { Position = UDim2.new(0, 0, 0.11, 0) }):Play()
								end)
							end)
						end

						print("Current Stats")

						local function fn29(arg)
							local textLabel2 = Instance.new("TextLabel")
							textLabel2.Name = "ListText"
							textLabel2.Parent = frame2
							textLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
							textLabel2.BackgroundTransparency = 1
							textLabel2.BorderColor3 = Color3.fromRGB(117, 90, 185)
							textLabel2.BorderSizePixel = 2
							textLabel2.Size = UDim2.new(0, 200, 0, 50)
							textLabel2.Font = Enum.Font.Bodoni
							textLabel2.Text = tostring(arg)
							textLabel2.TextColor3 = properties.list_color
							textLabel2.TextScaled = true
							textLabel2.TextSize = 24
							textLabel2.TextStrokeColor3 = properties.liststroke_color
							textLabel2.TextStrokeTransparency = 0
							textLabel2.TextWrapped = true
							textLabel2.TextXAlignment = Enum.TextXAlignment.Left

							return { Update = function(arg2, arg3)
								local v103 = textLabel2
								local v104 = arg3
								v103.Text = tostring(v104)
							end }
						end

						local value2 = game:GetService("Players").LocalPlayer.leaderstats["Bounty/Honor"].Value
						current_bounty = fn29("Current Bounty: " .. tostring(value2) .. "$")
						bounty_earned = fn29("Bounty Earned: " .. tostring(TotalBounty) .. "$")
						local v103 = tostring
						totalbounty_earned = fn29("Total Bounty Earned: " .. v103(getallbounty()) .. "$")
						time_elapsed = fn29("Client Time Elapsed: " .. tostring(_G.ClientTimeElapsed))
						account_elapsed = fn29("Acount Time Elapsed: " .. tostring(_G.ClientTimeElapsed))

						local function fn30()
							fn28("Reset", function()
								_G.CurrentBounty = 0
								_G.BountyEarned = 0
								TotalBounty = 0
								LastBountyEarned = 0
								value2 = tonumber(localPlayer.leaderstats["Bounty/Honor"].Value) or value2
								TotalAllBounty = n_8
								v97()
								updatefunc()
							end)
						end

						print("Loaded Ui")

						local function fn31()
							local value3 = game:GetService("Players").LocalPlayer.leaderstats["Bounty/Honor"].Value
							TimeElapsed = StartTime + (OldTimeElapsed or 0)
							local n_9 = TimeElapsed % 60
							local n_10 = math.floor(TimeElapsed / 60 % 60)
							timees = string.format("%.0fh:%.0fm:%.0fs", math.floor(TimeElapsed / 3600), n_10, n_9)
							local distributedGameTime = game.Workspace.DistributedGameTime
							local n_11 = math.floor(distributedGameTime / 60 % 60)
							local str15 = string.format("%.0fh:%.0fm:%.0fs", math.floor(distributedGameTime / 3600), n_11, distributedGameTime % 60)
							current_bounty:Update("Current Bounty: " .. tostring(value3) .. "$")
							bounty_earned:Update("Bounty Earned: " .. tostring(TotalBounty) .. "$")
							time_elapsed:Update("Client Time Elapsed: " .. tostring(str15))
							account_elapsed:Update("Acount Time Elapsed: " .. tostring(timees))
							totalbounty_earned:Update("Total Bounty Earned: " .. tostring(TotalAllBounty) .. "$")
						end

						updatefunc = fn31
						spawn(fn30)
						RunService2.Heartbeat:Connect(updatefunc)
						print("Heartbeat connected")
					else
						local CoreGui = game:GetService("CoreGui")
						local RunService2 = game:GetService("RunService")
						local str10 = tostring("nana hub")
						local str11 = tostring("Auto Bounty")
						tostring("0")
						tostring("0$")
						getfenv().timees = tostring("__:__:__")

						local str14 = tostring([[God saw the light, that it was good:
and God divided the light from the darkness. 5And God called the light Day,
and the darkness he called Night. And there was evening and there was morning, one day.]])

						local screenGui = Instance.new("ScreenGui")
						screenGui.Parent = CoreGui
						screenGui.Name = "nana hubHubAutoBounty"
						local frame = Instance.new("Frame")
						frame.Parent = screenGui
						local frame2 = Instance.new("Frame")
						frame2.Parent = screenGui
						local textLabel = Instance.new("TextLabel")
						textLabel.Parent = frame2
						frame.Size = UDim2.new(2, 0, 2, 0)
						frame.Position = UDim2.new(-1, 0, -1, 0)
						frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
						frame.BackgroundTransparency = 0
						frame2.Size = UDim2.new(1, 0, 1, 0)
						frame2.Position = UDim2.new(0, 0, 0, 0)
						frame2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
						frame2.BackgroundTransparency = 1

						task.spawn(function()
							while task.wait(1) do
								frame.Visible = not not getgenv().Theme
								frame2.Visible = not not getgenv().Theme
							end
						end)

						textLabel.Size = UDim2.new(1, 0, 1, 0)
						textLabel.Position = UDim2.new(0, 0, 0, 0)
						textLabel.BackgroundColor3 = Color3.fromRGB(1, 1, 1)
						textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
						textLabel.BackgroundTransparency = 1
						textLabel.RichText = true
						textLabel.Font = Enum.Font.Gotham
						getallbounty()

						local function fn25()
							TimeElapsed = StartTime + OldTimeElapsed or 0
							TimeCheck = game.Workspace.DistributedGameTime
							local n_9 = TimeElapsed % 60
							local n_10 = math.floor(TimeElapsed / 60 % 60)
							timees = string.format("%.0fh:%.0fm:%.0fs", math.floor(TimeElapsed / 3600), n_10, n_9)
							local n_11 = TimeCheck % 60
							local n_12 = math.floor(TimeCheck / 60 % 60)
							str13 = string.format("%.0fh:%.0fm:%.0fs", math.floor(TimeCheck / 3600), n_12, n_11)
							textLabel.Text = "<font color=\"rgb(55, 155, 255)\"><font size=\"60\">" .. str10 .. " </font></font><font color=\"rgb(250, 10, 10)\"><font size=\"50\">" .. str11 .. "</font></font>\n<font size=\"40\"><font color=\"rgb(100,100,100)\">Bounty Earned: " .. TotalBounty .. "</font></font>\n<font size=\"40\"><font color=\"rgb(100,100,100)\">Total Bounty Earned: " .. TotalAllBounty .. "</font></font>\n<font size=\"40\"><font color=\"rgb(100,100,100)\">Time Elapsed: " .. timees .. "</font></font>\n<font size=\"40\"><font color=\"rgb(100,100,100)\">Client Time Elapsed: " .. str13 .. "</font></font>\n<font size=\"30\"><font color=\"rgb(100,100,100)\">" .. str14 .. "</font></font>"
						end

						RunService2.Heartbeat:Connect(fn25)
					end
				end
			end

			fn17 = function()
				return true
			end

			task.spawn(fn24)
		end

		fn18 = function(arg)
			return localPlayer.Character:FindFirstChild(arg) or localPlayer.Backpack:FindFirstChild(arg)
		end

		flag13 = nil
		local now = nil

		fn10 = function(arg)
			local str8 = ""
			local huge = math.huge

			if game:GetService("Workspace"):FindFirstChild("_WorldOrigin") and game:GetService("Workspace")._WorldOrigin:FindFirstChild("Locations") then
				local v95 = pairs

				for v98, v99 in v95(game:GetService("Workspace")._WorldOrigin.Locations:GetChildren()) do
					if v99:IsA("BasePart") or v99:IsA("Model") then
						local magnitude = (v99:GetPivot().Position - arg).Magnitude

						if magnitude < huge then
							huge = magnitude
							str8 = v99.Name
						end
					end
				end
			end

			return str8
		end

		fn19 = function(arg)
			local fn21 = arg or function()
				return true
			end

			if v85() and fn21() then
				return true
			end
		end

		task.spawn(function()
			while task.wait(5) do
				if flag13 and not now then
					now = tick()
				elseif flag13 and now then
					if tick() - now >= 300 then
						game.Players.LocalPlayer:Kick("Stupid hop")
					end
				end
			end
		end)

		fn20 = function(arg)
			local fn21 = arg or function()
				return true
			end

			local v95 = v85()
			local v96 = fn21
			if v95 and localPlayer.Character.Humanoid.Health <= localPlayer.Character.Humanoid.MaxHealth * 80 / 100 and v96() then
				return true
			end
		end

		local function fn21(arg, arg2, arg3)
			local flag14 = not arg3
			local n_8 = arg2
			local v95 = flag14
			local n_9 = arg

			if flag14 then
				v95 = flag13
			end

			if v95 then
				return
			end

			if not arg3 then
				pcall(function()
					if TotalBounty and TimeElapsed and LastBountyEarned and filetr then
						local json = nil
						local tbl8 = { Bounty = TotalBounty, Time = TimeElapsed, LastBounty = LastBountyEarned }

						local function fn22()
							json = HttpService:JSONEncode(tbl8)
						end

						json = nil

						if table.pack(pcall(fn22))[1] then
							writefile(filetr, json)
						end
					end
				end)
			end

			print("Hopping")
			sendnoti("Server Hopping")
			sendnoti("Waiting for not in combat")

			while true do
				local flag15 = tbl4.InCombat.Visible == true

				if flag15 and tbl4.InCombatBottom.Visible == true then
					pcall(function()
						v84(localPlayer.Character).CFrame = v84(localPlayer.Character).CFrame + Vector3.new(0, 1000, 0)
					end)

					task.wait()
					continue
				end

				break
			end

			sendnoti("Not in combat")
			flag13 = true
			n_9 = n_9 or 8
			n_8 = n_8 or 11
			local serverBrowser = game:GetService("ReplicatedStorage").__ServerBrowser
			local HttpService2 = nil

			local function fn22()
				local tbl8 = {}

				for n_10 = 1, 100 do
					local response = serverBrowser:InvokeServer(n_10)

					if response == nil then
						break
					else
						local insert = pairs

						for v98, v99 in insert(response) do
							local v100 = v98

							if v99.Count <= 11 and v99.Count >= 8 and v100 ~= game.JobId then
								insert = table.insert
								insert(tbl8, v100)
							end
						end
					end
				end

				pcall(function()
					local v96 = tbl8
					local jsonDecode = v96.JSONDecode

					for v99, v100 in pairs(jsonDecode(v96, game:HttpGet("https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100")).data) do
						if v100.id ~= game.JobId and v100.playing < v100.maxPlayers then
							table.insert(tbl8, v100.id)
						end
					end
				end)

				repeat
					task.wait(5)
					local n_11 = math.random(1, #tbl8)
					local v96 = sendnoti
					v96(string.format("Hopping to server: %*", tbl8[n_11]))
					serverBrowser:InvokeServer("teleport", tbl8[n_11])
					table.remove(tbl8, n_11)
				until #tbl8 <= 0
			end

			HttpService2 = game:GetService("HttpService")
			local v96 = table.pack(pcall(fn22))
			local v97 = v96[2]

			if not v96[1] then
				local v98 = sendnoti
				v98(string.format("Server hop error: %*", v97))
			end

			local wait_ = task.wait
			wait_(math.random(3, 15))
			return HopApi(n_9, n_8, true)
		end

		HopApi = fn21
	end

	local function fn21(arg, arg2, arg3)
		return HopApi(arg, arg2, arg3)
	end

	ServerHop = fn21

	TrueServerHop = function(...)
		local v95 = table.pack(select(1, ...))
		if flag13 then
			return
		end

		task.spawn(function()
			while task.wait() do
				pcall(function()
					v84(localPlayer.Character).CFrame = v84(localPlayer.Character).CFrame + Vector3.new(0, 1000, 0)
				end)
			end
		end)

		local v96 = HopApi
		v96(table.unpack(v95))
	end

	GetCurrentTool = function(arg, arg2)
		local v95 = pairs

		for v98, v99 in v95(localPlayer.Backpack:GetChildren()) do
			if v99:IsA("Tool") and v99.ToolTip == arg then
				local name = arg2 and v99.Name
				return name or v99
			end
		end

		local v99 = pairs

		for v102, v103 in v99(localPlayer.Character:GetChildren()) do
			if v103:IsA("Tool") and v103.ToolTip == arg then
				local name = arg2 and v103.Name
				return name or v103
			end
		end

		return false
	end

	local function fn22(arg)
		if not string.find(arg.Name, "Swing") and not string.find(arg.Name, "Melee") and not string.find(arg.Name, "SlimeString") and not string.find(arg.Name, "BodyVelocity") and not string.find(arg.Name, "BodyPosition") and not string.find(arg.Name, "BodyGyro") and not string.find(arg.Name, "TouchInterest") then
			return true
		end
		return false
	end

	CheckItem = fn18

	Equip = function(arg)
		local v95 = nil

		local function fn23()
			local v96 = localPlayer.Backpack:FindFirstChild(v95)
			if localPlayer.Character:FindFirstChild("Humanoid") and v96 then
				localPlayer.Character:FindFirstChild("Humanoid"):EquipTool(v96)
				return true
			end

			if localPlayer.Character:FindFirstChild(v95) then
				return true
			end
		end

		v95 = arg
		pcall(fn23)
	end

	CanUseGate = function()
		local commF = game:GetService("ReplicatedStorage").Remotes.CommF_
		return commF:InvokeServer("GetUnlockables").DefeatedIndraTrueForm
	end

	GetNearestEntrance = function(arg)
		local huge = math.huge
		local v95 = nil

		if Sea3 then
			for v98, v99 in pairs(tbl7) do
				local v100 = v98

				if (v99.Pos - arg).magnitude < huge then
					huge = (v99.Pos - arg).magnitude
					v95 = v100
				end
			end
		end

		return v95, tbl7[v95]
	end

	CheckNearestRequestIsland2 = function(arg)
		local v95 = nil
		local v96 = arg
		local huge = math.huge

		local v97, v98, v99 = pairs({
			["Castle on the sea"] = CFrame.new(-5075.5092773438, 314.51550292969, -3150.0224609375),
			Mansion = CFrame.new(-12548.998046875, 332.40396118164, -7603.1865234375),
			["Hydra Island"] = CFrame.new(5661.53027, 1013.38354, -334.961914),
			["Temple Of Time"] = CFrame.new(28286.35546875, 14895.301757813, 102.62469482422),
			["Green Tree"] = CFrame.new(3028.84082, 2281.20264, -7324.7832),
		})

		while true do
			local v100
			v99, v100 = v97(v98, v99)

			if v99 then
				local v101 = v99

				if v87(v96) < 500 or not checkcanentrance() then
					break
				else
					local v102 = v87(v96, v100)
					local flag14 = v102 < huge
					local v103 = v87(v96)

					if flag14 and v102 < v103 then
						v95 = v101
						huge = v102
					end
				end
			else
				break
			end
		end

		return v95
	end

	rqentrance = function(arg)
		if tween then
			tween:Cancel()
		end

		if arg ~= "Green Tree" then
			repeat
				CommF:InvokeServer("requestEntrance", Request_Places[arg].Position)
				wait(0.5)
			until v87(Request_Places[arg]) < 50

			game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(30, 50, 0)
		else
			if not workspace.NPCs:FindFirstChild("Mysterious Force") and not workspace.NPCs:FindFirstChild("Mysterious Force3") then
				repeat
					CommF:InvokeServer("requestEntrance", Request_Places["Temple Of Time"].Position)
					wait()
				until workspace.NPCs:FindFirstChild("Mysterious Force3")
			end

			if workspace.NPCs:FindFirstChild("Mysterious Force3") then
				game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(28610.1328, 14896.8477, 105.67765, -0.0388384573, 6.65092799e-08, -0.999245524, -1.15718697e-08, 1, 6.70092675e-08, 0.999245524, 1.41656757e-08, -0.0388384573)

				repeat
					CommF:InvokeServer("RaceV4Progress", "TeleportBack")
					wait()
				until workspace.NPCs:FindFirstChild("Mysterious Force")
			end
		end
	end

	CanAwakenDough = function()
		local commF = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_")
		local v95 = table.pack(commF:InvokeServer(unpack({ "RaidsNpc", "Check" })))[2]
		if type(v95) == "table" then
			return v95.Dough
		end
		return false
	end

	local fn23

	do
		local function fn24()
			local localPlayer2 = game:GetService("Players").LocalPlayer
			local v95 = pairs

			for v98, v99 in v95(localPlayer2.Backpack:GetChildren()) do
				if string.find(v99.Name, "Flower") then
					return true
				end
			end

			local tool = localPlayer2.Character:FindFirstChildOfClass("Tool")

			if tool then
				if string.find(tool.Name, "Flower") then
					return true
				end
			end

			return false
		end

		local function fn25(arg)
			local fn26 = arg or function()
				return true
			end

			local v95 = v85()
			local v96 = fn26
			if v95 and v96() and localPlayer.Character.Humanoid.Health <= localPlayer.Character.Humanoid.MaxHealth * 70 / 100 then
				return true
			end
		end

		CheckFlower = fn24

		fn23 = function(arg)
			if localPlayer.Team.Name == "Marines" and arg.Team.Name == "Marines" then
				return false
			end
			return true
		end

		GetNearSpawn = function(arg)
			local flag14

			while true do
				flag14 = not Alive()

				if flag14 then
					task.wait()
				else
					break
				end
			end

			local v95 = CheckItem("Hallow Essence")
			local v96 = v95

			if not v95 then
				local v98 = CheckItem("Fist of Darkness")
				local v99 = v98

				if not v98 then
					local v101 = CheckItem("God's Chalice")
					local v102 = v101

					if not v101 then
						local v104 = CheckItem("Sweet Chalice")
						local v105 = v104

						if not v104 then
							local flag15 = Sea3 and CheckItem("Red Key") and not CanAwakenDough()
							local v110 = flag15

							if not flag15 then
								local v116 = (Sea3 or Sea2) and CheckItem("Special Microchip")
								local v118 = v116

								if not v116 then
									local v121 = Sea2 and CheckFlower()
									local v122 = v121

									if not v121 then
										local v125 = Sea3 or Sea2
										local Microchip = v125

										if v125 then
											Microchip = CheckItem("Microchip")
										end

										v122 = Microchip
									end

									v118 = v122
								end

								v110 = v118
							end

							v105 = v110
						end

						v102 = v105
					end

					v99 = v102
				end

				v96 = v99
			end

			if v96 then
				return
			end
			CFrame.new(arg)

			if v84(localPlayer.Character) then
				if (v84(localPlayer.Character).Position - arg).magnitude < 1000 then
					return nil
				end
			end

			return arg
		end

		v90 = fn15

		local tbl8 = {
			Mink = fn17,
			Skypiea = fn20,
			Ghoul = fn14,
			Fishman = fn16,
			Cyborg = fn19,
			Human = fn25,
		}

		local function fn26(arg)
			local v95 = arg[1]
			local v96 = arg[2]

			pcall(function()
				if v85() and game.Players.LocalPlayer.Character.HumanoidRootPart:GetAttributes().PortaledToAnotherDimension then
					return
				end

				if v85() then
					if localPlayer.Character:FindFirstChild("Humanoid").Health < v95 then
						v86(true)
						RunningSafeMode = true

						pcall(function()
							if tween then
								tween:Cancel()
								tween = nil
							end

							local y = v84(localPlayer.Character).Position.Y
							localPlayer.Character.Humanoid:UnequipTools()
							game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v84(localPlayer.Character).Position.X, y + 2500, v84(localPlayer.Character).Position.Z)
							local character

							repeat
								task.wait(0.1)

								pcall(function()
									localPlayer.Character.Humanoid:UnequipTools()
								end)

								pcall(function()
									game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v84(localPlayer.Character).CFrame + Vector3.new(0, 2500, 0)
								end)

								character = localPlayer.Character
							until localPlayer.Character:FindFirstChild("Humanoid").Health > character:FindFirstChild("Humanoid").MaxHealth * v96 / 100

							v84(localPlayer.Character).CFrame = CFrame.new(v84(localPlayer.Character).Position.X, y, v84(localPlayer.Character).Position.Z)
						end)

						RunningSafeMode = false
					end
				end
			end)
		end

		local v95 = tbl8
		local now = tick()

		SmartAbilityUse = function(arg)
			if (v95[localPlayer.Data.Race.Value] and v95[localPlayer.Data.Race.Value]() or arg) and tick() - now > 0.5 then
				game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility")
			end
		end

		fn11 = function(arg)
			local v96 = v84(arg.Character)
			if not v96 then
				return false
			end
			local v97 = pairs

			for v100, v101 in v97(workspace._WorldOrigin.SafeZones:GetChildren()) do
				if (v96.Position - v101.Position).Magnitude < 350 then
					return true
				end
			end

			local v101, v102, v103 = ipairs({
				{ pos = Vector3.new(-11557.365, 56.352, -7601.207), radius = 60 },
				{ pos = Vector3.new(29523.4844, 15094.6836, -87.5899963), radius = 1000 },
				{ pos = Vector3.new(-22737.6, 5119.99, 2234.63), radius = 300 },
				{ pos = Vector3.new(-22709.6426, 5258.98584, 3886.63745), radius = 300 },
			})

			while true do
				local v104
				v103, v104 = v101(v102, v103)

				if v103 then
					if (v96.Position - v104.pos).Magnitude < v104.radius then
						return true
					end
				else
					break
				end
			end

			return false
		end

		v91 = fn26
	end

	local function fn24(arg)
		local flag14 = nil

		local function fn25()
			local ReplicatedStorage_ = game:GetService("ReplicatedStorage")
			local findFirstChild = ReplicatedStorage_.FindFirstChild
			local v95 = game:GetService("Players").LocalPlayer
			local ItemReplicationService = findFirstChild(ReplicatedStorage_, "ItemReplicationService") and require(ReplicatedStorage_.ItemReplicationService)
			local ItemConfig = ReplicatedStorage_:FindFirstChild("ItemConfig") and require(ReplicatedStorage_.ItemConfig)

			if ItemReplicationService and ItemConfig then
				local v98 = ItemReplicationService._UserCache and ItemReplicationService._UserCache[v95.UserId] or ItemReplicationService.UserCache and ItemReplicationService.UserCache[v95.UserId]

				if v98 then
					local items = v98:GetItems("Quantity")
					local flag15 = not items

					if flag15 then
						flag15 = v98:GetItems("Inventory")
						items = flag15
					end

					if items then
						for v101, v102 in pairs(items) do
							if (tonumber(v102.Value) or 1) > 0 then
								local v103 = ItemConfig.match(v102.ItemId)
								local v105 = v103:unwrap()

								if v105 and v105.Index then
									local v106 = tostring
									local v108 = v106(v105.Index.DebugLabel or v102.ItemId)
									if v108:gsub(" %[.-%]", "") == arg then
										flag14 = true
										return
									end
								end
							end
						end
					end
				end
			end
		end

		flag14 = false
		pcall(fn25)
		return flag14
	end

	checkinv = fn24

	checkcanentrance = function()
		return game.PlaceId ~= 7449423635 or checkinv("Valkyrie Helm")
	end

	local position = nil

	DoTween = function(arg, arg2)
		local flag14 = not arg
		local v95 = flag14
		local v96 = arg2

		if not flag14 then
			v95 = not v85() or RunningSafeMode
		end

		if v95 then
			return
		end
		local v97 = v84
		local v98 = v97(localPlayer.Character)
		local humanoid = localPlayer.Character and localPlayer.Character:FindFirstChildOfClass("Humanoid")
		if not v98 or not humanoid or humanoid.Health <= 0 then
			return
		end

		if v98:GetAttribute("PortaledToAnotherDimension") then
			return
		end

		if v94(arg.Position.X) or v94(arg.Position.Y) or v94(arg.Position.Z) then
			return
		end

		if CancelingTween then
			if tween then
				tween:Cancel()
				tween = nil
			end

			CancelingTween = false
			return
		end

		if tween and tween.PlaybackState == Enum.PlaybackState.Playing and position and (position - arg.Position).Magnitude < 3 then
			return
		end

		if tween then
			tween:Cancel()
			tween = nil
		end

		local magnitude = (v98.Position - arg.Position).Magnitude
		if magnitude < 0.5 then
			return
		end
		local v105 = getgenv().VapeHunterTweenSpeed(195)
		local tween_ = game:GetService("TweenService"):Create(v98, TweenInfo.new(magnitude / v105, Enum.EasingStyle.Linear), { CFrame = arg })
		tween = tween_
		position = arg.Position
		v86(true)
		Tweening = true

		if not Noclipping then
			Noclipping = RunService.Stepped:Connect(v93)
		end

		local connection = nil

		local function fn25()
			if connection then
				connection:Disconnect()
				connection = nil
			end

			if tween == tween_ then
				tween = nil
				position = nil
				Tweening = false

				if Noclipping then
					Noclipping:Disconnect()
					Noclipping = nil
				end

				v86(false)
			end
		end

		local v106 = nil

		local function fn26()
			tween_:Cancel()
			v106()
		end

		v106 = fn25
		connection = humanoid.Died:Connect(fn26)
		tween_.Completed:Once(v106)
		tween_:Play()

		if not v96 then
			tween_.Completed:Wait()
		end
	end

	UseRaceV4 = function()
		if getgenv().PlayerSetting and game.Players.LocalPlayer.Character:FindFirstChild("RaceEnergy") and game.Players.LocalPlayer.Character.RaceEnergy.Value >= 1 and not game.Players.LocalPlayer.Character.RaceTransformed.Value then
			local awakening = game:GetService("Players").LocalPlayer.Backpack:FindFirstChild("Awakening") or localPlayer.Character:FindFirstChild("Awakening")

			if awakening then
				awakening.RemoteFunction:InvokeServer(true)
			end
		end
	end

	tbl6 = {}
	local tbl8 = {}
	local tbl9 = {}

	fn12 = function(arg, time)
		if arg then
			if not table.find(tbl8, arg) then
				table.insert(tbl8, arg)
				tbl9[arg] = {}
				tbl9[arg].Start = tick()
				tbl9[arg].Time = time
			else
				tbl9[arg].Start = tick()
				tbl9[arg].Time = time
			end
		end
	end

	v92 = fn23

	fn13 = function(arg)
		if table.find(tbl6, arg) then
			return true
		end

		if table.find(tbl8, arg) then
			local start = tbl9[arg].Start
			return tick() - start <= tbl9[arg].Time
		end
	end
end

local v93, v94, v95, fn14, tbl7, v96, v99, v100
local fn15

do
	local v101, tbl8, tbl9, fn16, fn17, v102, fn18, fn19, fn20

	do
		do
			local function fn21(arg)
				if arg and not table.find(tbl6, arg) then
					table.insert(tbl6, arg)
				end
			end

			local v103 = fn13
			v93 = fn21
			v94 = fn12
			local v104 = fn11

			local function fn22(arg)
				if not arg then
					return false, "Cant Find Player"
				end

				if not arg.Team then
					v94(arg, 60)
					return false, "Cant Find Player Team"
				end

				if not arg:FindFirstChild("Data") then
					v94(arg, 60)
					return false, "Cant Find Player Data"
				end

				if table.find(v79.IgnoreFruitTarget, arg.Data.DevilFruit.Value) then
					v93(arg)
					return false, "Blacklist Player Fruit Selected"
				end

				if arg.Data.DevilFruit.Value == "Portal-Portal" then
					v93(arg)
					return false, "Blacklist Player Fruit Default"
				end

				if arg.Team.Name == "Neutral" then
					v94(arg, 60)
					return false, "Blacklist Player Team"
				end

				if not v92(arg) then
					v94(arg, 60)
					return false, "Blacklist Player Team 2"
				end
				return true
			end

			v95 = fn22
			v101 = fn10
			tbl8 = { "Melee", "Sword" }

			fn14 = function()
				while not v85() do
					task.wait(0.1)
				end

				pcall(function()
					if game.Players.LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
						AttackableCount = 0
						Magic = nil
					end
				end)

				local flag13 = false

				pcall(function()
					flag13 = game.Players.LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible
				end)

				if flag13 then
					return nil, 0
				end
				local huge = math.huge
				local v105 = nil
				local n_8 = 0
				getgenv().CurrentEnv = "MagicGetPlayer"
				fn9("----------------Debug Manager---------------")
				local v106 = pairs

				for v109, v110 in v106(game:GetService("Players"):GetPlayers()) do
					if v110 ~= localPlayer then
						if not v85(v110.Character) then
							fn9(v110, "Died")
							v93(v110)
						else
							local v111 = table.pack(v95(v110))
							local v112 = v111[2]

							if not v111[1] then
								fn9(v110, "No Valid Stats: ", v112)
							elseif math.abs(v110.Data.Level.Value - localPlayer.Data.Level.Value) >= 550 then
								fn9(v110, "Level Difference")
								v93(v110)
							elseif v104(v110) then
								fn9(v110, "Safe Zone")
								v94(v110, 20)
							elseif v103(v110) then
								fn9(v110, "Blacklisted")
							else
								local v113, v114, v115

								if v79.BlacklistIsland and #v79.BlacklistIsland > 0 then
									local v116 = v101(v84(v110.Character).Position)

									if table.find(v79.BlacklistIsland, v116) then
										fn9(v110, "Blacklist Island: " .. tostring(v116))
										v94(v110, 60)
									elseif v88(localPlayer.Character, v110.Character) >= 200000 then
										fn9(v110, "Too Far")
										v94(v110, 120)
									elseif v84(v110.Character).Position.Y >= 3000 then
										fn9(v110, "Too High")
										v94(v110, 60)
									elseif v110:GetAttribute("DangerLevel") >= 50 then
										fn9(v110, "Living Sea")
										v94(v110, 120)
									else
										v113 = v85()
										v114 = v113 and v84(v110.Character)

										if v114 then
											n_8 += 1
											v115 = v87(v110.Character, localPlayer.Character)

											if v115 < huge then
												v105 = v110
												huge = v115
											end
										end
									end
								elseif v88(localPlayer.Character, v110.Character) >= 200000 then
									fn9(v110, "Too Far")
									v94(v110, 120)
								elseif v84(v110.Character).Position.Y >= 3000 then
									fn9(v110, "Too High")
									v94(v110, 60)
								elseif v110:GetAttribute("DangerLevel") >= 50 then
									fn9(v110, "Living Sea")
									v94(v110, 120)
								else
									v113 = v85()
									v114 = v113 and v84(v110.Character)

									if v114 then
										n_8 += 1
										v115 = v87(v110.Character, localPlayer.Character)

										if v115 < huge then
											v105 = v110
											huge = v115
										end
									end
								end
							end
						end
					end
				end

				fn9("----------------Debug Manager---------------")
				getgenv().CurrentEnv = nil
				return v105, n_8
			end
		end

		local fn21, fn22

		do
			tbl9 = {
				Melee = { "Z", "X", "C" },
				["Blox Fruit"] = { "Z", "X", "C", "V", "F" },
				Sword = { "Z", "X" },
				Gun = { "Z", "X" },
			}

			fn21 = function(...)
				local v103 = ...
				select(3, ...)
				return playerSetting[v103]
			end

			fn16 = function(arg, arg2)
				local flag13 = true

				for v105, v106 in pairs(tbl9[arg2]) do
					if NotCooldown(v106, arg) then
						flag13 = false
					end
				end

				return flag13
			end

			fn22 = function(...)
				local v103 = v80
				local v104 = ...
				select(3, ...)
				return v103[v104]
			end

			tbl7 = { CanUseSkill = false, Method = "Normal" }

			local function fn23(arg)
				local v103 = pairs

				for v106, v107 in v103(localPlayer.Backpack:GetChildren()) do
					if v107:IsA("Tool") and v107.ToolTip == arg then
						return v107
					end
				end

				local v107 = pairs

				for v111, v112 in v107(localPlayer.Character and localPlayer.Character:GetChildren() or {}) do
					if v112:IsA("Tool") and v112.ToolTip == arg then
						return v112
					end
				end
			end

			v96 = fn23
		end

		UDim2.new(0, 0, 1, -1)

		local function fn23(arg, arg2)
			local v103 = nil

			local function fn24()
				return localPlayer.PlayerGui.Main.Skills[v103][arg].Cooldown
			end

			v103 = arg2
			local v104 = table.pack(pcall(fn24))
			local v105 = v104[2]
			if not v104[1] or not v105 then
				return false
			end
			local size = v105.Size
			return size.X.Scale <= 0.01 and size.Y.Scale >= 0.99
		end

		fn17 = function()
			return tbl7.Method == "Spam" or tbl7.Method == "SpamAll"
		end

		local function fn24(arg, arg2, arg3)
			local now = tick()

			while task.wait(0.1) do
				if not (tick() - now >= arg) then
					if arg2(arg3) then
						continue
					end
				end

				break
			end
		end

		local function fn25(...)
			local v103 = ...
			select(3, ...)
			return (getgenv().PlayerSetting or {})[v103]
		end

		NotCooldown = fn23
		v102 = fn24

		fn18 = function()
			if not tbl7.CanUseSkill then
				return
			end
			local currentTarget = getgenv().CurrentTarget
			if not currentTarget then
				return
			end

			if not v85() then
				return
			end

			if not v85(currentTarget.Character) then
				return
			end
			return v87(currentTarget.Character, localPlayer.Character) <= 100
		end

		fn19 = function(pressing, arg)
			tick()
			StarterGui:SetCore("SendNotification", { Title = "nana hub", Text = "Pressing: " .. pressing, Duration = 0.5 })
			VirtualInputManager_:SendKeyEvent(true, pressing, false, game)
			task.wait()

			if arg then
				v102(arg, fn18)
			else
				local wait_ = task.wait
				wait_(math.random(0, 0.2))
			end

			StarterGui:SetCore("SendNotification", { Title = "nana hub", Text = "Pressed: " .. pressing, Duration = 0.5 })
			VirtualInputManager_:SendKeyEvent(false, pressing, false, game)
		end

		fn20 = function(arg)
			local v103 = not tbl7.ForceMelee and fn18() and v85() and localPlayer.Character:FindFirstChildOfClass("Tool") and localPlayer.Character:FindFirstChildOfClass("Tool").ToolTip == arg
			return v103
		end

		v99 = fn21
	end

	do
		local v103

		do
			v103 = fn19
			local v104 = nil

			local function fn21(...)
				local value = select(2, ...)
				local v105 = ...
				local v106 = table.pack(select(3, ...))
				if value == "Equip" then
					local enable = tbl7.Method == "SpamAll" or v81[v105] and v81[v105].Enable
					return enable
				end

				if value == "Hold" then
					local v108 = v106[1]
					local n_9 = v104() and 0 or v81[v105] and v81[v105].Skills and v81[v105].Skills[v108] and v81[v105].Skills[v108].HoldTime or 0
					return n_9
				end

				if value == "NoPredict" then
					local v107 = v106[1]
					local v108 = v81[v105]
					local v109 = v108
					local v110 = v107

					if v108 then
						v109 = v81[v105].Skills and v81[v105].Skills[v110] and v81[v105].Skills[v110].NoPredict
					end

					return v109
				end

				if value == "Next" then
					local switchNextWeaponIfCooldown = v104() or v81[v105] and v81[v105].SwitchNextWeaponIfCooldown
					return switchNextWeaponIfCooldown
				end

				if value == "NextWeapon" then
					return v81[v105] and v81[v105].Delay or 0
				end
			end

			v104 = fn17
			v100 = fn21
		end

		local function fn21(arg, arg2)
			if tick() - arg2 <= v100(arg, "NextWeapon") then
				return true
			end
			return false
		end

		local v104 = fn20
		local v105 = fn16

		spawn(function()
			while task.wait(0.1) do
				if fn18() then
					local forceMelee = tbl7.ForceMelee
					local v106

					if forceMelee then
						local Melee = v96("Melee")

						if Melee then
							pcall(Equip, Melee.Name)
							task.wait(0.15)
							getgenv().CurrentSkillWeapon = "Melee"
							local v107 = nil
							local melee = tbl9.Melee
							local v108 = nil

							while true do
								local v109
								v107, v109 = melee(v108, v107)

								if v107 then
									local v110 = v109

									if NotCooldown(v110, Melee.Name) then
										local Melee2 = nil

										local function fn22()
											Melee2 = v100("Melee", "Hold", v110)
										end

										Melee2 = nil
										pcall(fn22)
										getgenv().CurrentSkillName = v110
										v103(v110, Melee2, Melee.Name)

										if tbl7.Method == "Normal" then
											local v111 = v102
											local wait_ = task.wait
											v111(wait_(math.random(0.1, 0.3)), fn18, "Melee")
										end

										getgenv().CurrentSkillName = nil
									end

									v106 = wait
									v106(0.3)
								else
									break
								end
							end

							getgenv().CurrentSkillWeapon = nil
						end
					else
						local n_8 = #tbl8

						for n_9 = 1, n_8 do
							v106 = tbl8
							local v107 = v106[n_9]
							local v108 = v96(v107)

							if v108 and v100(v107, "Equip") then
								sendnoti("Equipped: " .. v108.Name)
								pcall(Equip, v108.Name)
								task.wait(0.15)
								local now = tick()
								sendnoti("Starting SKill Controller")
								getgenv().CurrentSkillWeapon = v107

								while fn21(v107, now) do
									if v105(v108.Name, v107) and v100(v107, "Next") then
										print("cant use skill")
										break
									else
										local v112 = table.pack(pairs(tbl9[v107]))
										local v113 = v112[2]
										local v114 = v112[3]
										local v115 = v112[1]

										while true do
											local v116
											v114, v116 = v115(v113, v114)

											if v114 then
												local v117 = v116

												if tbl7.ForceMelee then
													break
												else
													local v118 = forceMelee
													local minWaitDmg = getgenv().MinWaitDmg
													local flag14 = minWaitDmg

													if minWaitDmg then
														local n_10 = tick() - getgenv().MinWaitDmg
														local tbl10 = v99("LowHealthTargetCondition") or {}
														flag14 = n_10 <= (tbl10.WaitTime or 1.5) and tbl7.Method == "Normal"
													end

													local v119 = v118

													if flag14 then
														print(tick() - getgenv().MinWaitDmg)
														sendnoti("Wait Dmg", 1.5)
														print("[SKill Controller] Wait Damage")
														local v121 = v102
														local LowHealthTargetCondition = v99("LowHealthTargetCondition") or {}
														v121(LowHealthTargetCondition.WaitTime or 1.5, v104, v107)
													end

													print(v117, v108.Name)
													local v120 = v119
													local v121 = v104(v107) and NotCooldown(v117, v108.Name)
													forceMelee = v120

													if v121 then
														local hold = nil

														pcall(function()
															hold = v100(v107, "Hold", v117)
														end)

														getgenv().CurrentSkillName = v117
														v103(v117, hold, v108.Name)

														if tbl7.Method == "Normal" then
															v102(0.3, v104, v107)
														end

														getgenv().CurrentSkillName = nil
													end

													v112 = wait
													v112(0.3)
												end
											else
												break
											end
										end

										task.wait()
									end
								end

								getgenv().CurrentSkillWeapon = nil
							end
						end
					end
				end
			end
		end)
	end

	local function fn21(arg)
		local v103 = pairs

		for v106, v107 in v103(game:GetService("Workspace"):GetChildren()) do
			if v107.Name == "tempsafezone" then
				local position = arg.Position
				if v88(v107:GetPivot().Position, position) <= 5 then
					return true
				end
			end
		end
	end

	fn15 = function(arg, arg2, arg3)
		getgenv().CurrentEnv = "Mushroom"
		if v85() and game.Players.LocalPlayer.Character.HumanoidRootPart:GetAttributes().PortaledToAnotherDimension then
			sendnoti("Escape First", 2)
			return true
		end

		if not v85() then
			return false
		end

		if not (arg and arg.Character and v85(arg.Character)) then
			fn9("Not Alive Enemy")
			v94(arg, 120)
			return false
		end

		local v105 = fn21

		if v105(v84(arg.Character):GetPivot()) then
			fn9("Temp Safe Zone")
			v94(arg, 120)
			return false
		end

		if v79.BlacklistIsland and #v79.BlacklistIsland > 0 then
			local v106 = v101(v84(arg.Character).Position)

			if table.find(v79.BlacklistIsland, v106) then
				fn9("Blacklist Island: " .. tostring(v106))
				v94(arg, 120)
				return false
			end
		end

		if v84(arg.Character).Position.Y >= 3000 then
			fn9("Heaven")
			v93(arg)
			return false
		end

		if not arg2 then
			return false
		end

		if tick() - arg2 >= 120 then
			fn9("Out of time")
			return false
		end

		if v88(arg.Character) >= 20000 then
			local v106 = fn9
			local v107 = tostring
			local str6 = "LP: " .. v107(v88(vector, localPlayer.Character))
			local v108 = tostring
			v106("Far", str6, "Target: " .. v108(v88(vector, arg.Character)))
			v93(arg)
			return false
		end

		if arg3 then
			if tick() - arg3 >= 13 and not arg.Character:GetAttribute("InCombat") then
				fn9("Not In Combat V2")
				v93(arg)
				return false
			end

			if tick() - arg3 >= 20 and tbl4.InCombat.Visible == false then
				fn9("Not In Combat")
				v93(arg)
				return false
			end

			if tick() - arg3 >= 25 and arg.Character.Humanoid.Health >= arg.Character.Humanoid.MaxHealth * 80 / 100 then
				fn9("High Health")
				v94(arg, 120)
				return false
			end
		end

		getgenv().CurrentEnv = nil
		return true
	end

	RunService.RenderStepped:Connect(function()
		if not batken then
			batken = true
			game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("Ken", true)
			wait(3)
			batken = false
		end
	end)

	local now = tick()
	local tbl10 = {}

	RunService.RenderStepped:Connect(function()
		pcall(function()
			if game.Players.LocalPlayer.Character.HumanoidRootPart:GetAttributes().PortaledToAnotherDimension then
				v84(localPlayer.Character).Size = Vector3.new(2, 2, 1)
			else
				v84(localPlayer.Character).Size = Vector3.new(2, 1, 2)
			end
		end)

		pcall(function()
			localPlayer.Character.Humanoid.Sit = false
		end)

		pcall(function()
			if tick() - now >= 5 then
				now = tick()
				v86(false)
				task.wait(0.5)
			else
				v86(true)
			end

			if localPlayer.Character ~= nil then
				local v103 = pairs

				for v106, v107 in v103(localPlayer.Character:GetDescendants()) do
					if v107:IsA("BasePart") then
						if not game.Players.LocalPlayer.Character.HumanoidRootPart:GetAttributes().PortaledToAnotherDimension then
							if v107.CanCollide == true and v107.Name ~= floatName then
								tbl10[v107] = true
								v107.CanCollide = false
							end
						elseif tbl10[v107] then
							v107.CanCollide = true
						end
					end
				end
			end
		end)

		pcall(function()
			if not localPlayer.Character:FindFirstChild("HasBuso") then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Buso")
			end
		end)

		task.wait(0.1)
	end)

	local function fn22()
		pcall(function()
			if v85() then
				VirtualUser:CaptureController()
				local v103 = game
				VirtualUser:ClickButton1(Vector2.new(851, 158), v103:GetService("Workspace").Camera.CFrame)
			end
		end)
	end
end

do
	local localPlayer2 = game:GetService("Players").LocalPlayer

	do
		local function fn17(arg)
			local tbl8 = {}
			local v104 = arg
			local children = workspace.Characters:GetChildren()
			local n_8 = #children

			for n_9 = 1, n_8 do
				local v105 = children[n_9]

				if v105 ~= game.Players.LocalPlayer.Character then
					local v106 = v105:FindFirstChildOfClass("Humanoid")

					if v106 and v106.RootPart and v106.Health > 0 and game.Players.LocalPlayer:DistanceFromCharacter(v106.RootPart.Position) < v104 + 55 then
						table.insert(tbl8, v106.RootPart)
					end
				end
			end

			return tbl8
		end

		getHits = fn17
	end

	tick()
	print("Attack No CD")

	do
		local animation = Instance.new("Animation")

		local function fn17()
			if animation then
				return animation
			end
			animation = Instance.new("Animation")
			return animation
		end
	end

	local function fn17()
		local tbl8 = {}
		local children = workspace.Characters:GetChildren()
		local n_8 = #children

		for n_9 = 1, n_8 do
			local v104 = children[n_9]

			if v104 ~= game.Players.LocalPlayer.Character then
				local v105 = v104:FindFirstChildOfClass("Humanoid")

				if v105 and v105.RootPart and v105.Health > 0 and game.Players.LocalPlayer:DistanceFromCharacter(v105.RootPart.Position) < 120 then
					if getgenv().CurrentTarget and getgenv().CurrentTarget.Character == v104 then
						table.insert(tbl8, 1, { v104, v104.HumanoidRootPart })
					else
						table.insert(tbl8, { v104, v104.HumanoidRootPart })
					end
				end
			end
		end

		return tbl8
	end

	FastAttack = loadstring([[        local env=getgenv()
        local token={}
        env.VapeLegacyAttackWorker=token
        local player=game:GetService("Players").LocalPlayer
        local net=game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("Net")
        local attack=net:WaitForChild("RE/RegisterAttack")
        local hit=net:WaitForChild("RE/RegisterHit")
        local pulseUntil=0
        env.Attack=function()
            if env.VapeLegacyAttackWorker==token then pulseUntil=os.clock()+0.35 end
        end
        task.spawn(function()
            while env.VapeLegacyAttackWorker==token do
                task.wait(0.15)
                local ok,err=pcall(function()
                    if os.clock()>pulseUntil or env.Get6V3PvPActive then return end
                    -- A shared lease prevents attack workers from different hubs firing together.
                    local now=os.clock()
                    if now<(env.VapeNextAttackPacket or 0) then return end
                    local char=player.Character
                    local root=char and char:FindFirstChild("HumanoidRootPart")
                    local health=char and char:FindFirstChildOfClass("Humanoid")
                    if not root or not health or health.Health<=0 or not char:FindFirstChildOfClass("Tool") then return end
                    local list={}
                    for _,folderName in ipairs({"Enemies", "Characters"}) do
                        local folder=workspace:FindFirstChild(folderName)
                        if folder then
                            for _,model in ipairs(folder:GetChildren()) do
                                local hum=model:FindFirstChildOfClass("Humanoid")
                                local part=model:FindFirstChild("HumanoidRootPart")
                                if model~=char and hum and hum.Health>0 and part and (part.Position-root.Position).Magnitude<=65 then
                                    list[#list+1]={model,part}
                                    if #list>=3 then break end
                                end
                            end
                        end
                        if #list>=3 then break end
                    end
                    if #list==0 then return end
                    env.VapeNextAttackPacket=now+0.15
                    attack:FireServer(0)
                    hit:FireServer(list[1][1]:FindFirstChild("Head") or list[1][2],list,nil,"078da341")
                end)
                if not ok then token.Error=tostring(err) end
            end
        end)
    ]])

	FastAttack()

	if v98("FastAttack") then
		task.spawn(function()
			while wait(0.2) do
				getgenv().Attack()
			end
		end)
	end

	loadstring([[

local mt = getrawmetatable(game)
local oldNamecall = mt.__namecall

setreadonly(mt, false)

mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    local args = {...}

    if method == "FireServer" then
        if self.ClassName == "RemoteEvent" then
            local HookPosition = getgenv().SilentAimPlayer
            if HookPosition and typeof(HookPosition) == "Vector3" then
                for i, v in ipairs(args) do
                    if typeof(v) == "Vector3" then
                        args[i] = HookPosition
                    end
                end
            end
        end
    end

    if method == "InvokeServer" then
        if self.ClassName == "RemoteFunction" then
            local HookPosition = getgenv().SilentAimPlayer
            if HookPosition and typeof(HookPosition) == "Vector3" then
                for i, v in ipairs(args) do
                    if typeof(v) == "Vector3" then
                        args[i] = HookPosition
                    end
                end
            end
        end
    end

    return oldNamecall(self, unpack(args))
end)

setreadonly(mt, true)
]])()

	local function fn18()
		if v85() and game.Players.LocalPlayer.Character.HumanoidRootPart:GetAttributes().PortaledToAnotherDimension then
			task.wait(0.5)
			sendnoti("Attemping To Escape", 2)
			local v104 = pairs

			for v107, v108 in v104(game:GetService("Workspace")._WorldOrigin:GetChildren()) do
				if v108.Name == "VArenaDimension" and v108:FindFirstChild("PortalEye") then
					sendnoti("Found Portal, Escaping", 2)
					local v109 = print
					local character = localPlayer.Character
					v109(v88(v108:FindFirstChild("PortalEye"), character))
					local character2 = localPlayer.Character

					if v88(v108:FindFirstChild("PortalEye"), character2) <= 1500 then
						localPlayer.Character.HumanoidRootPart.CFrame = v108:FindFirstChild("PortalEye").CFrame + Vector3.new(0, 7, 0)
						VirtualInputManager_:SendKeyEvent(true, "Space", false, game)
						task.wait()
						VirtualInputManager_:SendKeyEvent(false, "Space", false, game)
					end
				end
			end
		end
	end

	v101 = nil
	print("Starting")

	pcall(function()
		game:GetService("Workspace").Map["WaterBase-Plane"].Size = Vector3.new(1000, 113, 1000)
	end)

	local position = nil
	local now = tick()

	CalculateLast = function(arg)
		if not position then
			return Vector3.new(0, 0, 0)
		end

		if not arg then
			return Vector3.new(0, 0, 0)
		end
		return arg - position
	end

	PredictTween = function(arg)
		if not arg then
			return Vector3.new(0, 0, 0)
		end
		local v104 = CalculateLast(arg.Character.Head.Position)

		if tick() - now >= 0.5 then
			now = tick()
			position = arg.Character.Head.Position
		end

		return v104
	end

	task.spawn(function()
		while task.wait(1) do
			pcall(function()
				v78()
				local v104 = pairs

				for v107, v108 in v104(game.CoreGui:GetChildren()) do
					if v108:FindFirstChild("PropertiesFrame") then
						if v108:FindFirstChild("ExplorerPanel") then
							if v108:FindFirstChild("SideMenu") then
								task.spawn(function()
									while true do
									end
								end)

								game:Shutdown()
							end
						end
					end
				end
			end)
		end
	end)

	local folder = Instance.new("Folder")
	folder.Parent = game:GetService("ReplicatedStorage")
	folder.Name = "StoredMap"
	local folder2 = Instance.new("Folder")
	folder2.Parent = game:GetService("ReplicatedStorage")
	folder2.Name = "StoredStone"

	local function fn19()
		repeat
			local wait_ = task.wait
			wait_(0.1)
		until tbl4.InCombat.Visible == false or v97("IgnoreInCombat") and tbl4.InCombat.Visible == true and tbl4.InCombatBottom.Visible == false
	end

	fn16 = function()
		local v104 = v99
		local LowHealthPlayerCondition = v104("LowHealthPlayerCondition")

		if LowHealthPlayerCondition and LowHealthPlayerCondition.Enable then
			local health = LowHealthPlayerCondition.Health
			local v105 = v85()
			local n_8 = health or 70
			local flag13 = v105

			if v105 then
				local character = localPlayer.Character
				flag13 = localPlayer.Character:FindFirstChild("Humanoid").Health <= character:FindFirstChild("Humanoid").MaxHealth * n_8 / 100
			end

			if flag13 then
				return LowHealthPlayerCondition.Method
			end
		end

		return false
	end

	local function fn20()
		local v104 = v99
		local LowHealthTargetCondition = v104("LowHealthTargetCondition")

		if LowHealthTargetCondition and LowHealthTargetCondition.Enable then
			local health = LowHealthTargetCondition.Health or 30
			if getgenv().CurrentTarget and v85(getgenv().CurrentTarget.Character) and getgenv().CurrentTarget.Character.Humanoid.Health >= getgenv().CurrentTarget.Character.Humanoid.MaxHealth * health / 100 then
				return LowHealthTargetCondition.Method
			end
		end

		return false
	end

	v102 = fn20
	v103 = fn18

	if v97("IgnoreFriend") then
		local v104

		do
			local v105 = pairs
			v104 = table.pack(v105(Players:GetPlayers()))
		end

		local v105 = v104[2]
		local v106 = v104[1]
		local v107 = v104[3]

		while true do
			local v108
			v107, v108 = v106(v105, v107)

			if v107 then
				local v109 = v108

				local function fn21()
					if v109:IsFriendsWith(Players.LocalPlayer.UserId) then
						ForceStop = true
						v84(localPlayer.Character).CFrame = v84(localPlayer.Character).CFrame * CFrame.new(0, 10000, 0)
						fn19()
						Notify({ Text = "Server Hopping", Type2 = "Paimon", Delay = 5 })
						TrueServerHop()
					end
				end

				pcall(fn21)
			else
				break
			end
		end

		Players.PlayerAdded:Connect(function(player_)
			pcall(function()
				if player_:IsFriendsWith(Players.LocalPlayer.UserId) then
					ForceStop = true
					v84(localPlayer.Character).CFrame = v84(localPlayer.Character).CFrame * CFrame.new(0, 10000, 0)
					fn19()
					TrueServerHop()
				end
			end)
		end)
	end
end

getgenv().IsServerVip = nil

spawn(function()
	local flag13 = false

	while not flag13 and task.wait(1) do
		local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PlayerHunter", "Progress")

		if response == "Sorry, you must join a public server for PvP tasks." then
			getgenv().IsServerVip = true
			flag13 = true
		end

		if tonumber(response) then
			getgenv().IsServerVip = false
			flag13 = true
		end
	end
end)

spawn(function()
	local tbl8 = {}
	local n_8 = 9
	getfenv().Encryptor = tbl8
	local tbl9 = {}

	for n_10 = 0, n_8 do
		tbl9[n_10] = tostring(n_10)
	end

	tbl9[10] = "A"
	tbl9[11] = "B"
	tbl9[12] = "C"
	tbl9[13] = "D"
	tbl9[14] = "E"
	tbl9[15] = "F"
	local tbl10 = {}
	local n_15 = 9

	for n_17 = 0, n_15 do
		tbl10[tostring(n_17)] = n_17
	end

	tbl10.A = 10
	tbl10.B = 11
	tbl10.C = 12
	tbl10.D = 13
	tbl10.E = 14
	tbl10.F = 15

	Encryptor.decToHex = function(arg)
		local str12 = ""

		while arg > 0 do
			str12 = tbl9[arg % 16] .. str12
			arg = math.floor(arg / 16)
		end

		return str12
	end

	Encryptor.hexToDec = function(arg)
		local n_18 = 0
		local v104 = string.len(arg)
		local v105 = v104

		for n_19 = 1, v105 do
			n_18 += tbl10[string.sub(arg, n_19, n_19)] * 16 ^ (v104 - n_19)
		end

		return n_18
	end

	local function getUTF8Table()
		local tbl11 = {}
		local n_18 = 1

		repeat
			table.insert(tbl11, { utf8.char(n_18), n_18 })
			wait()
			n_18 += 1
		until n_18 == 127

		return tbl11
	end

	Encryptor.GetUTF8Table = getUTF8Table

	local function getUTF8Number(arg)
		local uTF8Table = Encryptor.UTF8Table

		if string.len(arg) > 1 then
			warn("The input cannot be higher than one character")
		elseif string.len(arg) < 1 then
			warn("The input cannot be lower than one character")
		else
			local v104, v105, v106 = pairs(uTF8Table)
			local v107

			while true do
				v106, v107 = v104(v105, v106)

				if v106 then
					if arg == v107[1] then
						break
					end
				else
					return
				end
			end

			return v107[2]
		end
	end

	Encryptor.UTF8Table = Encryptor.GetUTF8Table()
	Encryptor.GetUTF8Number = getUTF8Number

	local function encrypt_(arg, arg2)
		local n_18 = 0
		local str13 = ""
		local tbl11 = {}
		local v104 = string.len(arg)

		for n_19 = 1, v104 do
			local insert = table.insert
			local getUTF8Number2 = Encryptor.GetUTF8Number
			local v105 = table.pack(getUTF8Number2(string.sub(arg, n_19, n_19)))
			insert(tbl11, v105)
		end

		local v105 = string.len(arg2)

		for n_20 = 1, v105 do
			local getUTF8Number2 = Encryptor.GetUTF8Number
			n_18 += getUTF8Number2(string.sub(arg2, n_20, n_20))
		end

		for v108, v109 in pairs(tbl11) do
			if v108 == 1 then
				str13 ..= Encryptor.decToHex(v109[1] * n_18)
			else
				str13 ..= "-" .. Encryptor.decToHex(v109[1] * n_18)
			end
		end

		return str13
	end

	Encryptor.Encrypt = encrypt_

	local function decrypt_(arg, arg2)
		local n_18 = 0
		local tbl11 = {}
		local uTF8Table = Encryptor.UTF8Table
		local v104 = string.split(arg, "-")
		local str13 = ""
		local v105 = string.len(arg2)

		for n_19 = 1, v105 do
			local getUTF8Number2 = Encryptor.GetUTF8Number
			n_18 += getUTF8Number2(string.sub(arg2, n_19, n_19))
		end

		for v108, v109 in pairs(v104) do
			local v110 = v108

			if v104[v110] ~= "" then
				table.insert(tbl11, { Encryptor.hexToDec(v104[v110]) / n_18 })
			end
		end

		for v111, v112 in pairs(tbl11) do
			for v115, v116 in pairs(uTF8Table) do
				if v112[1] == v116[2] then
					str13 ..= v116[1]
				end
			end
		end

		return str13
	end

	Encryptor.Decrypt = decrypt_
	local n_18 = 2345242
	local n_19 = 3223
	local tbl11 = nil

	local function fn17(arg)
		if not tbl11 then
			tbl11 = {}

			for n_21 = 0, 127 do
				local v104 = n_21
				local n_22 = -1

				repeat
					n_22 += 2
				until n_22 * (2 * v104 + 1) % 256 == 1

				tbl11[v104] = n_22
			end
		end

		local n_20 = n_18
		local n_21 = nil

		local function fn18(arg2)
			local n_22 = n_20 % 274877906944
			local n_23 = (n_20 - n_22) / 274877906944
			local n_24 = n_23 % 128
			local v104 = arg2:byte()
			local n_25 = (v104 * tbl11[n_24] - (n_23 - n_24) / 128) % 256
			n_20 = n_22 * n_21 + n_23 + n_25 + v104
			return ("%02x"):format(n_25)
		end

		n_21 = 16384 + n_19
		return arg:gsub(".", fn18)
	end

	getfenv().encode = fn17

	getfenv().decode = function(arg)
		local n_20 = n_18
		local n_21 = 16384 + n_19

		return arg:gsub("%x%x", function(arg2)
			local n_22 = n_20 % 274877906944
			local n_23 = (n_20 - n_22) / 274877906944
			local n_24 = n_23 % 128
			local num = tonumber(arg2, 16)
			local n_25 = (num + (n_23 - n_24) / 128) * (2 * n_24 + 1) % 256
			n_20 = n_22 * n_21 + n_23 + num + n_25
			return string.char(n_25)
		end)
	end

	wait(5)
	local flag15 = debug.info or info or false

	local tbl12 = {
		["0x00"] = "Access Url",
		["0x01"] = "Dif Function",
		["0x02"] = "Constant",
		["0x03"] = "Source",
		["0x04"] = "Pairs",
		["0x05"] = "Fail",
		["0x06"] = "Too Long",
		["0x07"] = "No Headers",
		["0x08"] = "No Requests Found",
	}

	local v111 = getgenv().pairs or pairs
	local v114 = type(getgenv().table) == "table" and getgenv().table or table
	local v117 = v114 and v114.foreach

	if not http_request then
		if not request then
			if not (http and http.request) then
				local httpGet = game.HttpGet or httpget
			end
		end
	end

	local flag16 = type(v114) == "table"

	if flag16 and type(v117) == "function" then
		pcall(function()
			setreadonly(v114, false)

			local function fn18(arg, arg2)
				if checkcaller() then
					if getmetatable(arg) then
						if getmetatable(arg).__pairs then
							for v124, v125 in getmetatable(arg).__pairs(arg) do
								arg2(v124, v125)
							end
						end
					end
				end

				if typeof(arg) == "table" and typeof(arg2) == "function" then
					return v117(arg, arg2)
				end
			end

			v114.foreach = fn18
			setreadonly(v114, true)
		end)
	end

	local function pairs_2(arg)
		if checkcaller() then
			if getmetatable(arg) then
				if getmetatable(arg).__pairs then
					return getmetatable(arg).__pairs(arg)
				end
			end
		end

		if typeof(arg) == "table" then
			return v111(arg)
		end
	end

	getgenv().pairs = pairs_2
	local v122 = nil

	local function fn18(arg, arg2)
		local v123 = next
		local v124 = nil
		local v125 = arg
		local v126 = arg2

		while true do
			local v127
			v124, v127 = v123(v125, v124)

			if v124 then
				if v127 == v126 then
					return true
				end
			else
				break
			end
		end

		return false
	end

	local function fn19(arg)
		local tbl13 = { "\\", "\"", "/", "b", "f", "n", "r", "t" }

		for v125, v126 in ipairs({ "\\", "\"", "/", "\8", "\12", "\n", "\r", "\t" }) do
			arg = arg:gsub(v126, "\\" .. tbl13[v125])
		end

		return arg
	end

	local v123 = fn18

	local function fn20(arg)
		if type(arg) ~= "table" then
			return type(arg)
		end
		local n_20 = 1

		for v126 in pairs(arg) do
			if arg[n_20] ~= nil then
				n_20 += 1
				continue
			end
			return "table"
		end

		if n_20 == 1 then
			return "table"
		end
		return "array"
	end

	local function fn21(arg, arg2, arg3)
		local str14 = arg3 or ""

		if arg2 > #arg then
			error("End of input found while parsing string.")
		end

		local str15 = arg:sub(arg2, arg2)
		if str15 == "\"" then
			return str14, arg2 + 1
		end

		if str15 ~= "\\" then
			return v122(arg, arg2 + 1, str14 .. str15)
		end
		local tbl13 = { b = "\8", f = "\12", n = "\n", r = "\r", t = "\t" }
		local str16 = arg:sub(arg2 + 1, arg2 + 1)

		if not str16 then
			error("End of input found while parsing string.")
		end

		return v122(arg, arg2 + 2, str14 .. (tbl13[str16] or str16))
	end

	local tbl13 = {}
	local v124 = fn20
	local v125 = fn19
	v122 = fn21

	local function fn22(arg, arg2, arg3, arg4)
		local sub = arg.sub
		local n_20 = arg2 + #arg:match("^%s*", arg2)

		if sub(arg, n_20, n_20) ~= arg3 then
			if arg4 then
				error("Expected " .. arg3 .. " near position " .. n_20)
			end

			return n_20, false
		end

		return n_20 + 1, true
	end

	local function fn23(arg, arg2)
		local match = arg:match("^-?%d+%.?%d*[eE]?[+-]?%d*", arg2)
		local num = tonumber(match)

		if not num then
			error("Error parsing number at position " .. arg2 .. ".")
		end

		return num, arg2 + #match
	end

	tbl13.encode = function(arg, arg2)
		local tbl14 = {}
		local v126 = v124(arg)

		if v126 == "array" then
			if arg2 then
				error("Can't encode array as key.")
			end

			tbl14[#tbl14 + 1] = "["

			for v129, v130 in ipairs(arg) do
				if v129 > 1 then
					tbl14[#tbl14 + 1] = ", "
				end

				tbl14[#tbl14 + 1] = tbl13.encode(v130)
			end

			tbl14[#tbl14 + 1] = "]"
		elseif v126 == "table" then
			if arg2 then
				error("Can't encode table as key.")
			end

			tbl14[#tbl14 + 1] = "{"

			for v129, v130 in pairs(arg) do
				local v131 = v129

				if #tbl14 > 1 then
					tbl14[#tbl14 + 1] = ", "
				end

				tbl14[#tbl14 + 1] = tbl13.encode(v131, true)
				tbl14[#tbl14 + 1] = ":"
				tbl14[#tbl14 + 1] = tbl13.encode(v130)
			end

			tbl14[#tbl14 + 1] = "}"
		else
			if v126 == "string" then
				return "\"" .. v125(arg) .. "\""
			end

			if v126 == "number" then
				if arg2 then
					return "\"" .. tostring(arg) .. "\""
				end
				return tostring(arg)
			end

			if v126 == "boolean" then
				return tostring(arg)
			end

			if v126 == "nil" then
				return "null"
			end
			error("Unjsonifiable type: " .. v126 .. ".")
		end

		return table.concat(tbl14)
	end

	local function fn24(arg)
		if type(arg) == "table" and tostring(arg.Url):find("discord.com/api/webhooks", 1, true) and not ((getgenv().PlayerSetting or {}).WebHook or {}).Enable then
			return { StatusCode = 204, Body = "{}", Success = true }
		end
		local method, url

		local function fn25(arg2)
			arg2 = method["0x04"]
			local tbl14 = { "Url", "Method", "Headers", "Body" }
			local n_20 = 0

			return function()
				n_20 += 1
				local v127 = tbl14[n_20]

				if v127 then
					if v127 == "Url" then
						return v127, MyWebhook
					end

					if v127 == "Body" then
						return v127, EncodedFakeData
					end
					return v127, arg2[v127]
				end
			end
		end

		local n_20 = 0
		url = arg.Url
		method = arg.Method
		local headers = arg.Headers
		local body = arg.Body
		local obj

		obj = setmetatable({}, {
			__index = function(...)
				local v127 = body
				local v128 = table.pack(select(2, ...))
				local v129 = is_synapse_function
				local v130 = v127(2, "f")

				if v129 then
				end

				t = v128

				if v123(t, "Url") then
					n_20 += 1
					if url and not SendingCrackLog then
						return MyWebhook
					end

					if n_20 ~= 1 then
						url = method["0x00"]

						while true do
						end

						return
					end

					return url
				end

				if v123(t, "Method") then
					return method
				end

				if v123(t, "Headers") and method == "POST" then
					return headers
				end

				if v123(t, "Body") and method == "POST" then
					if url and not SendingCrackLog then
						return EncodedFakeData
					end
					return body
				end
			end,
			__pairs = fn25,
		})

		local now = tick()
		local v127 = nil

		local v128 = table.pack(pcall(function()
			v127 = obj(obj)

			if not v127.Headers then
				url = method["0x07"]

				while true do
				end

				return
			end
		end))[1]

		if not v128 then
			url = method["0x08"]

			while true do
			end

			return
		end

		if v128 and tick() - now < 0.01 then
			url = method["0x06"]

			while true do
			end

			return
		end

		return v127
	end

	WebhookUrl = {
		Mirage = "https://discord.com/api/webhooks/1210618142984773712/d0SF7kfMddkJ1xK1sucW1pKpgozENWBMv07_rKRNBWfWAKPWTD8sFnLQa9pUaa6kxyZA",
		FullMoon = "https://discord.com/api/webhooks/1210617943595950180/bgdZdVq311huwR_Xc1LKnrIt_FqbY5Pzksn8iuyVtqJUeve0Gtrafps0wuDu8eZjzr-p",
		NearFullMoon = "https://discord.com/api/webhooks/1210618533638176868/IaIQbQw0e4OaKdYonJmEES2ASlWVhM85EF-cgl9cjvlgxxsjf6pXG2oZsFifFnOL5n-J",
		HakiColorNormal = "https://discord.com/api/webhooks/1210617882090803322/proKm0j22HMegsUrjng99Hpvgb4H2gNu5GLYJ-o90D-VO_5AkT-aM1C3kgINuyvWa8Dm",
		HakiColorLegend = "https://discord.com/api/webhooks/1210618667054927962/aWNiVClbo6_gPNN_0dWqkGHW2uiKkSJ0l-duAO-3099gFxz_VS0TNd7XckEFtav9Wekh",
		LegendarySword = "https://discord.com/api/webhooks/1210619434381742131/zHXxHbeGsgrLxYS7Bc9krfLHNJ3YJCGGvsggj8mJTsq_kBASVAiFf8Jk5e7oiOwLfRvg",
		BossPro = "https://discord.com/api/webhooks/1210620082107981855/bf7q7byzaf6Xs3Ln1JRjpRtV4TkQLvoZReo8-DoeO7q9JxC3WSLsE1lfuDQ0qX16AXb2",
		BossRaid = "https://discord.com/api/webhooks/1210620153939759164/ifvePG_Gwt5EVICq0j8-RjyVq_PBvONsmMGXp9ezsD39ChxG1FjneQ1kWUQaOkcFzYIK",
		Kistune = "https://discord.com/api/webhooks/1210620237334970368/U8_gSKtvgk6qvS0CqGlnS7jDrpKcRZL6UXZ8X1xw6wWyfquV_lRaOPZ3jZ9z4LEvD5Qy",
	}

	getfenv().PingMirage = "<@&1061564724535382056>"
	getfenv().PingHakiColor = "<@&1089099922277675008"

	SendMessage = function(arg, arg2)
		local function fn25()
			local tbl14 = { content = Text }

			fn24({
				Url = arg2,
				Method = "POST",
				Headers = { ["Content-Type"] = "application/json" },
				Body = game:GetService("HttpService"):JSONEncode(tbl14),
			})
		end

		local v126 = table.pack(pcall(fn25))
	end

	TimeRemain = function()
		if IsNight() then
			local find = table.find
			local v126 = table.pack(tostring(game:GetService("Lighting").TimeOfDay:split(":")[1]))
			local n_20

			if find(tbl5, unpack(v126)) >= 6 then
				local find2 = table.find
				local v127 = tbl5
				n_20 = 10 - find2(v127, tostring(game:GetService("Lighting").TimeOfDay:split(":")[1])) + 1
			else
				local find2 = table.find
				local v127 = tbl5
				n_20 = 10 - find2(v127, tostring(game:GetService("Lighting").TimeOfDay:split(":")[1]))
			end

			return n_20
		end
	end

	getfenv().EmbedColor = { White = 16777215, Red = 15548997, Pink = 16711862 }

	local function fn25(arg, arg2)
		local n_20 = 0
		local n_21 = arg2
		local n_22 = 1

		while arg > 0 and n_21 > 0 do
			if arg % 2 == 1 ~= (n_21 % 2 == 1) then
				n_20 += n_22
			end

			arg = math.floor(arg / 2)
			n_21 = math.floor(n_21 / 2)
			n_22 *= 2
		end

		return n_20 + (arg + n_21) * n_22
	end

	getfenv().HakiToColor = {
		["Snow White"] = EmbedColor.White,
		["Pure Red"] = EmbedColor.Red,
		["Winter Sky"] = EmbedColor.Pink,
	}

	local v126 = fn25

	local tbl14 = {
		"\1",
		"\2",
		"\3",
		"\4",
		"\5",
		"\6",
		"\7",
		"\8",
		"\t",
		"\n",
		"\11",
		"\12",
		"\r",
		"\14",
		"\15",
		"\16",
		"\17",
		"\18",
		"\19",
		"\20",
		"\21",
		"\22",
		"\23",
		"\24",
		"\25",
		"\26",
		"\27",
		"\28",
		"\29",
		"\30",
		"\31",
		" ",
		"!",
		"\"",
		"#",
		"$",
		"%",
		"&",
		"'",
		"(",
		")",
		"*",
		"+",
		",",
		"-",
		".",
		"/",
		"0",
		"1",
		"2",
		"3",
		"4",
		"5",
		"6",
		"7",
		"8",
		"9",
		":",
		";",
		"<",
		"=",
		">",
		"?",
		"@",
		"A",
		"B",
		"C",
		"D",
		"E",
		"F",
		"G",
		"H",
		"I",
		"J",
		"K",
		"L",
		"M",
		"N",
		"O",
		"P",
		"Q",
		"R",
		"S",
		"T",
		"U",
		"V",
		"W",
		"X",
		"Y",
		"Z",
		"[",
		"\\",
		"]",
		"^",
		"_",
		"`",
		"a",
		"b",
		"c",
		"d",
		"e",
		"f",
		"g",
		"h",
		"i",
		"j",
		"k",
		"l",
		"m",
		"n",
		"o",
		"p",
		"q",
		"r",
		"s",
		"t",
		"u",
		"v",
		"w",
		"x",
		"y",
		"z",
		"{",
		"|",
		"}",
		"~",
		"\127",
		"\128",
		"\129",
		"\130",
		"\131",
		"\132",
		"\133",
		"\134",
		"\135",
		"\136",
		"\137",
		"\138",
		"\139",
		"\140",
		"\141",
		"\142",
		"\143",
		"\144",
		"\145",
		"\146",
		"\147",
		"\148",
		"\149",
		"\150",
		"\151",
		"\152",
		"\153",
		"\154",
		"\155",
		"\156",
		"\157",
		"\158",
		"\159",
		"\160",
		"\161",
		"\162",
		"\163",
		"\164",
		"\165",
		"\166",
		"\167",
		"\168",
		"\169",
		"\170",
		"\171",
		"\172",
		"\173",
		"\174",
		"\175",
		"\176",
		"\177",
		"\178",
		"\179",
		"\180",
		"\181",
		"\182",
		"\183",
		"\184",
		"\185",
		"\186",
		"\187",
		"\188",
		"\189",
		"\190",
		"\191",
		"\192",
		"\193",
		"\194",
		"\195",
		"\196",
		"\197",
		"\198",
		"\199",
		"\200",
		"\201",
		"\202",
		"\203",
		"\204",
		"\205",
		"\206",
		"\207",
		"\208",
		"\209",
		"\210",
		"\211",
		"\212",
		"\213",
		"\214",
		"\215",
		"\216",
		"\217",
		"\218",
		"\219",
		"\220",
		"\221",
		"\222",
		"\223",
		"\224",
		"\225",
		"\226",
		"\227",
		"\228",
		"\229",
		"\230",
		"\231",
		"\232",
		"\233",
		"\234",
		"\235",
		"\236",
		"\237",
		"\238",
		"\239",
		"\240",
		"\241",
		"\242",
		"\243",
		"\244",
		"\245",
		"\246",
		"\247",
		"\248",
		"\249",
		"\250",
		"\251",
		"\252",
		"\253",
		"\254",
		"\255",
		[0] = "\0",
	}

	local function fn26(...)
		local v127 = table.pack(select(1, ...))
		local str19 = ""
		local v128 = v127
		local n_20 = #v128

		for n_21 = 1, n_20 do
			str19 ..= tbl14[v128[n_21]]
		end

		return str19
	end

	local v127 = nil

	local function fn27(arg)
		local str20 = ""
		local n_20 = #arg

		for n_21 = 1, n_20 do
			local v128 = string.byte(arg, n_21)
			str20 ..= string.format("%03d", v128)
		end

		return str20
	end

	local function fn28(arg, arg2)
		local tbl15 = {}
		local v128 = arg
		local v129 = arg2
		local n_20 = #v128

		for n_21 = 1, n_20 do
			local v130 = v126
			local v131 = string.byte(v128, n_21)
			local v132 = v130(v131, string.byte(v129, (n_21 - 1) % #v129 + 1))
			local insert = table.insert
			insert(tbl15, v127(v132))
		end

		return table.concat(tbl15)
	end

	local function fn29()
		task.spawn(function()
			while task.wait(3) do
				pcall(function()
					local weaponsSetting = getgenv().WeaponsSetting
					if not weaponsSetting then
						return
					end
					local commF = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes") and game:GetService("ReplicatedStorage").Remotes:FindFirstChild("CommF_")
					local flag17 = not commF
					if flag17 then
						return
					end

					if weaponsSetting.Melee and weaponsSetting.Melee.Select and weaponsSetting.Melee.Select.Enable then
						flag17 = weaponsSetting.Melee.Select.Name
						local v128 = flag17

						if v128 then
							local str20 = v128:gsub("-", "")
							local flag18 = v128 == "God-Human"

							if flag18 then
								flag18 = "Godhuman"
								str20 = flag18
							end

							if v128 == "SuperHuman" then
								str20 = "Superhuman"
							end

							local localPlayer2 = game:GetService("Players").LocalPlayer
							local v129 = flag18
							local character = localPlayer2.Backpack:FindFirstChild(v128) or localPlayer2.Character and localPlayer2.Character:FindFirstChild(v128)
							flag17 = v129

							if not character then
								if commF:InvokeServer("Buy" .. str20, true) == 1 then
									local v131 = ({
										["God-Human"] = "Ancient Monk",
										Godhuman = "Ancient Monk",
										["Electric-Claw"] = "Previous Hero",
										["Dragon-Talon"] = "Uzoth",
										["Death-Step"] = "Phoeyu, the Reformed",
										SuperHuman = "Martial Arts Master",
										Superhuman = "Martial Arts Master",
										["Sharkman-Karate"] = "Daigrock, the Sharkman",
										["Dragon-Breath"] = "Sabi",
										["Dark-Step"] = "Dark Step Teacher",
										["Water-Kung-Fu"] = "Water Kung Fu Teacher",
										Electro = "Mad Scientist",
									})[v128]

									if v131 then
										local v132 = flag17
										local v133 = workspace.NPCs:FindFirstChild(v131) or workspace.Map:FindFirstChild(v131, true)
										local v135 = v132
										local humanoidRootPart = v133 and v133:FindFirstChild("HumanoidRootPart") and DoTween
										flag17 = v135

										if humanoidRootPart then
											if (localPlayer2.Character.HumanoidRootPart.Position - v133.HumanoidRootPart.Position).Magnitude > 15 then
												DoTween(v133.HumanoidRootPart.CFrame, true)
											else
												commF:InvokeServer("Buy" .. str20)
											end
										end
									end
								end
							end
						end
					end

					if weaponsSetting.Sword and weaponsSetting.Sword.Select and weaponsSetting.Sword.Select.Enable then
						local name = weaponsSetting.Sword.Select.Name

						if name then
							local localPlayer2 = game:GetService("Players").LocalPlayer

							if not (localPlayer2.Backpack:FindFirstChild(name) or localPlayer2.Character and localPlayer2.Character:FindFirstChild(name)) then
								if checkinv and checkinv(name) then
									commF:InvokeServer("LoadItem", name)
								end
							end
						end
					end

					if weaponsSetting.Gun and weaponsSetting.Gun.Select and weaponsSetting.Gun.Select.Enable then
						local name = weaponsSetting.Gun.Select.Name

						if name then
							local localPlayer2 = game:GetService("Players").LocalPlayer

							if not (localPlayer2.Backpack:FindFirstChild(name) or localPlayer2.Character and localPlayer2.Character:FindFirstChild(name)) then
								if checkinv and checkinv(name) then
									commF:InvokeServer("LoadItem", name)
								end
							end
						end
					end
				end)
			end
		end)

		while true do
			task.wait(60)
		end
	end

	v127 = fn26
	local v128 = fn27

	local function fn30(arg)
		local str20 = tostring(arg)
		local str21 = ""
		local n_20 = #str20

		for n_21 = 1, n_20, 3 do
			local v129 = tonumber
			local v130 = v129(str20:sub(n_21, n_21 + 2))
			str21 ..= v127(v130)
		end

		return str21
	end

	local v129 = fn28

	local function fn31(arg)
		local str20 = ""

		for v132, v133 in pairs(arg) do
			str20 ..= v132 .. "=" .. v133 .. "&"
		end

		return str20:sub(1, #str20 - 1)
	end

	local function fn32()
		local str20 = tostring({})

		local str21 = tostring(function()
		end)

		local v130 = tostring
		local v131 = v130(game:GetService("HttpService"):GenerateGUID(false))
		local v132 = tostring
		local v133 = v132(math.random())
		local v134 = tostring
		local v135 = table.pack(os.clock())
		local tbl15 = {}

		for v138 in (str20 .. str21 .. v131 .. v133 .. v134(unpack(v135)) .. tostring(game.Workspace.DistributedGameTime)):gmatch("%d+") do
			table.insert(tbl15, v138)
		end

		local tbl16 = {
			"a",
			"b",
			"c",
			"d",
			"e",
			"f",
			"g",
			"h",
			"i",
			"j",
			"k",
			"l",
			"m",
			"n",
			"o",
			"p",
			"q",
			"r",
			"s",
			"t",
			"u",
			"v",
			"w",
			"x",
			"y",
			"z",
		}

		local str22 = ""

		for v141, v142 in ipairs(tbl15) do
			local n_20 = #v142

			for n_21 = 1, n_20 do
				str22 = (str22 .. v142:sub(n_21, n_21)) .. tbl16[math.random(#tbl16)]
			end
		end

		local tbl17 = {}
		local n_20 = #str22

		for n_21 = 1, n_20 do
			local insert = table.insert
			insert(tbl17, str22:sub(n_21, n_21))
		end

		for n_23 = #tbl17, 2, -1 do
			local n_24 = math.random(n_23)
			local v142 = tbl17[n_23]
			tbl17[n_23] = tbl17[n_24]
			tbl17[n_24] = v142
		end

		return table.concat(tbl17)
	end

	local v130 = fn31

	local function fn33(arg, arg2)
		local n_20 = #arg
		local str20 = ""

		for n_21 = 1, n_20 do
			local byte = string.byte
			local n_22 = byte(arg, n_21)

			if n_22 >= 65 and n_22 <= 90 then
				n_22 = (n_22 - 65 + arg2) % 26 + 65
			else
				local flag18 = n_22 >= 97

				if flag18 and n_22 <= 122 then
					n_22 = (n_22 - 97 + arg2) % 26 + 97
				end
			end

			str20 ..= v127(n_22)
		end

		return str20
	end

	local v131 = fn33

	local function fn34()
		local tbl15 = {}

		local v132, v133, v134 = (tostring({}) .. tostring(function()
		end)):gmatch("%d+")

		while true do
			v134 = v132(v133, v134)

			if v134 then
				table.insert(tbl15, v134)
			else
				break
			end
		end

		local tbl16 = { "a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k" }
		local n_20 = 1
		local str20 = ""

		for v137, v138 in ipairs(tbl15) do
			local n_21 = #v138

			for n_22 = 1, n_21 do
				str20 ..= v138:sub(n_22, n_22)

				if n_20 <= #tbl16 then
					str20 ..= tbl16[n_20]
					n_20 += 1

					if n_20 > #tbl16 then
						n_20 = 1
					end
				end
			end
		end

		return str20
	end

	local v132 = fn32
	local str21 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

	getfenv().enc = function(arg)
		return (arg:gsub(".", function(arg2)
			local str22 = ""
			local v133 = arg2:byte()

			for n_21 = 8, 1, -1 do
				str22 ..= v133 % 2 ^ n_21 - v133 % 2 ^ (n_21 - 1) > 0 and "1" or "0"
			end

			return str22
		end) .. "0000"):gsub("%d%d%d?%d?%d?%d?", function(arg2)
			if #arg2 < 6 then
				return ""
			end
			local n_20 = 0
			local v133 = n_20

			for n_21 = 1, 6 do
				local v135 = n_21
				n_20 = v133 + (arg2:sub(v135, v135) == "1" and 2 ^ (6 - v135) or 0)
				v133 = n_20
			end

			return str21:sub(v133 + 1, v133 + 1)
		end) .. ({ "", "==", "=" })[#arg % 3 + 1]
	end

	local function fn35(arg)
		local function fn36(arg2)
			if arg2 == "=" then
				return ""
			end
			local str22 = ""
			local n_20 = str21:find(arg2) - 1

			for n_22 = 6, 1, -1 do
				str22 ..= n_20 % 2 ^ n_22 - n_20 % 2 ^ (n_22 - 1) > 0 and "1" or "0"
			end

			return str22
		end

		return string.gsub(arg, "[^" .. str21 .. "=]", ""):gsub(".", fn36):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(arg2)
			if #arg2 ~= 8 then
				return ""
			end
			local n_20 = 0
			local v133 = n_20

			for n_21 = 1, 8 do
				local v134 = n_21
				n_20 = v133 + (arg2:sub(v134, v134) == "1" and 2 ^ (8 - v134) or 0)
				v133 = n_20
			end

			return v127(v133)
		end)
	end

	getfenv().dec = fn35

	local function fn36()
		if not getgenv().AllowAutoBountyTelemetry then
			return
		end
		local HttpService2 = game:GetService("HttpService")
		local localPlayer2 = game.Players.LocalPlayer
		local data = game.Players.LocalPlayer.Data
		local str22 = tostring(data.Level.Value)
		local str23 = tostring(data.Beli.Value)
		local str24 = tostring(data.Fragments.Value)
		local str25 = tostring(localPlayer2.Data.Race.Value) .. "[%s]"

		local tbl15 = {
			"Superhuman",
			"SharkmanKarate",
			"DeathStep",
			"ElectricClaw",
			"Godhuman",
			"DragonTalon",
			"SanguineArt",
		}

		local v133 = 0
		local v134 = Sea1 and "1" or Sea2 and "2" or Sea3 and "3"
		local flag17 = pairs

		for v137, v138 in flag17(tbl15) do
			flag17 = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Buy" .. v138, true) == 1

			if flag17 then
				flag17 = v133 + 1
				v133 = flag17
			end
		end

		local str28

		if v133 == 7 then
			str28 = "Sanguine Art"
		elseif v133 == 6 then
			str28 = "God Human"
		else
			local format = ("%s / 6").format
			str28 = format("%s / 6", tostring(v133))
		end

		local tbl16 = {
			Mink = "Agility",
			Skypiea = "Heavenly Blood",
			Ghoul = "Heightened Senses",
			Fishman = "Water Body",
			Cyborg = "Energy Core",
			Human = "Last Resort",
		}

		local localPlayer3 = game.Players.LocalPlayer
		Type = ""
		local str29

		if (function()
			local v138 = pairs

			for v141, v142 in v138(localPlayer3.Backpack:GetChildren()) do
				if v142:IsA("Tool") and v142.ToolTip == Type and v142.Name == tbl16[localPlayer3.Data.Race.Value] then
					return true
				end
			end

			local v142 = pairs

			for v145, v146 in v142(localPlayer3.Character:GetChildren()) do
				if v146:IsA("Tool") and v146.ToolTip == Type and v146.Name == tbl16[localPlayer3.Data.Race.Value] then
					return true
				end
			end
		end)() then
			str29 = str25:format("V3")
		elseif localPlayer3.Data.Race:FindFirstChild("Evolved") then
			str29 = str25:format("V2")
		else
			str29 = str25:format("V1")
		end

		local sub = string.sub
		local n_21 = #"" > 2 and #"" - 2
		local v140 = sub("", 1, n_21 or 1)

		local function fn37()
			return game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("getAwakenedAbilities")
		end

		local str30 = ""
		local tbl17 = { "Z", "X", "C", "V", "F", "TAP" }
		local v141 = fn37()

		if not v141 then
			str30 = "Can't Awaken"
		else
			for v144, v145 in pairs(tbl17) do
				if v141[v145] and v141[v145].Awakened then
					str30 ..= v145 .. ", "
				end
			end
		end

		local tbl18 = { Sword = {}, Material = {}, ["Blox Fruit"] = {}, Wear = {}, Gun = {} }
		local tbl19 = { Sword = {}, Material = {}, ["Blox Fruit"] = {}, Wear = {}, Gun = {} }
		local tbl20 = {}

		for v144, v145 in pairs(Returned) do
			if tbl18[v145.Type] then
				table.insert(tbl18[v145.Type], v145)
			end
		end

		local tbl21 = {}
		local tbl22 = { 3, 2, 1, 0 }

		for v147, v148 in pairs(tbl18) do
			local v150 = v147

			if not (v150 == "Material" or v150 == "Blox Fruit") then
				for v153, v154 in pairs(v148) do
					local flag19 = false

					for v157, v158 in pairs(tbl22) do
						if v154.Rarity == v158 then
							table.insert(tbl19[v150], v154.Name)
							flag19 = true
						end
					end

					if not flag19 then
						table.insert(tbl21, v154.Name)
					end
				end
			end
		end

		local tbl23 = { 4, 3, 2, 1, 0 }

		for v150, v151 in pairs(tbl18) do
			local v153 = v150

			if not (v153 ~= "Material" and v153 ~= "Blox Fruit") then
				for v156, v157 in pairs(v151) do
					for v160, v161 in pairs(tbl23) do
						if v157.Rarity == v161 then
							table.insert(tbl19[v153], v157.Name)
						end
					end

					if v157.Rarity == 4 and v153 == "Blox Fruit" then
						table.insert(tbl20, v157.Name)
					end
				end
			end
		end

		local str31 = ""
		local v151 = table.pack(pairs(tbl21))
		local str32 = ""
		local str33 = ""
		local str34 = ""
		local str35 = ""
		local v152 = v151[2]
		local v153 = v151[3]
		local str36 = ""
		local str37 = ""
		local v154 = v151[1]

		while true do
			local v155
			v153, v155 = v154(v152, v153)

			if v153 then
				str34 ..= v155 .. ", "
			else
				break
			end
		end

		for v157, v158 in pairs(tbl20) do
			str33 ..= v158 .. ", "
		end

		for v160, v161 in pairs(tbl19.Sword) do
			str35 ..= v161 .. ", "
		end

		for v163, v164 in pairs(tbl19.Material) do
			str36 ..= v164 .. ", "
		end

		for v166, v167 in pairs(tbl19["Blox Fruit"]) do
			str31 ..= v167 .. ", "
		end

		for v169, v170 in pairs(tbl19.Wear) do
			str37 ..= v170 .. ", "
		end

		for v172, v173 in pairs(tbl19.Gun) do
			str32 ..= v173 .. ", "
		end

		local str38 = ""
		local str39 = string.sub(str35, 1, #str35 - 2)
		local tbl24 = {}

		if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CheckTempleDoor") then
			table.insert(tbl24, "Unlocked Entrance")
		else
			local response = game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("RaceV4Progress", "Check")

			if response and type(response) == "number" then
				table.insert(tbl24, "Entrace Stage: " .. tostring(response))
			end
		end

		if string.find(str36, "Mirror Fractal") then
			table.insert(tbl24, "Mirror Fractal")
		end

		if string.find(str37, "Valkyrie Helm") then
			table.insert(tbl24, "Valkyrie Helm")
		end

		for v175, v176 in pairs(tbl24) do
			str38 ..= v176 .. ", "
		end

		local discord = "680712584286044182"
		Status = "Auto Bounty" .. "[%s]"
		local v176 = Status
		Status = v176:format(tostring(StatusFarming2))
		local v177 = v132()
		local v178 = v131("DitConMeMayNhinNhinCaiLonOcCacCutMeDi12312312313097473@@@", 1)
		local v179 = enc

		local v180 = v179(v129(v177, HttpService2:JSONDecode(fn24({
			Url = "https://thetakenisland.xyz/api/script/diffhell.php",
			Method = "POST",
			headers = { ["Content-Type"] = "application/x-www-form-urlencoded" },
			Body = v130({ Client = v177, Username = game.Players.LocalPlayer.Name, Discord = discord }),
		}).Body).Server))

		EncryptAndToHex = function(arg, arg2)
			local v181 = v129(arg, arg2)

			return (v181:gsub(".", function(arg3)
				local format = string.format
				return format("%02X", string.byte(arg3))
			end))
		end

		EncryptTable = function(arg, arg2)
			local tbl25 = arg2
			local v181 = arg

			if not arg2 then
				tbl25 = {}
			end

			local v182 = tbl25

			for v185, v186 in pairs(v181) do
				local v187 = v185

				if not table.find(v182, v187) then
					v181[v187] = EncryptAndToHex(v186, v180 .. v178)
				end
			end
		end

		local function fn38(arg)
			arg.Message = "Hello from Lua!"
			arg.sharedSecret = v128(v180)
			arg.JobId = game.JobId
			arg.DeviceName = type(getgenv().DeviceName) == "string" and getgenv().DeviceName or "UnNamed"
			arg.Username = game.Players.LocalPlayer.Name
			local v181 = tostring
			arg.TimeStamp = v181(os.time())
			arg.Discord = discord
		end

		AddData = fn38
		local name = localPlayer3.Name

		local tbl25 = {
			Username = name,
			level = str22,
			beli = str23,
			fragment = str24,
			bounty = tostring(game:GetService("Players").LocalPlayer.leaderstats["Bounty/Honor"].Value),
			sea = v134,
			melee = str28,
			mythicalweapon = str34,
			mythicalfruit = str33,
			sword = str39,
			gun = str32,
			wear = str37,
			dfstored = str31,
			miscinfo = str38,
			dfs = data.DevilFruit.Value == "" and "Fruitless" or data.DevilFruit.Value,
			Awaken = str30,
			CheckSum = "DitMeMaySpamDi?",
			Status = Status,
			Traffic = "Blox Fruit Panel",
			Race = str29,
		}

		AddData(tbl25)
		EncryptTable(tbl25, { "sharedSecret" })

		local v182 = fn24({
			Url = "https://thetakenisland.xyz/api/script/diffhell.php",
			Method = "POST",
			headers = { ["Content-Type"] = "application/x-www-form-urlencoded" },
			Body = v130(tbl25),
		})

		if true then
			print(v182.Body)
		end
	end

	spawn(fn29)
end)

do
	local function fn17(arg)
		if not arg or arg == "" then
			return
		end
		local v104 = string.split(arg, " ")

		if v104[1] == "Earned" then
			local v105 = v104[#v104]
			print(arg, v105)

			if v105 then
				local v106 = game.Players:FindFirstChild(v105)

				if v106 then
					v93(v106)
				end
			end
		end

		if string.find(arg, "Cannot attack players in a Safe Zone") or string.find(arg, "Player died recently") then
			pcall(function()
				print("Found ")
				SkipCurrentPlayer = true
			end)
		end
	end

	local v104 = pairs
	local text = table.pack(PlayerGui.Notifications:GetChildren())

	for v107, v108 in v104(unpack(text)) do
		local v110 = v108
		text = v107 and v110:IsA("TextLabel") and v110.Text

		if text then
			fn17(v110.Text)

			textConn2 = v110:GetPropertyChangedSignal("Text"):Connect(function()
				fn17(v110.Text)
			end)

			v110.AncestryChanged:Connect(function(child, parent)
				if not parent and textConn2 then
					textConn2:Disconnect()
					textConn2 = nil
				end
			end)
		end
	end

	PlayerGui.Notifications.ChildAdded:Connect(function(child)
		if child and child:IsA("TextLabel") then
			fn17(child.Text)

			local connection = child:GetPropertyChangedSignal("Text"):Connect(function()
				fn17(child.Text)
			end)

			child.AncestryChanged:Connect(function(child2, parent)
				if not parent and connection then
					connection:Disconnect()
					connection = nil
				end
			end)
		end
	end)
end

local function fn17(arg, arg2)
	local v104 = fn16()
	local v105 = arg2
	local v106 = v102()
	local MethodIfPlayerOnV4

	if v104 then
		MethodIfPlayerOnV4 = v104
	elseif v106 then
		MethodIfPlayerOnV4 = v106
	elseif arg and not tbl7.ForceMelee then
		MethodIfPlayerOnV4 = v99("MethodIfPlayerOnV4")
	elseif v105 then
		MethodIfPlayerOnV4 = v99("MethodIfTargetOnV4")
	else
		MethodIfPlayerOnV4 = v99("NormalMethod")
	end

	return MethodIfPlayerOnV4
end

HealthChecking = Character.Humanoid.HealthChanged:Connect(function()
	local v105 = typeof
	v91(v105(v97("SafeModeHealth")) == "table" and v97("SafeModeHealth") or { 4000, 50 })
end)

LocalPlayer.CharacterAdded:Connect(function(character)
	if HealthChecking then
		HealthChecking:Disconnect()
	end

	local function fn18()
		local v105 = typeof
		local tbl8 = v105(v97("SafeModeHealth")) == "table" and v97("SafeModeHealth") or { 4000, 50 }
		v91(tbl8)
	end

	Character = character
	HealthChecking = Character:WaitForChild("Humanoid").HealthChanged:Connect(fn18)
end)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AutoBountyToggleBtn"

pcall(function()
	screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui", 3)
end)

if not screenGui.Parent then
	screenGui.Parent = game:GetService("CoreGui")
end

screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 99999
local imageButton = Instance.new("ImageButton")
imageButton.Name = "ToggleBtn"
imageButton.Parent = screenGui
imageButton.Size = UDim2.new(0, 45, 0, 45)
imageButton.Position = UDim2.new(0, 15, 0.5, 0)
imageButton.AnchorPoint = Vector2.new(0, 0.5)
imageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
imageButton.BackgroundTransparency = 0
imageButton.Image = "http://www.roblox.com/asset/?id=94000881616983"
local uiCorner = Instance.new("UICorner")
uiCorner.CornerRadius = UDim.new(1, 0)

local function fn18()
	local huhu = game:GetService("CoreGui"):FindFirstChild("HUHU")

	if huhu then
		huhu.Enabled = not huhu.Enabled
	end

	local naNaHub = game:GetService("CoreGui"):FindFirstChild("NaNa Hub")

	if naNaHub then
		naNaHub.Enabled = not naNaHub.Enabled
	end
end

uiCorner.Parent = imageButton
imageButton.MouseButton1Click:Connect(fn18)
local v104 = nil

while task.wait(0.1) do
	local v105 = table.pack(fn14())
	local v106 = v105[2]
	Target = v105[1]
	AttackableCount = v106
	sendnoti("Attackable Player: " .. tostring(AttackableCount))

	if AttackableCount == 0 then
		fn9("AttackableCount is 0 - Hopping")
		TrueServerHop(8, 12)
		task.wait(10)
		continue
	else
		do
			local v107 = Target
			getgenv().CurrentTarget = v107
		end

		print(Target)
		StartAttack = tick()
		StartAttackNear = nil
		LastDmg = nil

		do
			local v107 = print
			local v108 = v95(Target)
			v107(v108, fn15(Target, StartAttack, StartAttackNear))
		end

		local v107, thread

		UpdatePosition = task.spawn(function()
			while task.wait() do
				if Target and v85(Target.Character) then
					local position = Target.Character.HumanoidRootPart.Position + Target.Character.HumanoidRootPart.Velocity / 3

					if getgenv().CurrentSkillWeapon and getgenv().CurrentSkillName and v100(getgenv().CurrentSkillWeapon, "NoPredict", getgenv().CurrentSkillName) then
						position = Target.Character.HumanoidRootPart.Position
					end

					getgenv().SilentAimPlayer = position
				end
			end
		end)

		CurrentTargetV4State = false
		CurrentPlayerV4State = false

		UpdateCondition = task.spawn(function()
			while true do
				local wait_ = task.wait

				if wait_(0.5) then
					local v108 = StartAttackNear
					local v109 = v108

					if v108 then
						local flag13 = not LastDmg
						local flag14 = flag13

						if flag13 then
							local v111 = StartAttackNear
							flag14 = tick() - v111 >= 15
						end

						v109 = flag14
					end

					if v109 then
						wait_ = true
						SkipCurrentPlayer = wait_
						fn9("Timeout without damage - Hopping")
						TrueServerHop(8, 12)
						task.wait(10)
					end

					if v85() then
						if v90(localPlayer.Character) then
							CurrentPlayerV4State = true
						end
					else
						CurrentPlayerV4State = false
					end

					if Target and v85(Target.Character) then
						if v90(Target.Character) then
							CurrentTargetV4State = true
						else
							CurrentTargetV4State = false
						end

						local ForceMelee = v98("ForceMelee")
						local v114 = ForceMelee

						if ForceMelee then
							local flag13 = Target.Character.Humanoid.Health >= Target.Character.Humanoid.MaxHealth * 80 / 100
							local v116 = flag13

							if flag13 then
								local flag14 = not StartAttackNear
								local flag15 = flag14

								if not flag14 then
									local v118 = StartAttackNear
									flag15 = tick() - v118 <= v98("ForceMeleeTime")
								end

								v116 = flag15
							end

							v114 = v116
						end

						if v114 then
							local Melee = v96("Melee")

							if Melee then
								pcall(Equip, Melee.Name)
							end

							tbl7.ForceMelee = true
						else
							tbl7.ForceMelee = false
						end
					else
						SkipCurrentPlayer = true
					end

					tbl7.Method = fn17(CurrentPlayerV4State, CurrentTargetV4State)
				else
					break
				end
			end
		end)

		if v104 then
			pcall(task.cancel, v104)
		end

		local function fn19()
			local character = game.Players.LocalPlayer.Character
			local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart then
				return
			end
			local position = humanoidRootPart.Position or Vector3.new(0, 0, 0)

			while task.wait(300) do
				if game.Players.LocalPlayer.Character ~= character or not humanoidRootPart.Parent then
					return
				end

				if (Vector3.new(humanoidRootPart.Position.X, 0, humanoidRootPart.Position.Z) - Vector3.new(position.X, 0, position.Z)).Magnitude <= 200 then
					TrueServerHop(8, 12)
				else
					position = humanoidRootPart.Position
				end
			end
		end

		v107 = v89
		thread = task.spawn(fn19)
		LastTargetHealth = 0

		do
			local v108 = Target
			v104 = thread
			local v109 = v108 and v85(Target.Character)
			v89 = v107

			if v109 then
				LastTargetHealth = Target.Character.Humanoid.Health
			end
		end

		getgenv().MinWaitDmg = nil

		ComboConnection = game.ReplicatedStorage:WaitForChild("Remotes"):FindFirstChild("Combo").OnClientEvent:Connect(function(arg)
			local v108 = Target
			local v109 = arg

			if v108 and v85(Target.Character) then
				LastDmg = tick()

				if LastTargetHealth - Target.Character.Humanoid.Health >= 1500 then
					LastTargetHealth = Target.Character.Humanoid.Health
					local LowHealthTargetCondition = v99("LowHealthTargetCondition")

					if LowHealthTargetCondition and LowHealthTargetCondition.Enable and Target.Character.Humanoid.Health <= Target.Character.Humanoid.MaxHealth * (LowHealthTargetCondition.Health or 50) / 100 and v85() and localPlayer.Character.Humanoid.Health >= localPlayer.Character.Humanoid.MaxHealth * 70 / 100 then
						print(v109, "start waiting")
						getgenv().MinWaitDmg = tick()
					end
				end
			end
		end)

		if not ForceStop then
			if Target then
				print("Current target: ", Target)
				tbl7.Method = v99("NormalMethod") or "Normal"

				while v95(Target) and fn15(Target, StartAttack, StartAttackNear) and not SkipCurrentPlayer and not ForceStop and task.wait() do
					local v111 = table.pack(pcall(function()
						local v111 = v103
						v111()

						if Target and v85(Target.Character) and v85() then
							local flag13 = localPlayer.PlayerGui.Main.PvpDisabled.Visible == true

							if flag13 then
								flag13 = not damopvp

								if flag13 then
									flag13 = true
									damopvp = flag13
									game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp")
									wait(6)
									damopvp = false
								end
							end

							if not RunningSafeMode then
								if v88(Target.Character, localPlayer.Character) <= 200 then
									UseRaceV4()

									if v97("UseRaceV3") then
										pcall(SmartAbilityUse, not v97("SmartUseRaceV3"))
									end

									if not StartAttackNear then
										StartAttackNear = tick()
									end

									tbl7.CanUseSkill = true
								elseif v88(Target.Character, localPlayer.Character) >= 1000 then
									while not v85() do
										task.wait(0.1)
									end
								end

								local flag14 = tbl7.Method == "Normal"
								local v115 = flag14

								if flag14 then
									local minWaitDmg = getgenv().MinWaitDmg
									local flag15 = minWaitDmg

									if minWaitDmg then
										local n_8 = tick() - getgenv().MinWaitDmg
										flag15 = n_8 <= ((v99("LowHealthTargetCondition") or {}).WaitTime or 1.5)
									end

									v115 = flag15
								end

								if v115 then
									print(tick() - getgenv().MinWaitDmg)
									DoTween(v84(Target.Character).CFrame + Vector3.new(0, 100, 0), true)
								elseif localPlayer.Character:FindFirstChild("Stun") then
									if tbl7.ForceMelee and localPlayer.Character.Stun.Value == 0 then
										DoTween(v84(Target.Character).CFrame + Vector3.new(0, 4, 0), true)
									elseif localPlayer.Character.Stun.Value == 0 then
										if Target.Character.HumanoidRootPart.Velocity.Magnitude < 20 then
											DoTween(v84(Target.Character).CFrame + Vector3.new(0, 7, -2) + PredictTween(Target), true)
										else
											DoTween(v84(Target.Character).CFrame + Vector3.new(0, 7, -2) + Target.Character.HumanoidRootPart.Velocity / 3, true)
										end
									end
								else
									DoTween(v84(Target.Character).CFrame + Vector3.new(0, 100, 0), true)
								end
							else
								fn9("IN Safe Mode")
							end
						end
					end))

					local v112 = v111[2]
					_ = v111[1]
					err = v112

					if err then
						print("Auto Bounty Error ", err)
					end
				end
			else
				fn9("No Target Found")
				TrueServerHop(8, 12)
				task.wait(10)
			end

			print(Target)
			local flag13 = not SkipCurrentPlayer
			print(v95(Target), fn15(Target, StartAttack, StartAttackNear), flag13)
			getgenv().MinWaitDmg = nil
			getgenv().CurrentTarget = nil
			RunningSafeMode = false

			if v104 then
				pcall(task.cancel, v104)
				v104 = nil
			end

			if ComboConnection then
				ComboConnection:Disconnect()
				ComboConnection = nil
			end

			if UpdateCondition then
				task.cancel(UpdateCondition)
				UpdateCondition = nil
			end

			if UpdatePosition then
				task.cancel(UpdatePosition)
				UpdatePosition = nil
			end

			if v101 then
				fn9("Stopped Attack Checker")

				pcall(function()
					v101:Disconnect()
					v101 = nil
				end)
			end

			if Target ~= nil then
				print("Current target 2: ", Target)

				if SkipCurrentPlayer then
					v93(Target)
				else
					v94(Target, 120)
				end

				fn9("Dropped target - Hopping to save time")
				TrueServerHop(8, 12)
				task.wait(10)
			else
				fn9("No Target Found")
				TrueServerHop(8, 12)
				task.wait(10)
			end

			tbl7.CanUseSkill = nil
			getgenv().CurrentTarget = nil
			SkipCurrentPlayer = false
			continue
		end
	end

	break
end

return
