-- ================================================
--        BLOX FRUITS HUB - RAYFIELD EDITION
--           Full Combined Executable Script
-- ================================================

-- =====================
--    SETTINGS TABLE
-- =====================
_G.Settings = {
    Main = {
        ["Auto Farm Level"] = false,
        ["Fast Auto Farm Level"] = false,
        ["Distance Mob Aura"] = 1000,
        ["Mob Aura"] = false,
        ["Auto New World"] = false,
        ["Auto Saber"] = false,
        ["Auto Pole"] = false,
        ["Auto Buy Ablility"] = false,
        ["Auto Third Sea"] = false,
        ["Auto Factory"] = false,
        ["Auto Factory Hop"] = false,
        ["Auto Bartilo Quest"] = false,
        ["Auto True Triple Katana"] = false,
        ["Auto Rengoku"] = false,
        ["Auto Swan Glasses"] = false,
        ["Auto Dark Coat"] = false,
        ["Auto Ectoplasm"] = false,
        ["Auto Buy Legendary Sword"] = false,
        ["Auto Buy Enchanment Haki"] = false,
        ["Auto Holy Torch"] = false,
        ["Auto Buddy Swords"] = false,
        ["Auto Farm Boss Hallow"] = false,
        ["Auto Rainbow Haki"] = false,
        ["Auto Elite Hunter"] = false,
        ["Auto Musketeer Hat"] = false,
        ["Auto Farm Bone"] = false,
        ["Auto Ken-Haki V2"] = false,
        ["Auto Yama Sword"] = false,
        ["Auto Tushita Sword"] = false,
        ["Auto Serpent Bow"] = false,
        ["Auto Dark Dagger"] = false,
        ["Auto Cake Prince"] = false,
        ["Auto Dough V2"] = false,
        ["Auto Fish Tail Sea 1"] = false,
        ["Auto Fish Tail Sea 3"] = false,
        ["Auto Magma Ore Sea 2"] = false,
        ["Auto Magma Ore Sea 1"] = false,
        ["Auto Mystic Droplet"] = false,
        ["Auto Dragon Scales"] = false,
    },
    FightingStyle = {
        ["Auto God Human"] = false,
        ["Auto Superhuman"] = false,
        ["Auto Electric Claw"] = false,
        ["Auto Death Step"] = false,
        ["Auto Fully Death Step"] = false,
        ["Auto SharkMan Karate"] = false,
        ["Auto Fully SharkMan Karate"] = false,
        ["Auto Dragon Talon"] = false,
    },
    Boss = {
        ["Auto All Boss"] = false,
        ["Auto Boss Select"] = false,
        ["Select Boss"] = {},
        ["Auto Quest"] = false,
    },
    Mastery = {
        ["Select Multi Sword"] = {},
        ["Farm Mastery SwordList"] = false,
        ["Auto Farm Fruit Mastery"] = false,
        ["Auto Farm Gun Mastery"] = false,
        ["Mob Health (%)"] = 15,
    },
    Configs = {
        ["Double Quest"] = false,
        ["Bypass TP"] = false,
        ["Select Team"] = {"Pirate"},
        ["Fast Attack"] = true,
        ["Fast Attack Type"] = {"Fast"},
        ["Select Weapon"] = {},
        ["Auto Haki"] = true,
        ["Distance Auto Farm"] = 20,
        ["Camera Shaker"] = false,
        ["Skill Z"] = true,
        ["Skill X"] = true,
        ["Skill C"] = true,
        ["Skill V"] = true,
        ["Show Hitbox"] = false,
        ["Bring Mob"] = true,
        ["Disabled Damage"] = false,
    },
    Stat = {
        ["Enabled Auto Stats"] = false,
        ["Auto Stats Kaitun"] = false,
        ["Select Stats"] = {"Melee"},
        ["Point Select"] = 3,
        ["Enabled Auto Redeem Code"] = false,
        ["Select Level Redeem Code"] = 1,
    },
    Misc = {
        ["No Soru Cooldown"] = false,
        ["No Dash Cooldown"] = false,
        ["Infinities Geppo"] = false,
        ["Infinities Energy"] = false,
        ["No Fog"] = false,
        ["Wall-TP"] = false,
        ["Fly"] = false,
        ["Fly Speed"] = 1,
        ["Auto Rejoin"] = true,
    },
    Teleport = {
        ["Teleport to Sea Beast"] = false,
    },
    Fruits = {
        ["Auto Buy Random Fruits"] = false,
        ["Auto Store Fruits"] = false,
        ["Select Devil Fruits"] = {},
        ["Auto Buy Devil Fruits Sniper"] = false,
    },
    Raids = {
        ["Auto Raids"] = false,
        ["Kill Aura"] = false,
        ["Auto Awakened"] = false,
        ["Auto Next Place"] = false,
        ["Select Raids"] = {},
    },
    Combat = {
        ["Fov Size"] = 200,
        ["Show Fov"] = false,
        ["Aimbot Skill"] = false,
    },
    HUD = {
        ["FPS"] = 60,
        ["LockFPS"] = true,
        ["Boost FPS Windows"] = false,
        ["White Screen"] = false,
    },
}

-- =====================
--    CORE VARIABLES
-- =====================
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local FastAttack = false
local BringMobFarm = false
local PosMon = nil
local SetCFarme = 1
local tween = nil
local cooldownfastattack = tick()
local SelectWeapon = "Melee"

-- =====================
--    COMBAT FRAMEWORK
-- =====================
local CombatFramework = require(LocalPlayer.PlayerScripts:WaitForChild("CombatFramework"))
local CombatFrameworkR = getupvalues(CombatFramework)[2]

-- =====================
--    ENEMY SPAWNS
-- =====================
if not workspace:FindFirstChild("EnemySpawns") then
    local EnemySpawns = Instance.new("Folder", workspace)
    EnemySpawns.Name = "EnemySpawns"
end

local function stripName(name)
    local r = string.gsub(name, "Lv. ", "")
    r = string.gsub(r, "[%[%]]", "")
    r = string.gsub(r, "%d+", "")
    r = string.gsub(r, "%s+", "")
    return r
end

pcall(function()
    for _, v in pairs(workspace._WorldOrigin.EnemySpawns:GetChildren()) do
        if v:IsA("Part") then
            local clone = v:Clone()
            clone.Name = stripName(v.Name)
            clone.Parent = workspace.EnemySpawns
            clone.Anchored = true
        end
    end
end)

pcall(function()
    for _, v in pairs(workspace.Enemies:GetChildren()) do
        if v:IsA("Model") and v:FindFirstChild("HumanoidRootPart") then
            local clone = v.HumanoidRootPart:Clone()
            clone.Name = stripName(v.Name)
            clone.Parent = workspace.EnemySpawns
            clone.Anchored = true
        end
    end
end)

-- =====================
--    CORE FUNCTIONS
-- =====================
function getAllBladeHits(Sizes)
    local Hits = {}
    local Enemies = workspace.Enemies:GetChildren()
    for _, v in ipairs(Enemies) do
        local Human = v:FindFirstChildOfClass("Humanoid")
        if Human and Human.RootPart and Human.Health > 0 and LocalPlayer:DistanceFromCharacter(Human.RootPart.Position) < Sizes + 5 then
            table.insert(Hits, Human.RootPart)
        end
    end
    return Hits
end

function CurrentWeapon()
    local ac = CombatFrameworkR.activeController
    local ret = ac and ac.blades and ac.blades[1]
    if not ret then
        local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
        return tool and tool.Name or nil
    end
    pcall(function()
        while ret.Parent ~= LocalPlayer.Character do ret = ret.Parent end
    end)
    return ret
end

function AttackFunction()
    local ac = CombatFrameworkR.activeController
    if ac and ac.equipped then
        local bladehit = getAllBladeHits(60)
        if #bladehit > 0 then
            local AcAttack8 = debug.getupvalue(ac.attack, 5)
            local AcAttack9 = debug.getupvalue(ac.attack, 6)
            local AcAttack7 = debug.getupvalue(ac.attack, 4)
            local AcAttack10 = debug.getupvalue(ac.attack, 7)
            local NumberAc12 = (AcAttack8 * 798405 + AcAttack7 * 727595) % AcAttack9
            local NumberAc13 = AcAttack7 * 798405;
            (function()
                NumberAc12 = (NumberAc12 * AcAttack9 + NumberAc13) % 1099511627776
                AcAttack8 = math.floor(NumberAc12 / AcAttack9)
                AcAttack7 = NumberAc12 - AcAttack8 * AcAttack9
            end)()
            AcAttack10 = AcAttack10 + 1
            debug.setupvalue(ac.attack, 5, AcAttack8)
            debug.setupvalue(ac.attack, 6, AcAttack9)
            debug.setupvalue(ac.attack, 4, AcAttack7)
            debug.setupvalue(ac.attack, 7, AcAttack10)
            for _, v in pairs(ac.animator.anims.basic) do
                v:Play(0.01, 0.01, 0.01)
            end
            local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
            if tool and ac.blades and ac.blades[1] then
                ReplicatedStorage.RigControllerEvent:FireServer("weaponChange", tostring(CurrentWeapon()))
                ReplicatedStorage.Remotes.Validator:FireServer(math.floor(NumberAc12 / 1099511627776 * 16777215), AcAttack10)
                ReplicatedStorage.RigControllerEvent:FireServer("hit", bladehit, 2, "")
            end
        end
    end
end

function EquipWeapon(Tool)
    pcall(function()
        local t = LocalPlayer.Backpack:FindFirstChild(Tool)
        if t then LocalPlayer.Character.Humanoid:EquipTool(t) end
    end)
end

function UnEquipWeapon(Weapon)
    local w = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild(Weapon)
    if w then
        w.Parent = LocalPlayer.Backpack
    end
end

function InMyNetWork(object)
    if isnetworkowner then return isnetworkowner(object) end
    return (object.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 350
end

local function toTarget(...)
    local args = {...}
    local targetPos = args[1]
    local RealTarget
    if type(targetPos) == "vector" then
        RealTarget = CFrame.new(targetPos)
    elseif type(targetPos) == "userdata" then
        RealTarget = targetPos
    elseif type(targetPos) == "number" then
        RealTarget = CFrame.new(unpack(args))
    end

    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:WaitForChild("HumanoidRootPart")
    local hum = char:WaitForChild("Humanoid")
    if hum.Health == 0 then
        if tween then tween:Cancel() end
        repeat task.wait() until hum.Health > 0
        task.wait(0.2)
    end

    local Distance = (RealTarget.Position - hrp.Position).Magnitude
    local Speed = Distance < 1000 and 315 or 300

    local info = TweenInfo.new(Distance / Speed, Enum.EasingStyle.Linear)
    pcall(function()
        if tween then tween:Cancel() end
        tween = TweenService:Create(hrp, info, {CFrame = RealTarget})
        tween:Play()
    end)
end

local function GetIsLand(...)
    local args = {...}
    local targetPos = args[1]
    local RealTarget
    if type(targetPos) == "vector" then
        RealTarget = targetPos
    elseif type(targetPos) == "userdata" then
        RealTarget = targetPos.Position
    elseif type(targetPos) == "number" then
        RealTarget = CFrame.new(unpack(args)).p
    end

    local ReturnValue
    local CheckInOut = math.huge
    if LocalPlayer.Team then
        pcall(function()
            for _, v in pairs(workspace._WorldOrigin.PlayerSpawns:FindFirstChild(tostring(LocalPlayer.Team)):GetChildren()) do
                local dist = (RealTarget - v:GetModelCFrame().p).Magnitude
                if dist < CheckInOut then
                    CheckInOut = dist
                    ReturnValue = v.Name
                end
            end
        end)
    end
    return ReturnValue
end

local QuestName, MobName, Mon, NPCPosition, QuestLevel, LevelRequire, MobCFrame

local function QuestCheck()
    local Lvl = LocalPlayer.Data.Level.Value
    local teamName = tostring(LocalPlayer.Team)

    -- Reset
    QuestName, MobName, Mon, NPCPosition, QuestLevel, LevelRequire, MobCFrame = nil, nil, nil, nil, nil, nil, nil

    if Lvl >= 1 and Lvl <= 9 then
        if teamName == "Marines" then
            MobName = "Trainee [Lv. 5]"; QuestName = "MarineQuest"; QuestLevel = 1; Mon = "Trainee"
            NPCPosition = CFrame.new(-2709.67944, 24.5206585, 2104.24585)
        else
            MobName = "Bandit [Lv. 5]"; QuestName = "BanditQuest1"; QuestLevel = 1; Mon = "Bandit"
            NPCPosition = CFrame.new(1059.99731, 16.9222069, 1549.28162)
        end
    else
        pcall(function()
            local GuideModule = require(ReplicatedStorage.GuideModule)
            local Quests = require(ReplicatedStorage.Quests)
            for i, v in pairs(GuideModule["Data"]["NPCList"]) do
                for i1, v1 in pairs(v["Levels"]) do
                    if Lvl >= v1 then
                        if not LevelRequire then LevelRequire = 0 end
                        if v1 > LevelRequire then
                            NPCPosition = i["CFrame"]
                            QuestLevel = i1
                            LevelRequire = v1
                        end
                    end
                end
            end
            for i, v in pairs(Quests) do
                for _, v1 in pairs(v) do
                    if v1["LevelReq"] == LevelRequire and i ~= "CitizenQuest" then
                        QuestName = i
                        for i2, _ in pairs(v1["Task"]) do
                            MobName = i2
                            Mon = string.split(i2, " [Lv. " .. v1["LevelReq"] .. "]")[1]
                        end
                    end
                end
            end
        end)
    end

    if not MobName then return nil end

    -- Find mob CFrame
    local matchingCFrames = {}
    local cleaned = stripName(MobName)
    for _, v in pairs(workspace.EnemySpawns:GetChildren()) do
        if v.Name == cleaned then
            table.insert(matchingCFrames, v.CFrame)
        end
    end
    MobCFrame = matchingCFrames

    return {QuestLevel, NPCPosition, MobName, QuestName, LevelRequire, Mon, MobCFrame}
end

-- =====================
--    AUTO FARM LOOP
-- =====================
spawn(function()
    while task.wait() do
        if _G.AutoFarmLevelReal then
            FastAttack = true
        else
            FastAttack = false
        end
    end
end)

-- Simulation Radius
spawn(function()
    while task.wait() do
        pcall(function()
            if setscriptable then setscriptable(LocalPlayer, "SimulationRadius", true) end
            if sethiddenproperty then sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge) end
        end)
    end
end)

-- Bring Mob Loop
spawn(function()
    while task.wait() do
        pcall(function()
            if _G.AutoFarmLevelReal and BringMobFarm and PosMon then
                for _, v in pairs(workspace.Enemies:GetChildren()) do
                    if not string.find(v.Name, "Boss") and v:FindFirstChild("HumanoidRootPart") then
                        if (v.HumanoidRootPart.Position - PosMon.Position).Magnitude <= 400 then
                            if InMyNetWork(v.HumanoidRootPart) then
                                v.HumanoidRootPart.CFrame = PosMon
                                v.Humanoid.JumpPower = 0
                                v.Humanoid.WalkSpeed = 0
                                v.HumanoidRootPart.Size = Vector3.new(60, 60, 60)
                                v.HumanoidRootPart.Transparency = 1
                                v.HumanoidRootPart.CanCollide = false
                                v.Head.CanCollide = false
                                if v.Humanoid:FindFirstChild("Animator") then
                                    v.Humanoid.Animator:Destroy()
                                end
                                v.Humanoid:ChangeState(11)
                                v.Humanoid:ChangeState(14)
                                pcall(function() sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge) end)
                            end
                        end
                    end
                end
            end
        end)
    end
end)

-- Auto Haki Loop
spawn(function()
    while task.wait() do
        pcall(function()
            if _G.Settings.Configs["Auto Haki"] then
                if not LocalPlayer.Character:FindFirstChild("HasBuso") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
                end
            end
        end)
    end
end)

-- Weapon Selector Loop
spawn(function()
    while task.wait() do
        pcall(function()
            for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                local tt = v.ToolTip
                if (SelectWeapon == "Melee" and tt == "Melee") or
                   (SelectWeapon == "Sword" and tt == "Sword") or
                   (SelectWeapon == "Fruit" and tt == "Blox Fruit") then
                    _G.Settings.Configs["Select Weapon"] = v.Name
                    break
                end
            end
        end)
    end
end)

-- Anti-Sit / BodyVelocity Loop
spawn(function()
    while task.wait() do
        pcall(function()
            if _G.AutoFarmLevelReal then
                local char = LocalPlayer.Character
                if char then
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    local hum = char:FindFirstChild("Humanoid")
                    if hrp and hum then
                        if hum.Sit then hum.Sit = false end
                        if not hrp:FindFirstChild("BodyVelocity1") then
                            local bv = Instance.new("BodyVelocity")
                            bv.Name = "BodyVelocity1"
                            bv.Parent = hrp
                            bv.MaxForce = Vector3.new(10000, 10000, 10000)
                            bv.Velocity = Vector3.new(0, 0, 0)
                        end
                        for _, p in pairs(char:GetDescendants()) do
                            if p:IsA("BasePart") then p.CanCollide = false end
                        end
                    end
                end
            else
                pcall(function()
                    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if hrp and hrp:FindFirstChild("BodyVelocity1") then
                        hrp.BodyVelocity1:Destroy()
                    end
                end)
            end
        end)
    end
end)

-- Main Farm Loop
spawn(function()
    while task.wait() do
        pcall(function()
            if _G.AutoFarmLevelReal then
                local q = QuestCheck()
                if not q then return end
                local char = LocalPlayer.Character
                if not char then return end
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                local QuestUI = LocalPlayer.PlayerGui.Main.Quest

                if QuestUI.Visible == true then
                    -- Quest active: go kill mob
                    local mob = workspace.Enemies:FindFirstChild(q[3])
                    if mob and mob:FindFirstChild("HumanoidRootPart") and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
                        PosMon = mob.HumanoidRootPart.CFrame
                        mob.HumanoidRootPart.Size = Vector3.new(60, 60, 60)
                        mob.HumanoidRootPart.CanCollide = false
                        mob.Humanoid.WalkSpeed = 0
                        mob.Head.CanCollide = false
                        BringMobFarm = true
                        EquipWeapon(_G.Settings.Configs["Select Weapon"])
                        mob.HumanoidRootPart.Transparency = 1
                        toTarget(mob.HumanoidRootPart.CFrame * CFrame.new(0, 30, 5))
                    elseif q[7] and #q[7] > 0 then
                        -- Walk to spawn location
                        UnEquipWeapon(_G.Settings.Configs["Select Weapon"])
                        local cf = q[7][SetCFarme] or q[7][1]
                        toTarget(cf * CFrame.new(0, 30, 5))
                        if (cf.Position - hrp.Position).Magnitude <= 50 then
                            SetCFarme = SetCFarme >= #q[7] and 1 or SetCFarme + 1
                            task.wait(0.5)
                        end
                    end
                else
                    -- No quest: go accept one
                    task.wait(0.5)
                    if q[2] and (q[2].Position - hrp.Position).Magnitude >= 3000 then
                        -- Too far, kill to respawn near
                        char.Head:Destroy()
                    elseif q[2] then
                        toTarget(q[2])
                        if (q[2].Position - hrp.Position).Magnitude <= 20 then
                            BringMobFarm = false
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", q[4], q[1])
                            task.wait(0.5)
                            if q[7] and q[7][1] then
                                toTarget(q[7][1] * CFrame.new(0, 30, 20))
                            end
                        end
                    end
                end
            end
        end)
    end
end)

-- Fast Attack Loop
coroutine.wrap(function()
    while task.wait(0.1) do
        pcall(function()
            local ac = CombatFrameworkR.activeController
            if ac and ac.equipped then
                if FastAttack and _G.Settings.Configs["Fast Attack"] then
                    AttackFunction()
                    local t = _G.Settings.Configs["Fast Attack Type"]
                    if t == "Normal" then
                        if tick() - cooldownfastattack > 0.9 then task.wait(0.1); cooldownfastattack = tick() end
                    elseif t == "Fast" then
                        if tick() - cooldownfastattack > 1.5 then task.wait(0.01); cooldownfastattack = tick() end
                    elseif t == "Slow" then
                        if tick() - cooldownfastattack > 0.3 then task.wait(0.7); cooldownfastattack = tick() end
                    end
                elseif FastAttack and not _G.Settings.Configs["Fast Attack"] then
                    if ac.hitboxMagnitude ~= 55 then ac.hitboxMagnitude = 55 end
                    ac:attack()
                end
            end
        end)
    end
end)()

-- No Fog Loop
spawn(function()
    while task.wait(1) do
        if _G.Settings.Misc["No Fog"] then
            game:GetService("Lighting").FogEnd = math.huge
        end
    end
end)

-- =====================
--    RAYFIELD UI
-- =====================
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Blox Fruits Hub",
    Icon = 0,
    LoadingTitle = "Blox Fruits Hub",
    LoadingSubtitle = "Loading...",
    Theme = "Default",
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "BloxFruitsHub",
        FileName = "Config"
    },
    Discord = { Enabled = false },
    KeySystem = false,
})

-- =====================
--      MAIN TAB
-- =====================
local MainTab = Window:CreateTab("⚔️ Main", nil)

MainTab:CreateSection("Auto Farm")

MainTab:CreateToggle({
    Name = "Auto Farm Level",
    CurrentValue = false,
    Flag = "AutoFarmLevel",
    Callback = function(value)
        _G.AutoFarmLevelReal = value
        _G.Settings.Main["Auto Farm Level"] = value
    end,
})

MainTab:CreateToggle({
    Name = "Mob Aura",
    CurrentValue = false,
    Flag = "MobAura",
    Callback = function(value)
        _G.Settings.Main["Mob Aura"] = value
    end,
})

MainTab:CreateSlider({
    Name = "Mob Aura Distance",
    Range = {50, 5000},
    Increment = 50,
    Suffix = " studs",
    CurrentValue = 1000,
    Flag = "MobAuraDist",
    Callback = function(value)
        _G.Settings.Main["Distance Mob Aura"] = value
    end,
})

MainTab:CreateSection("World 1")

local w1Toggles = {
    {"Auto New World", "Auto New World"},
    {"Auto Saber", "Auto Saber"},
    {"Auto Pole", "Auto Pole"},
    {"Auto Buy Ability", "Auto Buy Ablility"},
}
for _, t in pairs(w1Toggles) do
    MainTab:CreateToggle({
        Name = t[1], CurrentValue = false, Flag = t[1]:gsub(" ",""),
        Callback = function(v) _G.Settings.Main[t[2]] = v end,
    })
end

MainTab:CreateSection("World 2")

local w2Toggles = {
    {"Auto Third Sea", "Auto Third Sea"},
    {"Auto Factory", "Auto Factory"},
    {"Auto Factory Hop", "Auto Factory Hop"},
    {"Auto Bartilo Quest", "Auto Bartilo Quest"},
    {"Auto True Triple Katana", "Auto True Triple Katana"},
    {"Auto Rengoku", "Auto Rengoku"},
    {"Auto Swan Glasses", "Auto Swan Glasses"},
    {"Auto Dark Coat", "Auto Dark Coat"},
    {"Auto Ectoplasm", "Auto Ectoplasm"},
    {"Auto Buy Legendary Sword", "Auto Buy Legendary Sword"},
    {"Auto Buy Enchantment Haki", "Auto Buy Enchanment Haki"},
}
for _, t in pairs(w2Toggles) do
    MainTab:CreateToggle({
        Name = t[1], CurrentValue = false, Flag = t[1]:gsub(" ",""),
        Callback = function(v) _G.Settings.Main[t[2]] = v end,
    })
end

MainTab:CreateSection("World 3")

local w3Toggles = {
    {"Auto Holy Torch","Auto Holy Torch"},
    {"Auto Buddy Swords","Auto Buddy Swords"},
    {"Auto Farm Boss Hallow","Auto Farm Boss Hallow"},
    {"Auto Rainbow Haki","Auto Rainbow Haki"},
    {"Auto Elite Hunter","Auto Elite Hunter"},
    {"Auto Musketeer Hat","Auto Musketeer Hat"},
    {"Auto Farm Bone","Auto Farm Bone"},
    {"Auto Ken-Haki V2","Auto Ken-Haki V2"},
    {"Auto Yama Sword","Auto Yama Sword"},
    {"Auto Tushita Sword","Auto Tushita Sword"},
    {"Auto Serpent Bow","Auto Serpent Bow"},
    {"Auto Dark Dagger","Auto Dark Dagger"},
    {"Auto Cake Prince","Auto Cake Prince"},
    {"Auto Dough V2","Auto Dough V2"},
}
for _, t in pairs(w3Toggles) do
    MainTab:CreateToggle({
        Name = t[1], CurrentValue = false, Flag = t[1]:gsub("[%-%s]",""),
        Callback = function(v) _G.Settings.Main[t[2]] = v end,
    })
end

-- =====================
--   FIGHTING STYLE TAB
-- =====================
local StyleTab = Window:CreateTab("🥊 Fighting Style", nil)
StyleTab:CreateSection("Fighting Styles")

local styleList = {
    "Auto God Human","Auto Superhuman","Auto Electric Claw",
    "Auto Death Step","Auto Fully Death Step","Auto SharkMan Karate",
    "Auto Fully SharkMan Karate","Auto Dragon Talon",
}
for _, name in pairs(styleList) do
    StyleTab:CreateToggle({
        Name = name, CurrentValue = false, Flag = name:gsub(" ",""),
        Callback = function(v) _G.Settings.FightingStyle[name] = v end,
    })
end

-- =====================
--       BOSS TAB
-- =====================
local BossTab = Window:CreateTab("👹 Boss", nil)
BossTab:CreateSection("Boss Farm")

BossTab:CreateToggle({
    Name = "Auto All Boss", CurrentValue = false, Flag = "AutoAllBoss",
    Callback = function(v) _G.Settings.Boss["Auto All Boss"] = v end,
})
BossTab:CreateToggle({
    Name = "Auto Quest", CurrentValue = false, Flag = "AutoQuest",
    Callback = function(v) _G.Settings.Boss["Auto Quest"] = v end,
})

-- =====================
--     MASTERY TAB
-- =====================
local MasteryTab = Window:CreateTab("📈 Mastery", nil)
MasteryTab:CreateSection("Mastery Farm")

MasteryTab:CreateToggle({
    Name = "Farm Mastery Sword List", CurrentValue = false, Flag = "FarmMasterySword",
    Callback = function(v) _G.Settings.Mastery["Farm Mastery SwordList"] = v end,
})
MasteryTab:CreateToggle({
    Name = "Auto Farm Fruit Mastery", CurrentValue = false, Flag = "AutoFruitMastery",
    Callback = function(v) _G.Settings.Mastery["Auto Farm Fruit Mastery"] = v end,
})
MasteryTab:CreateToggle({
    Name = "Auto Farm Gun Mastery", CurrentValue = false, Flag = "AutoGunMastery",
    Callback = function(v) _G.Settings.Mastery["Auto Farm Gun Mastery"] = v end,
})
MasteryTab:CreateSlider({
    Name = "Mob Health Threshold (%)", Range = {1,100}, Increment = 1,
    Suffix = "%", CurrentValue = 15, Flag = "MobHealthPct",
    Callback = function(v) _G.Settings.Mastery["Mob Health (%)"] = v end,
})

-- =====================
--     CONFIGS TAB
-- =====================
local ConfigTab = Window:CreateTab("⚙️ Configs", nil)
ConfigTab:CreateSection("Farm Settings")

ConfigTab:CreateToggle({
    Name = "Double Quest", CurrentValue = false, Flag = "DoubleQuest",
    Callback = function(v) _G.Settings.Configs["Double Quest"] = v end,
})
ConfigTab:CreateToggle({
    Name = "Bypass TP", CurrentValue = false, Flag = "BypassTP",
    Callback = function(v) _G.Settings.Configs["Bypass TP"] = v end,
})
ConfigTab:CreateToggle({
    Name = "Auto Haki", CurrentValue = true, Flag = "AutoHaki",
    Callback = function(v) _G.Settings.Configs["Auto Haki"] = v end,
})
ConfigTab:CreateToggle({
    Name = "Fast Attack", CurrentValue = true, Flag = "FastAttack",
    Callback = function(v) _G.Settings.Configs["Fast Attack"] = v end,
})
ConfigTab:CreateDropdown({
    Name = "Fast Attack Type",
    Options = {"Fast","Normal","Slow"},
    CurrentOption = {"Fast"},
    MultipleOptions = false,
    Flag = "FastAttackType",
    Callback = function(v) _G.Settings.Configs["Fast Attack Type"] = v end,
})
ConfigTab:CreateDropdown({
    Name = "Select Team",
    Options = {"Pirate","Marine"},
    CurrentOption = {"Pirate"},
    MultipleOptions = false,
    Flag = "SelectTeam",
    Callback = function(v) _G.Settings.Configs["Select Team"] = {v} end,
})
ConfigTab:CreateDropdown({
    Name = "Select Weapon",
    Options = {"Melee","Sword","Fruit"},
    CurrentOption = {"Melee"},
    MultipleOptions = false,
    Flag = "SelectWeaponDrop",
    Callback = function(v) SelectWeapon = v end,
})
ConfigTab:CreateSlider({
    Name = "Auto Farm Distance", Range = {1,50}, Increment = 1,
    Suffix = " studs", CurrentValue = 20, Flag = "AutoFarmDist",
    Callback = function(v) _G.Settings.Configs["Distance Auto Farm"] = v end,
})

ConfigTab:CreateSection("Mob Settings")

ConfigTab:CreateToggle({
    Name = "Show Hitbox", CurrentValue = false, Flag = "ShowHitbox",
    Callback = function(v) _G.Settings.Configs["Show Hitbox"] = v end,
})
ConfigTab:CreateToggle({
    Name = "Bring Mob", CurrentValue = true, Flag = "BringMob",
    Callback = function(v) _G.Settings.Configs["Bring Mob"] = v end,
})
ConfigTab:CreateToggle({
    Name = "Disable Damage", CurrentValue = false, Flag = "DisableDamage",
    Callback = function(v) _G.Settings.Configs["Disabled Damage"] = v end,
})

ConfigTab:CreateSection("Skill Keys")
for _, sk in pairs({"Skill Z","Skill X","Skill C","Skill V"}) do
    ConfigTab:CreateToggle({
        Name = sk, CurrentValue = true, Flag = sk:gsub(" ",""),
        Callback = function(v) _G.Settings.Configs[sk] = v end,
    })
end

-- =====================
--       MISC TAB
-- =====================
local MiscTab = Window:CreateTab("✨ Misc", nil)
MiscTab:CreateSection("Movement")

MiscTab:CreateToggle({
    Name = "Fly", CurrentValue = false, Flag = "Fly",
    Callback = function(v) _G.Settings.Misc["Fly"] = v end,
})
MiscTab:CreateSlider({
    Name = "Fly Speed", Range = {1,10}, Increment = 1, CurrentValue = 1, Flag = "FlySpeed",
    Callback = function(v) _G.Settings.Misc["Fly Speed"] = v end,
})
MiscTab:CreateToggle({
    Name = "Infinite Geppo", CurrentValue = false, Flag = "InfGeppo",
    Callback = function(v) _G.Settings.Misc["Infinities Geppo"] = v end,
})
MiscTab:CreateToggle({
    Name = "Infinite Energy", CurrentValue = false, Flag = "InfEnergy",
    Callback = function(v) _G.Settings.Misc["Infinities Energy"] = v end,
})

MiscTab:CreateSection("Cooldowns")
MiscTab:CreateToggle({
    Name = "No Soru Cooldown", CurrentValue = false, Flag = "NoSoruCD",
    Callback = function(v) _G.Settings.Misc["No Soru Cooldown"] = v end,
})
MiscTab:CreateToggle({
    Name = "No Dash Cooldown", CurrentValue = false, Flag = "NoDashCD",
    Callback = function(v) _G.Settings.Misc["No Dash Cooldown"] = v end,
})

MiscTab:CreateSection("Visual")
MiscTab:CreateToggle({
    Name = "No Fog", CurrentValue = false, Flag = "NoFog",
    Callback = function(v)
        _G.Settings.Misc["No Fog"] = v
        if v then game:GetService("Lighting").FogEnd = math.huge end
    end,
})
MiscTab:CreateToggle({
    Name = "Wall TP", CurrentValue = false, Flag = "WallTP",
    Callback = function(v) _G.Settings.Misc["Wall-TP"] = v end,
})

MiscTab:CreateSection("Server")
MiscTab:CreateToggle({
    Name = "Auto Rejoin", CurrentValue = true, Flag = "AutoRejoin",
    Callback = function(v) _G.Settings.Misc["Auto Rejoin"] = v end,
})

-- =====================
--      FRUITS TAB
-- =====================
local FruitsTab = Window:CreateTab("🍎 Fruits", nil)
FruitsTab:CreateSection("Devil Fruits")

FruitsTab:CreateToggle({
    Name = "Auto Buy Random Fruits", CurrentValue = false, Flag = "AutoBuyRandFruits",
    Callback = function(v) _G.Settings.Fruits["Auto Buy Random Fruits"] = v end,
})
FruitsTab:CreateToggle({
    Name = "Auto Store Fruits", CurrentValue = false, Flag = "AutoStoreFruits",
    Callback = function(v) _G.Settings.Fruits["Auto Store Fruits"] = v end,
})
FruitsTab:CreateToggle({
    Name = "Auto Buy Devil Fruits Sniper", CurrentValue = false, Flag = "AutoBuyFruitSniper",
    Callback = function(v) _G.Settings.Fruits["Auto Buy Devil Fruits Sniper"] = v end,
})

-- =====================
--      RAIDS TAB
-- =====================
local RaidsTab = Window:CreateTab("⚡ Raids", nil)
RaidsTab:CreateSection("Raid Settings")

RaidsTab:CreateToggle({
    Name = "Auto Raids", CurrentValue = false, Flag = "AutoRaids",
    Callback = function(v) _G.Settings.Raids["Auto Raids"] = v end,
})
RaidsTab:CreateToggle({
    Name = "Kill Aura", CurrentValue = false, Flag = "KillAura",
    Callback = function(v) _G.Settings.Raids["Kill Aura"] = v end,
})
RaidsTab:CreateToggle({
    Name = "Auto Awakened", CurrentValue = false, Flag = "AutoAwakened",
    Callback = function(v) _G.Settings.Raids["Auto Awakened"] = v end,
})
RaidsTab:CreateToggle({
    Name = "Auto Next Place", CurrentValue = false, Flag = "AutoNextPlace",
    Callback = function(v) _G.Settings.Raids["Auto Next Place"] = v end,
})
RaidsTab:CreateDropdown({
    Name = "Select Raid",
    Options = {"Flame","Ice","Quake","Light","Dark","String","Rumble","Magma","Human: Buddha","Sand","Bird: Phoenix","Dough"},
    CurrentOption = {},
    MultipleOptions = false,
    Flag = "SelectRaid",
    Callback = function(v) _G.Settings.Raids["Select Raids"] = {v} end,
})

-- =====================
--      STATS TAB
-- =====================
local StatsTab = Window:CreateTab("📊 Stats", nil)
StatsTab:CreateSection("Auto Stats")

StatsTab:CreateToggle({
    Name = "Enabled Auto Stats", CurrentValue = false, Flag = "EnabledAutoStats",
    Callback = function(v) _G.Settings.Stat["Enabled Auto Stats"] = v end,
})
StatsTab:CreateDropdown({
    Name = "Select Stats",
    Options = {"Max Stats","Melee","Defense","Sword","Devil Fruit","Gun"},
    CurrentOption = {"Melee"},
    MultipleOptions = false,
    Flag = "SelectStats",
    Callback = function(v) _G.Settings.Stat["Select Stats"] = {v} end,
})
StatsTab:CreateSlider({
    Name = "Points Per Allocation", Range = {1,9}, Increment = 1, CurrentValue = 3, Flag = "PointSelect",
    Callback = function(v) _G.Settings.Stat["Point Select"] = v end,
})

StatsTab:CreateSection("Auto Redeem Code")
StatsTab:CreateToggle({
    Name = "Enabled Auto Redeem Code", CurrentValue = false, Flag = "AutoRedeemCode",
    Callback = function(v) _G.Settings.Stat["Enabled Auto Redeem Code"] = v end,
})
StatsTab:CreateSlider({
    Name = "Level for Redeem Code", Range = {1,2400}, Increment = 1, CurrentValue = 1, Flag = "LevelRedeemCode",
    Callback = function(v) _G.Settings.Stat["Select Level Redeem Code"] = v end,
})

-- =====================
--       HUD TAB
-- =====================
local HUDTab = Window:CreateTab("🖥️ HUD", nil)
HUDTab:CreateSection("Performance")

HUDTab:CreateToggle({
    Name = "Lock FPS", CurrentValue = true, Flag = "LockFPS",
    Callback = function(v) _G.Settings.HUD["LockFPS"] = v end,
})
HUDTab:CreateSlider({
    Name = "FPS Cap", Range = {15,240}, Increment = 5, Suffix = " fps", CurrentValue = 60, Flag = "FPSCap",
    Callback = function(v)
        _G.Settings.HUD["FPS"] = v
        pcall(function() if _G.Settings.HUD["LockFPS"] then setfpscap(v) end end)
    end,
})
HUDTab:CreateToggle({
    Name = "Boost FPS (Windows)", CurrentValue = false, Flag = "BoostFPS",
    Callback = function(v) _G.Settings.HUD["Boost FPS Windows"] = v end,
})

-- =====================
--    TELEPORT TAB
-- =====================
local TeleportTab = Window:CreateTab("🌊 Teleport", nil)
TeleportTab:CreateSection("Sea")

TeleportTab:CreateToggle({
    Name = "Teleport to Sea Beast", CurrentValue = false, Flag = "TpSeaBeast",
    Callback = function(v) _G.Settings.Teleport["Teleport to Sea Beast"] = v end,
})

-- =====================
--    LOAD NOTIFICATION
-- =====================
Rayfield:Notify({
    Title = "Blox Fruits Hub",
    Content = "Script loaded successfully! All systems active.",
    Duration = 5,
    Image = 4483362458,
})
