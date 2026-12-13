local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local Camera = workspace.CurrentCamera

local old = PlayerGui:FindFirstChild("SuperBlox")
if old then old:Destroy() end

local GUI = Instance.new("ScreenGui")
GUI.Name = "SuperBlox"
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = PlayerGui

GUI:SetAttribute("ESPEnabled", false)
GUI:SetAttribute("ESPRange", 8000)
GUI:SetAttribute("AimbotEnabled", false)
GUI:SetAttribute("AutoFarmLevel", false)
GUI:SetAttribute("AutoFarmMob", false)
GUI:SetAttribute("AutoFarmBoss", false)
GUI:SetAttribute("AutoFarmChest", false)
GUI:SetAttribute("AutoBuyChip", false)
GUI:SetAttribute("AutoRaid", false)
GUI:SetAttribute("AutoSeaBeast", false)
GUI:SetAttribute("AutoFindMirage", false)
GUI:SetAttribute("AutoFindGear", false)
GUI:SetAttribute("AutoStat", false)
GUI:SetAttribute("FarmSea", 1)
GUI:SetAttribute("SelectedRaceTier", "V2")
GUI:SetAttribute("SelectedStat", "Melee")
GUI:SetAttribute("SelectedChip", "Flame")
GUI:SetAttribute("SelectedWeapon", "")
GUI:SetAttribute("SelectedMob", "None")
GUI:SetAttribute("SelectedBoss", "None")
GUI:SetAttribute("SelectedPlayer", "None")

local activeTween = nil
local tweenTargetPos = nil

local seaCatalog = {
	[1] = {
		Mobs = {
			{Name = "Bandit", Pos = CFrame.new(1045, 27, 1560)},
			{Name = "Monkey", Pos = CFrame.new(-1448, 67, 31)},
			{Name = "Gorilla", Pos = CFrame.new(-1129, 40, -525)},
			{Name = "Pirate", Pos = CFrame.new(-1120, 14, 3925)},
			{Name = "Brute", Pos = CFrame.new(-1145, 148, 4310)},
			{Name = "Desert Bandit", Pos = CFrame.new(932, 7, 4484)},
			{Name = "Desert Officer", Pos = CFrame.new(1572, 10, 4373)},
			{Name = "Snow Bandit", Pos = CFrame.new(1350, 120, -1320)},
			{Name = "Snowman", Pos = CFrame.new(1200, 145, -1440)},
			{Name = "Chief Petty Officer", Pos = CFrame.new(-4881, 23, 4285)},
			{Name = "Sky Bandit", Pos = CFrame.new(-4970, 295, -2890)},
			{Name = "Dark Master", Pos = CFrame.new(-5250, 390, -2270)},
			{Name = "Prisoner", Pos = CFrame.new(4875, 5, 736)},
			{Name = "Dangerous Prisoner", Pos = CFrame.new(5200, 5, 650)},
			{Name = "Toga Warrior", Pos = CFrame.new(-1820, 80, -2740)},
			{Name = "Gladiator", Pos = CFrame.new(-3515, 220, -10150)},
			{Name = "Military Soldier", Pos = CFrame.new(-5408, 11, 8456)},
			{Name = "Fishman Warrior", Pos = CFrame.new(60878, 19, 1501)},
			{Name = "Fishman Commando", Pos = CFrame.new(61866, 55, 1655)},
			{Name = "God's Guard", Pos = CFrame.new(-4721, 845, -1951)},
			{Name = "Shanda", Pos = CFrame.new(-7678, 5566, -497)},
			{Name = "Royal Squad", Pos = CFrame.new(-7624, 5605, -4750)},
			{Name = "Galley Pirate", Pos = CFrame.new(5551, 78, 4470)},
			{Name = "Galley Captain", Pos = CFrame.new(5677, 120, 4828)}
		},
		Bosses = {
			{Name = "Gorilla King", Pos = CFrame.new(-1223, 12, -502)},
			{Name = "Bobby", Pos = CFrame.new(-1147, 14, 4166)},
			{Name = "The Saw", Pos = CFrame.new(-784, 76, 1583)},
			{Name = "Greybeard", Pos = CFrame.new(-5041, 24, 4326)},
			{Name = "Vice Admiral", Pos = CFrame.new(-4807, 21, 4360)},
			{Name = "Warden", Pos = CFrame.new(5278, 0, 949)},
			{Name = "Chief Warden", Pos = CFrame.new(5206, 0, 1261)},
			{Name = "Swan", Pos = CFrame.new(5300, 0, 1500)},
			{Name = "Magma Admiral", Pos = CFrame.new(-5693, 18, 8746)},
			{Name = "Fishman Lord", Pos = CFrame.new(61122, 18, 1562)},
			{Name = "Wysper", Pos = CFrame.new(-7927, 5545, -636)},
			{Name = "Thunder God", Pos = CFrame.new(-7749, 5606, -2307)},
			{Name = "Cyborg", Pos = CFrame.new(6138, 10, 3988)}
		}
	},
	[2] = {
		Mobs = {
			{Name = "Raider", Pos = CFrame.new(-728, 52, 2345)},
			{Name = "Mercenary", Pos = CFrame.new(-1004, 80, 1424)},
			{Name = "Swan Pirate", Pos = CFrame.new(978, 122, 1187)},
			{Name = "Factory Staff", Pos = CFrame.new(295, 73, -56)},
			{Name = "Marine Lieutenant", Pos = CFrame.new(-2440, 73, -3217)},
			{Name = "Marine Captain", Pos = CFrame.new(-1869, 73, -3319)},
			{Name = "Zombie", Pos = CFrame.new(-5657, 78, -928)},
			{Name = "Vampire", Pos = CFrame.new(-6033, 7, -1317)},
			{Name = "Snow Trooper", Pos = CFrame.new(-5496, 402, -2955)},
			{Name = "Winter Warrior", Pos = CFrame.new(-6038, 402, -2540)},
			{Name = "Lab Subordinate", Pos = CFrame.new(-5782, 42, -4484)},
			{Name = "Horned Warrior", Pos = CFrame.new(-6341, 15, -5785)},
			{Name = "Magma Ninja", Pos = CFrame.new(-5441, 78, -5957)},
			{Name = "Lava Pirate", Pos = CFrame.new(-5210, 35, -4700)},
			{Name = "Ship Deckhand", Pos = CFrame.new(1040, 125, 32911)},
			{Name = "Ship Engineer", Pos = CFrame.new(919, 125, 32864)},
			{Name = "Ship Steward", Pos = CFrame.new(915, 141, 33080)},
			{Name = "Ship Officer", Pos = CFrame.new(1036, 181, 33315)},
			{Name = "Arctic Warrior", Pos = CFrame.new(6046, 29, -6216)},
			{Name = "Snow Lurker", Pos = CFrame.new(5525, 120, -6800)},
			{Name = "Sea Soldier", Pos = CFrame.new(-3069, 238, -10196)},
			{Name = "Water Fighter", Pos = CFrame.new(-3352, 290, -10520)}
		},
		Bosses = {
			{Name = "Diamond", Pos = CFrame.new(-1569, 198, -315)},
			{Name = "Jeremy", Pos = CFrame.new(2316, 448, 789)},
			{Name = "Fajita", Pos = CFrame.new(-2086, 73, -4208)},
			{Name = "Prison Boss", Pos = CFrame.new(4854, 5, 712)},
			{Name = "Don Swan", Pos = CFrame.new(2286, 15, 963)},
			{Name = "Smoke Admiral", Pos = CFrame.new(-5535, 159, -5304)},
			{Name = "Cursed Captain", Pos = CFrame.new(916, 181, 33359)},
			{Name = "Darkbeard", Pos = CFrame.new(3677, 13, -3231)},
			{Name = "Order", Pos = CFrame.new(-6217, 28, -5053)},
			{Name = "Tide Keeper", Pos = CFrame.new(-3570, 123, -11555)}
		}
	},
	[3] = {
		Mobs = {
			{Name = "Pirate Millionaire", Pos = CFrame.new(-245, 47, 5584)},
			{Name = "Pistol Billionaire", Pos = CFrame.new(-187, 86, 6013)},
			{Name = "Dragon Crew Warrior", Pos = CFrame.new(6301, 52, -1135)},
			{Name = "Dragon Crew Archer", Pos = CFrame.new(6616, 377, -1412)},
			{Name = "Female Islander", Pos = CFrame.new(5308, 28, 401)},
			{Name = "Giant Islander", Pos = CFrame.new(4530, 53, 815)},
			{Name = "Marine Commodore", Pos = CFrame.new(2286, 120, -7500)},
			{Name = "Marine Rear Admiral", Pos = CFrame.new(3606, 160, -6901)},
			{Name = "Fishman Raider", Pos = CFrame.new(-10550, 332, -8766)},
			{Name = "Fishman Captain", Pos = CFrame.new(-10993, 332, -8940)},
			{Name = "Forest Pirate", Pos = CFrame.new(-13274, 332, -7762)},
			{Name = "Mythological Pirate", Pos = CFrame.new(-13508, 470, -6980)},
			{Name = "Jungle Pirate", Pos = CFrame.new(-11975, 332, -10620)},
			{Name = "Musketeer Pirate", Pos = CFrame.new(-13222, 426, -9621)},
			{Name = "Reborn Skeleton", Pos = CFrame.new(-8761, 142, 6064)},
			{Name = "Living Zombie", Pos = CFrame.new(-10149, 139, 5915)},
			{Name = "Demonic Soul", Pos = CFrame.new(-9505, 172, 6158)},
			{Name = "Posessed Mummy", Pos = CFrame.new(-9582, 6, 6205)},
			{Name = "Peanut Scout", Pos = CFrame.new(-2105, 38, -10194)},
			{Name = "Peanut President", Pos = CFrame.new(-2200, 125, -10500)},
			{Name = "Ice Cream Chef", Pos = CFrame.new(-819, 65, -10964)},
			{Name = "Ice Cream Commander", Pos = CFrame.new(-600, 130, -11200)},
			{Name = "Cookie Crafter", Pos = CFrame.new(-2377, 38, -12126)},
			{Name = "Cake Guard", Pos = CFrame.new(-1500, 38, -12400)},
			{Name = "Baking Staff", Pos = CFrame.new(-1928, 38, -12886)},
			{Name = "Head Baker", Pos = CFrame.new(-2217, 83, -12869)},
			{Name = "Cocoa Warrior", Pos = CFrame.new(115, 73, -12256)},
			{Name = "Chocolate Bar Battler", Pos = CFrame.new(745, 78, -12550)},
			{Name = "Sweet Thief", Pos = CFrame.new(165, 77, -12775)},
			{Name = "Candy Rebel", Pos = CFrame.new(134, 77, -13445)},
			{Name = "Candy Pirate", Pos = CFrame.new(-1310, 73, -14422)},
			{Name = "Snow Demon", Pos = CFrame.new(-836, 214, -14325)},
			{Name = "Isle Outlaw", Pos = CFrame.new(-16479, 58, -300)},
			{Name = "Island Boy", Pos = CFrame.new(-16900, 80, -180)},
			{Name = "Sun-kissed Warrior", Pos = CFrame.new(-16350, 110, 1050)},
			{Name = "Isle Champion", Pos = CFrame.new(-16650, 115, 1120)}
		},
		Bosses = {
			{Name = "Stone", Pos = CFrame.new(-1049, 40, 6791)},
			{Name = "Island Empress", Pos = CFrame.new(5730, 601, 199)},
			{Name = "Kilo Admiral", Pos = CFrame.new(2864, 423, -7202)},
			{Name = "Captain Elephant", Pos = CFrame.new(-13376, 431, -8368)},
			{Name = "Beautiful Pirate", Pos = CFrame.new(5310, 22, 142)},
			{Name = "Cake Queen", Pos = CFrame.new(-709, 381, -11150)},
			{Name = "Longma", Pos = CFrame.new(-10238, 389, -9549)},
			{Name = "Soul Reaper", Pos = CFrame.new(-9516, 315, 6078)},
			{Name = "rip_indra True Form", Pos = CFrame.new(-5344, 423, -2735)}
		}
	}
}

local function new(class, props, parent)
	local obj = Instance.new(class)
	for k, v in pairs(props) do
		obj[k] = v
	end
	obj.Parent = parent
	return obj
end

local function corner(obj, radius)
	new("UICorner", {CornerRadius = UDim.new(0, radius)}, obj)
end

local function stroke(obj, color, thickness)
	new("UIStroke", {
		Color = color or Color3.fromRGB(92, 86, 138),
		Thickness = thickness or 1
	}, obj)
end

local accent = Color3.fromRGB(132, 94, 255)
local accentSoft = Color3.fromRGB(88, 66, 196)
local dark = Color3.fromRGB(14, 15, 24)
local panel = Color3.fromRGB(23, 25, 39)
local card = Color3.fromRGB(34, 37, 56)
local white = Color3.fromRGB(244, 245, 255)
local muted = Color3.fromRGB(168, 173, 204)

local function getActualSea()
	if game.PlaceId == 2753915549 then
		return 1
	elseif game.PlaceId == 4442272183 then
		return 2
	elseif game.PlaceId == 7449423635 then
		return 3
	end
	local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
	if worldOrigin then
		if worldOrigin:FindFirstChild("SeaBeastSpawns") or (workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("MysticIsland")) then
			return 3
		end
	end
	return 2
end

GUI:SetAttribute("FarmSea", getActualSea())

local function getSelectedFarmSea()
	local s = tonumber(GUI:GetAttribute("FarmSea")) or 1
	if not seaCatalog[s] then
		s = 1
	end
	return s
end

local function getRoot()
	local char = Player.Character
	return char and char:FindFirstChild("HumanoidRootPart")
end

local function getOtherPlayerNames()
	local names = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= Player then
			table.insert(names, p.Name)
		end
	end
	table.sort(names)
	if #names == 0 then
		table.insert(names, "None")
	end
	return names
end

local function getSelectedTargetPlayer()
	local targetName = GUI:GetAttribute("SelectedPlayer")
	if not targetName or targetName == "None" then return nil end
	local p = Players:FindFirstChild(targetName)
	if p and p ~= Player and p.Character then
		return p
	end
	return nil
end

local function anyAutoActive()
	return GUI:GetAttribute("AutoFarmLevel")
		or GUI:GetAttribute("AutoFarmMob")
		or GUI:GetAttribute("AutoFarmBoss")
		or GUI:GetAttribute("AutoFarmChest")
		or GUI:GetAttribute("AutoRaid")
		or GUI:GetAttribute("AutoSeaBeast")
		or GUI:GetAttribute("AutoFindMirage")
		or GUI:GetAttribute("AutoFindGear")
end

local function anyCombatActive()
	return GUI:GetAttribute("AutoFarmLevel")
		or GUI:GetAttribute("AutoFarmMob")
		or GUI:GetAttribute("AutoFarmBoss")
		or GUI:GetAttribute("AutoRaid")
		or GUI:GetAttribute("AutoSeaBeast")
end

local function cancelMoveTween()
	if activeTween then
		pcall(function() activeTween:Cancel() end)
		activeTween = nil
	end
	tweenTargetPos = nil
end

local function ensureHoverBody(root)
	if not root then return end
	local bv = root:FindFirstChild("SuperBloxHover")
	if not bv then
		bv = Instance.new("BodyVelocity")
		bv.Name = "SuperBloxHover"
		bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
		bv.Velocity = Vector3.zero
		bv.Parent = root
	end
end

local function removeHoverBody(root)
	if not root then return end
	local bv = root:FindFirstChild("SuperBloxHover")
	if bv then bv:Destroy() end
end

local function hoverAboveTarget(targetRoot, heightOffset, speed)
	heightOffset = heightOffset or 22
	speed = speed or 310
	local root = getRoot()
	if not root or not targetRoot then return end

	local hoverPos = targetRoot.Position + Vector3.new(0, heightOffset, 0)
	local lookPos = targetRoot.Position
	local desiredCF = CFrame.lookAt(hoverPos, lookPos)

	ensureHoverBody(root)
	local dist = (hoverPos - root.Position).Magnitude

	if dist <= 16 then
		cancelMoveTween()
		root.CFrame = desiredCF
		return
	end

	if not activeTween or not tweenTargetPos or (tweenTargetPos - hoverPos).Magnitude > 22 then
		cancelMoveTween()
		tweenTargetPos = hoverPos
		local info = TweenInfo.new(math.max(dist / speed, 0.05), Enum.EasingStyle.Linear)
		activeTween = TweenService:Create(root, info, {CFrame = desiredCF})
		activeTween:Play()
	end
end

local function moveToCFrame(targetCF, speed)
	speed = speed or 300
	local root = getRoot()
	if not root or not targetCF then return end

	ensureHoverBody(root)
	local dist = (targetCF.Position - root.Position).Magnitude

	if dist <= 18 then
		cancelMoveTween()
		root.CFrame = targetCF
		return
	end

	if not activeTween or not tweenTargetPos or (tweenTargetPos - targetCF.Position).Magnitude > 22 then
		cancelMoveTween()
		tweenTargetPos = targetCF.Position
		local info = TweenInfo.new(math.max(dist / speed, 0.05), Enum.EasingStyle.Linear)
		activeTween = TweenService:Create(root, info, {CFrame = targetCF})
		activeTween:Play()
	end
end

local function teleToPlayer()
	local targetPlayer = getSelectedTargetPlayer()
	local root = getRoot()
	if not targetPlayer or not root then return end
	local tRoot = targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
	if tRoot then
		cancelMoveTween()
		root.CFrame = tRoot.CFrame * CFrame.new(0, 3, 4)
	end
end

local function findMiragePart()
	local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
	local locs = worldOrigin and worldOrigin:FindFirstChild("Locations")
	if locs then
		for _, child in ipairs(locs:GetChildren()) do
			local lower = string.lower(child.Name)
			if string.find(lower, "mirage") or string.find(lower, "mystic") then
				if child:IsA("BasePart") then
					return child
				elseif child:IsA("Model") and child.PrimaryPart then
					return child.PrimaryPart
				end
			end
		end
	end
	local mapFolder = workspace:FindFirstChild("Map")
	local mystic = mapFolder and mapFolder:FindFirstChild("MysticIsland")
	if mystic then
		if mystic:IsA("BasePart") then return mystic end
		for _, d in ipairs(mystic:GetDescendants()) do
			if d:IsA("BasePart") then return d end
		end
	end
	return nil
end

local function findGearPart()
	local candidates = {}
	local searchRoots = {}
	local mapFolder = workspace:FindFirstChild("Map")
	if mapFolder and mapFolder:FindFirstChild("MysticIsland") then
		table.insert(searchRoots, mapFolder.MysticIsland)
	end
	table.insert(searchRoots, workspace)

	for _, rootObj in ipairs(searchRoots) do
		for _, obj in ipairs(rootObj:GetDescendants()) do
			if obj:IsA("BasePart") then
				local lower = string.lower(obj.Name)
				local isGearName = string.find(lower, "gear") or string.find(lower, "bluegear") or string.find(lower, "lever")
				local isGlowObj = obj.Material == Enum.Material.Neon and (
					string.find(lower, "mystic")
					or string.find(lower, "gear")
					or string.find(lower, "glow")
					or string.find(lower, "light")
					or (obj.Parent and string.find(string.lower(obj.Parent.Name), "mystic"))
				)
				if isGearName or isGlowObj then
					table.insert(candidates, obj)
				end
			end
		end
		if #candidates > 0 then break end
	end

	local root = getRoot()
	if not root or #candidates == 0 then return candidates[1] end

	local best = candidates[1]
	local bestDist = (best.Position - root.Position).Magnitude
	for i = 2, #candidates do
		local d = (candidates[i].Position - root.Position).Magnitude
		if d < bestDist then
			bestDist = d
			best = candidates[i]
		end
	end
	return best
end

local function triggerRaceAction(tier)
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local commF = remotes and remotes:FindFirstChild("CommF_")
	if commF then
		if tier == "V2" then
			pcall(function() commF:InvokeServer("Alchemist", "1") end)
			pcall(function() commF:InvokeServer("Alchemist", "2") end)
			pcall(function() commF:InvokeServer("Alchemist", "3") end)
		elseif tier == "V3" then
			pcall(function() commF:InvokeServer("Wenlocktoad", "1") end)
			pcall(function() commF:InvokeServer("Wenlocktoad", "2") end)
			pcall(function() commF:InvokeServer("Wenlocktoad", "3") end)
		elseif tier == "V4" then
			pcall(function() commF:InvokeServer("Awakener", "Check") end)
			pcall(function() commF:InvokeServer("Awakener", "Awaken") end)
			pcall(function() commF:InvokeServer("Awakener", "AwakenTrue") end)
		end
	end

	local root = getRoot()
	if root then
		for _, obj in ipairs(workspace:GetDescendants()) do
			if obj:IsA("ProximityPrompt") then
				local pPart = obj.Parent
				if pPart and pPart:IsA("BasePart") and (pPart.Position - root.Position).Magnitude <= 28 then
					pcall(function()
						fireproximityprompt(obj)
					end)
				end
			end
		end
	end
end

local function refreshPlayerESP()
	local enabled = GUI:GetAttribute("ESPEnabled")
	local maxRange = tonumber(GUI:GetAttribute("ESPRange")) or 8000
	local root = getRoot()

	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= Player and p.Character then
			local h = p.Character:FindFirstChild("SuperBloxHighlight")
			local tRoot = p.Character:FindFirstChild("HumanoidRootPart")
			local inRange = true
			if root and tRoot then
				inRange = (tRoot.Position - root.Position).Magnitude <= maxRange
			end

			if enabled and inRange then
				if not h then
					h = Instance.new("Highlight")
					h.Name = "SuperBloxHighlight"
					h.FillColor = accent
					h.OutlineColor = white
					h.FillTransparency = 0.55
					h.OutlineTransparency = 0.1
					h.Parent = p.Character
				end
			elseif h then
				h:Destroy()
			end
		end
	end
end

RunService.Stepped:Connect(function()
	local char = Player.Character
	local root = getRoot()
	if not char or not root then return end

	if anyAutoActive() then
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
		ensureHoverBody(root)
	else
		cancelMoveTween()
		removeHoverBody(root)
	end
end)

local function equipWeapon(weaponName)
	local char = Player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local backpack = Player:FindFirstChild("Backpack")
	if not char or not hum or not backpack then return end

	if char:FindFirstChildOfClass("Tool") then return end

	if weaponName and weaponName ~= "" then
		local tool = backpack:FindFirstChild(weaponName)
		if tool then
			hum:EquipTool(tool)
			return
		end
	end

	local firstTool = backpack:FindFirstChildOfClass("Tool")
	if firstTool then
		hum:EquipTool(firstTool)
	end
end

local function useSkill(keyCode)
	pcall(function()
		VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
		task.wait(0.08)
		VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
	end)
end

local function isValidHostile(model)
	if not model or not model:IsA("Model") then return false end
	if Players:GetPlayerFromCharacter(model) then return false end
	local hum = model:FindFirstChildOfClass("Humanoid")
	local mRoot = model:FindFirstChild("HumanoidRootPart")
	if not hum or not mRoot or hum.Health <= 0 then return false end
	if model:FindFirstChildOfClass("Dialog") or mRoot:FindFirstChildOfClass("Dialog") then
		return false
	end
	local lower = string.lower(model.Name)
	if string.find(lower, "npc")
		or string.find(lower, "dealer")
		or string.find(lower, "quest")
		or string.find(lower, "scientist")
		or string.find(lower, "plokster")
		or string.find(lower, "citizen")
		or string.find(lower, "villager")
		or string.find(lower, "bartender") then
		return false
	end
	return true
end

local function isBossModel(model)
	if not isValidHostile(model) then return false end
	local hum = model:FindFirstChildOfClass("Humanoid")
	if hum and hum.MaxHealth >= 8000 then
		return true
	end
	if string.find(model.Name, "%[Boss%]") or string.find(model.Name, "%[Raid Boss%]") then
		return true
	end
	return false
end

local function applyHighHitbox(model, sizeVal)
	if not model then return end
	sizeVal = sizeVal or 220
	for _, part in ipairs(model:GetChildren()) do
		if part:IsA("BasePart") and part.Name ~= "Head" then
			part.CanCollide = false
			part.Massless = true
			part.Size = Vector3.new(sizeVal, sizeVal, sizeVal)
		end
	end
end

local function expandWeaponReach(tool)
	if not tool then return end
	for _, part in ipairs(tool:GetDescendants()) do
		if part:IsA("BasePart") then
			part.Massless = true
			part.CanCollide = false
			if part.Name == "Handle" or part:FindFirstChildOfClass("TouchTransmitter") then
				part.Size = Vector3.new(120, 120, 120)
			end
		end
	end
end

local function triggerM1Attack()
	equipWeapon(GUI:GetAttribute("SelectedWeapon"))
	local char = Player.Character
	local tool = char and char:FindFirstChildOfClass("Tool")
	if tool then
		expandWeaponReach(tool)
		pcall(function() tool:Activate() end)
	end
	pcall(function()
		VirtualInputManager:SendMouseButtonEvent(640, 360, 0, true, game, 1)
		task.wait(0.05)
		VirtualInputManager:SendMouseButtonEvent(640, 360, 0, false, game, 1)
	end)
	pcall(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton1(Vector2.new(640, 360))
	end)
end

task.spawn(function()
	while task.wait(0.45) do
		if anyCombatActive() then
			pcall(triggerM1Attack)
		end
	end
end)

task.spawn(function()
	while task.wait(0.6) do
		pcall(refreshPlayerESP)
	end
end)

local function getMobPosInSea(sea, mobName)
	local data = seaCatalog[sea]
	if data and data.Mobs then
		for _, item in ipairs(data.Mobs) do
			if item.Name == mobName then
				return item.Pos
			end
		end
	end
	return nil
end

local function getBossPosInSea(sea, bossName)
	local data = seaCatalog[sea]
	if data and data.Bosses then
		for _, item in ipairs(data.Bosses) do
			if item.Name == bossName then
				return item.Pos
			end
		end
	end
	return nil
end

local function getQuestByLevel(lvl)
	local sea = getSelectedFarmSea()
	if sea == 1 then
		if lvl <= 9 then
			return {MobName = "Bandit", QuestName = "BanditQuest1", QuestLevel = 1, QuestPos = CFrame.new(1059, 15, 1550), MobPos = CFrame.new(1045, 27, 1560)}
		elseif lvl <= 14 then
			return {MobName = "Monkey", QuestName = "JungleQuest", QuestLevel = 1, QuestPos = CFrame.new(-1598, 36, 153), MobPos = CFrame.new(-1448, 67, 31)}
		elseif lvl <= 29 then
			return {MobName = "Gorilla", QuestName = "JungleQuest", QuestLevel = 2, QuestPos = CFrame.new(-1598, 36, 153), MobPos = CFrame.new(-1129, 40, -525)}
		elseif lvl <= 59 then
			return {MobName = "Pirate", QuestName = "BuggyQuest1", QuestLevel = 1, QuestPos = CFrame.new(-1141, 4, 3828), MobPos = CFrame.new(-1120, 14, 3925)}
		end
	elseif sea == 2 then
		if lvl <= 724 then
			return {MobName = "Raider", QuestName = "Area1Quest", QuestLevel = 1, QuestPos = CFrame.new(-429, 71, 1836), MobPos = CFrame.new(-728, 52, 2345)}
		elseif lvl <= 774 then
			return {MobName = "Mercenary", QuestName = "Area1Quest", QuestLevel = 2, QuestPos = CFrame.new(-429, 71, 1836), MobPos = CFrame.new(-1004, 80, 1424)}
		elseif lvl <= 799 then
			return {MobName = "Swan Pirate", QuestName = "Area2Quest", QuestLevel = 1, QuestPos = CFrame.new(633, 73, 918), MobPos = CFrame.new(978, 122, 1187)}
		end
	elseif sea == 3 then
		if lvl <= 1524 then
			return {MobName = "Pirate Millionaire", QuestName = "PiratePortQuest", QuestLevel = 1, QuestPos = CFrame.new(-290, 42, 5580), MobPos = CFrame.new(-245, 47, 5584)}
		else
			return {MobName = "Isle Outlaw", QuestName = "TikiQuest1", QuestLevel = 1, QuestPos = CFrame.new(-16547, 56, -172), MobPos = CFrame.new(-16479, 58, -300)}
		end
	end
	return nil
end

local function findNearestHostile(filterName, maxRange, originPos, allowBoss)
	local root = getRoot()
	local refPos = originPos or (root and root.Position)
	if not refPos then return nil end

	local bestMob = nil
	local shortest = maxRange or math.huge
	local enemies = workspace:FindFirstChild("Enemies")
	if enemies then
		for _, mob in ipairs(enemies:GetChildren()) do
			if isValidHostile(mob) and (allowBoss or not isBossModel(mob)) and (not filterName or mob.Name == filterName) then
				local mRoot = mob:FindFirstChild("HumanoidRootPart")
				if mRoot then
					local d = (mRoot.Position - refPos).Magnitude
					if d < shortest then
						shortest = d
						bestMob = mob
					end
				end
			end
		end
	end
	return bestMob
end

task.spawn(function()
	while task.wait(0.2) do
		if GUI:GetAttribute("AutoFarmLevel") then
			pcall(function()
				local dataStats = Player:FindFirstChild("Data")
				local lvlObj = dataStats and dataStats:FindFirstChild("Level")
				local root = getRoot()
				if not lvlObj or not root then return end

				local qData = getQuestByLevel(lvlObj.Value)
				local questGui = Player.PlayerGui:FindFirstChild("Main")
					and Player.PlayerGui.Main:FindFirstChild("Quest")

				if qData and questGui and not questGui.Visible then
					moveToCFrame(qData.QuestPos, 300)
					if (qData.QuestPos.Position - root.Position).Magnitude <= 16 then
						local remotes = ReplicatedStorage:FindFirstChild("Remotes")
						if remotes and remotes:FindFirstChild("CommF_") then
							remotes.CommF_:InvokeServer("StartQuest", qData.QuestName, qData.QuestLevel)
						end
					end
					return
				end

				local targetMob = findNearestHostile(qData and qData.MobName or nil, qData and 2500 or 900, root.Position, false)
				if targetMob then
					applyHighHitbox(targetMob, 220)
					hoverAboveTarget(targetMob.HumanoidRootPart, 22, 310)
				elseif qData then
					moveToCFrame(qData.MobPos * CFrame.new(0, 22, 0), 300)
				end
			end)
		end
	end
end)

task.spawn(function()
	while task.wait(0.2) do
		if GUI:GetAttribute("AutoFarmMob") then
			pcall(function()
				local chosenMob = GUI:GetAttribute("SelectedMob")
				local root = getRoot()
				if not chosenMob or chosenMob == "None" or not root then return end

				local targetMob = findNearestHostile(chosenMob, 1800, root.Position, false)
				if targetMob then
					applyHighHitbox(targetMob, 220)
					hoverAboveTarget(targetMob.HumanoidRootPart, 22, 310)
				else
					local spotCF = getMobPosInSea(getSelectedFarmSea(), chosenMob)
					if spotCF then
						moveToCFrame(spotCF * CFrame.new(0, 22, 0), 300)
					end
				end
			end)
		end
	end
end)

task.spawn(function()
	while task.wait(0.2) do
		if GUI:GetAttribute("AutoFarmBoss") then
			pcall(function()
				local chosenBoss = GUI:GetAttribute("SelectedBoss")
				local root = getRoot()
				if not root then return end

				local targetBoss = nil
				if chosenBoss and chosenBoss ~= "None" then
					targetBoss = findNearestHostile(chosenBoss, 4500, root.Position, true)
				else
					targetBoss = findNearestHostile(nil, 4500, root.Position, true)
				end

				if targetBoss then
					applyHighHitbox(targetBoss, 220)
					hoverAboveTarget(targetBoss.HumanoidRootPart, 24, 310)
				elseif chosenBoss and chosenBoss ~= "None" then
					local spotCF = getBossPosInSea(getSelectedFarmSea(), chosenBoss)
					if spotCF then
						moveToCFrame(spotCF * CFrame.new(0, 24, 0), 300)
					end
				end
			end)
		end
	end
end)

task.spawn(function()
	while task.wait(0.2) do
		if GUI:GetAttribute("AutoFarmChest") then
			pcall(function()
				local root = getRoot()
				if not root then return end

				local nearestChest = nil
				local shortest = math.huge
				for _, obj in ipairs(workspace:GetDescendants()) do
					if obj:IsA("BasePart") and obj.Parent and string.find(string.lower(obj.Name), "chest") then
						if obj:FindFirstChildOfClass("TouchTransmitter") or obj.Transparency < 1 then
							local d = (obj.Position - root.Position).Magnitude
							if d < shortest then
								shortest = d
								nearestChest = obj
							end
						end
					end
				end

				if nearestChest then
					moveToCFrame(nearestChest.CFrame, 300)
					if shortest <= 16 and typeof(firetouchinterest) == "function" then
						firetouchinterest(root, nearestChest, 0)
						firetouchinterest(root, nearestChest, 1)
					end
				end
			end)
		end
	end
end)

task.spawn(function()
	while task.wait(1.2) do
		if GUI:GetAttribute("AutoBuyChip") then
			pcall(function()
				local chipName = GUI:GetAttribute("SelectedChip") or "Flame"
				local remotes = ReplicatedStorage:FindFirstChild("Remotes")
				if remotes and remotes:FindFirstChild("CommF_") then
					remotes.CommF_:InvokeServer("RaidsNpc", "Select", chipName)
				end
			end)
		end
	end
end)

task.spawn(function()
	while task.wait(0.2) do
		if GUI:GetAttribute("AutoRaid") then
			pcall(function()
				local root = getRoot()
				if not root then return end

				local targetMob = findNearestHostile(nil, 1500, root.Position, true)
				if targetMob then
					applyHighHitbox(targetMob, 220)
					hoverAboveTarget(targetMob.HumanoidRootPart, 22, 310)
				else
					local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
					local locs = worldOrigin and worldOrigin:FindFirstChild("Locations")
					if locs then
						for i = 5, 1, -1 do
							local isl = locs:FindFirstChild("Island " .. i)
							if isl and isl:IsA("BasePart") then
								moveToCFrame(isl.CFrame * CFrame.new(0, 50, 0), 300)
								break
							end
						end
					end
				end
			end)
		end
	end
end)

task.spawn(function()
	while task.wait(0.35) do
		if GUI:GetAttribute("AutoSeaBeast") then
			pcall(function()
				local seaBeasts = workspace:FindFirstChild("SeaBeasts")
				if not seaBeasts then return end

				for _, sb in ipairs(seaBeasts:GetChildren()) do
					local sbRoot = sb:FindFirstChild("HumanoidRootPart") or sb:FindFirstChildWhichIsA("BasePart")
					local hp = sb:FindFirstChild("Health")
					if sbRoot and (not hp or hp.Value > 0) then
						applyHighHitbox(sb, 220)
						hoverAboveTarget(sbRoot, 34, 310)
						useSkill(Enum.KeyCode.Z)
						useSkill(Enum.KeyCode.X)
						useSkill(Enum.KeyCode.C)
						break
					end
				end
			end)
		end
	end
end)

task.spawn(function()
	while task.wait(0.75) do
		if GUI:GetAttribute("AutoFindMirage") then
			pcall(function()
				local miragePart = findMiragePart()
				if miragePart then
					moveToCFrame(miragePart.CFrame * CFrame.new(0, 145, 0), 310)
				end
			end)
		end

		if GUI:GetAttribute("AutoFindGear") then
			pcall(function()
				local gearPart = findGearPart()
				if gearPart then
					moveToCFrame(gearPart.CFrame * CFrame.new(0, 4, 0), 310)
				end
			end)
		end
	end
end)

task.spawn(function()
	while task.wait(0.5) do
		if GUI:GetAttribute("AutoStat") then
			pcall(function()
				local statName = GUI:GetAttribute("SelectedStat") or "Melee"
				local remotes = ReplicatedStorage:FindFirstChild("Remotes")
				if remotes and remotes:FindFirstChild("CommF_") then
					remotes.CommF_:InvokeServer("AddPoint", statName, 1)
				end
			end)
		end
	end
end)

local Toggle = new("TextButton", {
	Name = "OpenButton",
	Size = UDim2.fromOffset(60, 60),
	Position = UDim2.new(0, 24, 0.44, 0),
	BackgroundColor3 = accent,
	Text = "SB",
	TextColor3 = white,
	TextSize = 21,
	Font = Enum.Font.GothamBlack,
	AutoButtonColor = true
}, GUI)
corner(Toggle, 50)
stroke(Toggle, Color3.fromRGB(205, 190, 255), 1.5)

local Main = new("Frame", {
	Name = "Main",
	Size = UDim2.fromOffset(680, 445),
	Position = UDim2.new(0.5, -340, 0.5, -222),
	BackgroundColor3 = dark,
	Visible = false
}, GUI)
corner(Main, 16)
stroke(Main, accent, 1.5)

local Top = new("Frame", {
	Size = UDim2.new(1, 0, 0, 58),
	BackgroundColor3 = panel
}, Main)
corner(Top, 16)
stroke(Top, Color3.fromRGB(58, 56, 92), 1)

new("TextLabel", {
	BackgroundTransparency = 1,
	Position = UDim2.fromOffset(20, 0),
	Size = UDim2.fromOffset(420, 58),
	Text = "SUPER BLOX  |  SEA " .. tostring(getActualSea()),
	TextColor3 = white,
	TextSize = 18,
	Font = Enum.Font.GothamBlack,
	TextXAlignment = Enum.TextXAlignment.Left
}, Top)

local Close = new("TextButton", {
	Size = UDim2.fromOffset(38, 36),
	Position = UDim2.new(1, -50, 0, 11),
	BackgroundColor3 = Color3.fromRGB(205, 62, 82),
	Text = "x",
	TextColor3 = white,
	TextSize = 22,
	Font = Enum.Font.GothamBold
}, Top)
corner(Close, 10)

local Sidebar = new("Frame", {
	Position = UDim2.fromOffset(14, 72),
	Size = UDim2.new(0, 152, 1, -86),
	BackgroundColor3 = panel
}, Main)
corner(Sidebar, 12)
stroke(Sidebar, Color3.fromRGB(48, 50, 76), 1)

local Content = new("Frame", {
	Position = UDim2.fromOffset(178, 72),
	Size = UDim2.new(1, -192, 1, -86),
	BackgroundColor3 = panel
}, Main)
corner(Content, 12)
stroke(Content, Color3.fromRGB(48, 50, 76), 1)

local PageTitle = new("TextLabel", {
	Position = UDim2.fromOffset(18, 12),
	Size = UDim2.new(1, -36, 0, 34),
	BackgroundTransparency = 1,
	Text = "Overview",
	TextColor3 = white,
	TextSize = 20,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left
}, Content)

new("Frame", {
	Position = UDim2.fromOffset(18, 49),
	Size = UDim2.new(1, -36, 0, 1),
	BackgroundColor3 = Color3.fromRGB(62, 64, 96),
	BorderSizePixel = 0
}, Content)

local PageBody = new("ScrollingFrame", {
	Position = UDim2.fromOffset(18, 58),
	Size = UDim2.new(1, -36, 1, -72),
	BackgroundTransparency = 1,
	ScrollBarThickness = 4,
	ScrollBarImageColor3 = accent,
	CanvasSize = UDim2.fromOffset(0, 560)
}, Content)

local function clearPage()
	for _, v in ipairs(PageBody:GetChildren()) do
		v:Destroy()
	end
end

local function label(text, y, color)
	return new("TextLabel", {
		Position = UDim2.fromOffset(4, y),
		Size = UDim2.new(1, -12, 0, 28),
		BackgroundTransparency = 1,
		Text = text,
		TextColor3 = color or muted,
		TextSize = 14,
		Font = Enum.Font.GothamMedium,
		TextXAlignment = Enum.TextXAlignment.Left
	}, PageBody)
end

local function makeButton(text, y, callback, activeColor)
	local b = new("TextButton", {
		Position = UDim2.fromOffset(4, y),
		Size = UDim2.new(1, -12, 0, 38),
		BackgroundColor3 = activeColor or card,
		Text = text,
		TextColor3 = white,
		TextSize = 13,
		Font = Enum.Font.GothamSemibold
	}, PageBody)
	corner(b, 9)
	stroke(b, Color3.fromRGB(72, 74, 112), 1)
	b.MouseButton1Click:Connect(function()
		callback(b)
	end)
	return b
end

local function makeToggle(title, attrName, y)
	local function formatText(state)
		return title .. ": " .. (state and "ON" or "OFF")
	end

	local initState = GUI:GetAttribute(attrName)
	local btn
	btn = makeButton(formatText(initState), y, function(b)
		local nextState = not GUI:GetAttribute(attrName)
		GUI:SetAttribute(attrName, nextState)
		if attrName == "ESPEnabled" then
			refreshPlayerESP()
		end
		if not nextState and not anyAutoActive() then
			cancelMoveTween()
		end
		b.Text = formatText(nextState)
		b.BackgroundColor3 = nextState and accentSoft or card
	end, initState and accentSoft or card)

	return btn
end

local function makeSlider(title, y, minValue, maxValue, defaultValue, callback)
	local lbl = label(title .. ": " .. tostring(defaultValue), y, white)
	local bar = new("TextButton", {
		Position = UDim2.fromOffset(4, y + 32),
		Size = UDim2.new(1, -12, 0, 12),
		BackgroundColor3 = Color3.fromRGB(54, 57, 82),
		Text = "",
		AutoButtonColor = false
	}, PageBody)
	corner(bar, 8)

	local ratio = math.clamp((defaultValue - minValue) / math.max(maxValue - minValue, 1), 0, 1)
	local fill = new("Frame", {
		Size = UDim2.new(ratio, 0, 1, 0),
		BackgroundColor3 = accent
	}, bar)
	corner(fill, 8)

	local dragging = false
	local function update(x)
		local percent = math.clamp(
			(x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1
		)
		local value = math.floor(minValue + percent * (maxValue - minValue))
		fill.Size = UDim2.new(percent, 0, 1, 0)
		lbl.Text = title .. ": " .. tostring(value)
		callback(value)
	end

	bar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			update(input.Position.X)
		end
	end)

	UIS.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch) then
			update(input.Position.X)
		end
	end)

	UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
end

local WalkSpeed = 16
local JumpPower = 50

local function applyMovement()
	local char = Player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.WalkSpeed = WalkSpeed
		hum.UseJumpPower = true
		hum.JumpPower = JumpPower
	end
end

local function getMobNamesForSea(sea)
	local data = seaCatalog[sea]
	local names = {}
	if data and data.Mobs then
		for _, item in ipairs(data.Mobs) do
			table.insert(names, item.Name)
		end
	end
	if #names == 0 then
		table.insert(names, "None")
	end
	return names
end

local function getBossNamesForSea(sea)
	local data = seaCatalog[sea]
	local names = {}
	if data and data.Bosses then
		for _, item in ipairs(data.Bosses) do
			table.insert(names, item.Name)
		end
	end
	if #names == 0 then
		table.insert(names, "None")
	end
	return names
end

local pages = {
	"Overview",
	"Combat",
	"Movement",
	"ESP",
	"Auto Farm",
	"Sea",
	"Race",
	"Raid",
	"Stats",
	"Chest",
	"Settings"
}

local raceTiers = {"V2", "V3", "V4"}
local chipList = {"Flame", "Ice", "Quake", "Light", "Dark", "Spider", "Rumble", "Magma", "Buddha", "Dough"}
local statList = {"Melee", "Defense", "Sword", "Gun", "Demon Fruit"}

local function showPage(name)
	PageTitle.Text = name
	clearPage()

	if name == "Overview" then
		label("Current Sea: Sea " .. tostring(getActualSea()), 4, white)
		label("Player: " .. Player.Name, 36)
		label("Overhead Hover + High Hitbox: 220 Studs", 68)
		label("FPS: Measuring...", 100, white).Name = "FPSLabel"

	elseif name == "Auto Farm" then
		local curSea = getSelectedFarmSea()
		local mobList = getMobNamesForSea(curSea)
		local bossList = getBossNamesForSea(curSea)

		local curMob = GUI:GetAttribute("SelectedMob")
		if not table.find(mobList, curMob) then
			curMob = mobList[1] or "None"
			GUI:SetAttribute("SelectedMob", curMob)
		end

		local curBoss = GUI:GetAttribute("SelectedBoss")
		if not table.find(bossList, curBoss) then
			curBoss = bossList[1] or "None"
			GUI:SetAttribute("SelectedBoss", curBoss)
		end

		makeButton("Select Sea: Sea " .. tostring(curSea), 4, function()
			local nextSea = (getSelectedFarmSea() % 3) + 1
			GUI:SetAttribute("FarmSea", nextSea)
			local mNames = getMobNamesForSea(nextSea)
			local bNames = getBossNamesForSea(nextSea)
			GUI:SetAttribute("SelectedMob", mNames[1] or "None")
			GUI:SetAttribute("SelectedBoss", bNames[1] or "None")
			showPage("Auto Farm")
		end, accentSoft)

		makeToggle("Auto Farm Level", "AutoFarmLevel", 48)

		makeButton("NPC / Mob (Sea " .. tostring(curSea) .. "): " .. curMob, 92, function(b)
			local list = getMobNamesForSea(getSelectedFarmSea())
			local idx = table.find(list, GUI:GetAttribute("SelectedMob")) or 0
			local nextMob = list[(idx % #list) + 1]
			GUI:SetAttribute("SelectedMob", nextMob)
			b.Text = "NPC / Mob (Sea " .. tostring(getSelectedFarmSea()) .. "): " .. nextMob
		end)
		makeToggle("Auto Farm Selected Mob", "AutoFarmMob", 136)

		makeButton("Boss (Sea " .. tostring(curSea) .. "): " .. curBoss, 180, function(b)
			local list = getBossNamesForSea(getSelectedFarmSea())
			local idx = table.find(list, GUI:GetAttribute("SelectedBoss")) or 0
			local nextBoss = list[(idx % #list) + 1]
			GUI:SetAttribute("SelectedBoss", nextBoss)
			b.Text = "Boss (Sea " .. tostring(getSelectedFarmSea()) .. "): " .. nextBoss
		end)
		makeToggle("Auto Farm Boss", "AutoFarmBoss", 224)

	elseif name == "Combat" then
		local curWep = GUI:GetAttribute("SelectedWeapon")
		label("Weapon: " .. (curWep ~= "" and curWep or "Auto"), 4, white)
		makeButton("Set Held Weapon", 36, function(b)
			local char = Player.Character
			local tool = char and char:FindFirstChildOfClass("Tool")
			if tool then
				GUI:SetAttribute("SelectedWeapon", tool.Name)
				b.Text = "Selected: " .. tool.Name
			else
				b.Text = "Hold a weapon first"
			end
		end)

		local pList = getOtherPlayerNames()
		local curTarget = GUI:GetAttribute("SelectedPlayer")
		if not table.find(pList, curTarget) then
			curTarget = pList[1] or "None"
			GUI:SetAttribute("SelectedPlayer", curTarget)
		end

		makeButton("Target Player: " .. curTarget, 80, function(b)
			local list = getOtherPlayerNames()
			local idx = table.find(list, GUI:GetAttribute("SelectedPlayer")) or 0
			local nextP = list[(idx % #list) + 1]
			GUI:SetAttribute("SelectedPlayer", nextP)
			b.Text = "Target Player: " .. nextP
		end)
		makeToggle("Aimbot", "AimbotEnabled", 124)
		makeButton("Tele to Player", 168, function(b)
			teleToPlayer()
			b.Text = "Tele to Player"
		end)

	elseif name == "Sea" then
		makeToggle("Auto Sea Beast", "AutoSeaBeast", 4)
		makeToggle("Auto Find Mirage Island", "AutoFindMirage", 48)
		makeToggle("Auto Find Gear", "AutoFindGear", 92)

	elseif name == "Race" then
		local curTier = GUI:GetAttribute("SelectedRaceTier") or "V2"
		makeButton("Race Upgrade: " .. curTier, 4, function(b)
			local idx = table.find(raceTiers, GUI:GetAttribute("SelectedRaceTier")) or 1
			local nextTier = raceTiers[(idx % #raceTiers) + 1]
			GUI:SetAttribute("SelectedRaceTier", nextTier)
			b.Text = "Race Upgrade: " .. nextTier
		end)
		makeButton("Run Race Step (" .. curTier .. ")", 48, function(b)
			local tier = GUI:GetAttribute("SelectedRaceTier") or "V2"
			triggerRaceAction(tier)
			b.Text = "Run Race Step (" .. tier .. ")"
		end)
		makeToggle("Auto Find Mirage Island", "AutoFindMirage", 92)
		makeToggle("Auto Find Gear", "AutoFindGear", 136)

	elseif name == "Raid" then
		local curChip = GUI:GetAttribute("SelectedChip") or "Flame"
		makeButton("Chip: " .. curChip, 4, function(b)
			local idx = table.find(chipList, GUI:GetAttribute("SelectedChip")) or 1
			local nextChip = chipList[(idx % #chipList) + 1]
			GUI:SetAttribute("SelectedChip", nextChip)
			b.Text = "Chip: " .. nextChip
		end)
		makeToggle("Auto Buy Chip", "AutoBuyChip", 48)
		makeToggle("Auto Raid", "AutoRaid", 92)

	elseif name == "Stats" then
		local curStat = GUI:GetAttribute("SelectedStat") or "Melee"
		makeButton("Stat: " .. curStat, 4, function(b)
			local idx = table.find(statList, GUI:GetAttribute("SelectedStat")) or 1
			local nextStat = statList[(idx % #statList) + 1]
			GUI:SetAttribute("SelectedStat", nextStat)
			b.Text = "Stat: " .. nextStat
		end)
		makeToggle("Auto Add Stat", "AutoStat", 48)

	elseif name == "Chest" then
		makeToggle("Auto Farm Chest", "AutoFarmChest", 4)

	elseif name == "Movement" then
		makeSlider("WalkSpeed", 4, 1, 100, WalkSpeed, function(v)
			WalkSpeed = v
			applyMovement()
		end)
		makeSlider("JumpPower", 94, 1, 150, JumpPower, function(v)
			JumpPower = v
			applyMovement()
		end)
		makeButton("Reset Movement", 184, function()
			WalkSpeed = 16
			JumpPower = 50
			applyMovement()
			showPage("Movement")
		end)

	elseif name == "ESP" then
		makeToggle("Player ESP", "ESPEnabled", 4)
		makeSlider("ESP Max Distance", 48, 500, 15000, tonumber(GUI:GetAttribute("ESPRange")) or 8000, function(v)
			GUI:SetAttribute("ESPRange", v)
			refreshPlayerESP()
		end)

	else
		label("Tab: " .. name, 4, white)
		makeButton("Stop All Auto", 42, function()
			GUI:SetAttribute("AutoFarmLevel", false)
			GUI:SetAttribute("AutoFarmMob", false)
			GUI:SetAttribute("AutoFarmBoss", false)
			GUI:SetAttribute("AutoFarmChest", false)
			GUI:SetAttribute("AutoBuyChip", false)
			GUI:SetAttribute("AutoRaid", false)
			GUI:SetAttribute("AutoSeaBeast", false)
			GUI:SetAttribute("AutoFindMirage", false)
			GUI:SetAttribute("AutoFindGear", false)
			GUI:SetAttribute("AutoStat", false)
			GUI:SetAttribute("AimbotEnabled", false)
			cancelMoveTween()
		end)
	end
end

for i, name in ipairs(pages) do
	local b = new("TextButton", {
		Position = UDim2.fromOffset(8, 8 + (i-1)*34),
		Size = UDim2.new(1, -16, 0, 29),
		BackgroundColor3 = card,
		Text = name,
		TextColor3 = white,
		TextSize = 12,
		Font = Enum.Font.GothamSemibold
	}, Sidebar)
	corner(b, 7)
	b.MouseButton1Click:Connect(function()
		showPage(name)
	end)
end

Toggle.MouseButton1Click:Connect(function()
	Main.Visible = not Main.Visible
end)

Close.MouseButton1Click:Connect(function()
	Main.Visible = false
end)

local dragging = false
local dragStart, startPos

Top.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = Main.Position
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
	or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		Main.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y
		)
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

RunService.RenderStepped:Connect(function(dt)
	local fps = math.floor(1 / math.max(dt, 0.001))
	local fpsLabel = PageBody:FindFirstChild("FPSLabel")
	if fpsLabel then
		fpsLabel.Text = "FPS: " .. fps
	end

	if GUI:GetAttribute("AimbotEnabled") then
		local targetPlayer = getSelectedTargetPlayer()
		local char = targetPlayer and targetPlayer.Character
		local aimPart = char and (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart"))
		if aimPart and Camera then
			Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, aimPart.Position)
		end
	end
end)

Player.CharacterAdded:Connect(function()
	task.wait(0.5)
	applyMovement()
	refreshPlayerESP()
end)

Players.PlayerAdded:Connect(function()
	task.wait(1)
	refreshPlayerESP()
end)
