local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Zaza Hub | V2 REVAMP",
    Icon = 0,
    LoadingTitle = "Zaza Hub | V2 REVAMP",
    LoadingSubtitle = "Untitled Shooter 2",
    Theme = "Green",
    ConfigurationSaving = { Enabled = true, FolderName = "ZazaHubConfig", FileName = "V2_Hub" }
})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- // GLOBAL SETTINGS \\ --
_G.TracerEnabled = false
_G.BoxEnabled = false
_G.HitboxEnabled = false
_G.HitboxSize = 25
_G.AimbotEnabled = false
_G.AimbotSmoothing = 0.15
_G.AimbotPart = "Head"
_G.SafetyEnabled = true

_G.Watchlist = {
    "SuperRetroMann", "derpderptwo", "lazyWice", "WarioLandOnPC_1", "Zenuuxfan", "KingElston100"
}

local ESP_Table = {} 
local CurrentlyDetected = {} 

-- // ESP CLEANUP FUNCTION \\ --
local function RemoveESP(Player)
    if ESP_Table[Player] then
        ESP_Table[Player].T:Remove()
        ESP_Table[Player].B:Remove()
        ESP_Table[Player] = nil
    end
end
Players.PlayerRemoving:Connect(RemoveESP)

-- // TABS \\ --
local MainTab = Window:CreateTab("Weapons", 4483362458)
local CombatTab = Window:CreateTab("Combat", 4483362458)
local SkyTab = Window:CreateTab("Sky Bases", 4483362458)
local VisualsTab = Window:CreateTab("Visuals", 4483362458)
local TPTab = Window:CreateTab("Teleports", 4483362458)
local MiscTab = Window:CreateTab("Misc", 4483362458)
local SafetyTab = Window:CreateTab("Safety", 4483362458)

-- // WEAPON MODS \\ --
MainTab:CreateSection("Desert Eagle")
MainTab:CreateButton({
    Name = "Infinite Deagle Ammo",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/fwadawdawdada/nig/refs/heads/main/source"))()
    end,
})

MainTab:CreateSection("M79 Launcher")
MainTab:CreateButton({
    Name = "M79 Launcher God (Infinite Ammo)",
    Callback = function()
        local m79 = LocalPlayer.Backpack:FindFirstChild("M79 Launcher") or (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("M79 Launcher"))
        if m79 and m79:FindFirstChild("variables") then
             local mag = m79.variables:FindFirstChild("magazine") or Instance.new("NumberValue", m79.variables)
             mag.Name = "magazine"
             mag.Value = 999999
             Rayfield:Notify({Title = "Zaza Hub", Content = "M79 Infinite Ammo Active!"})
        else
            Rayfield:Notify({Title = "Error", Content = "Equip M79 Launcher first!"})
        end
    end,
})

MainTab:CreateSection("Aks-74u")
MainTab:CreateButton({
    Name = "Aks-74u inf ammo",
    Callback = function()
         local aks = LocalPlayer.Backpack:FindFirstChild("AKS-74u") or (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("AKS-74u"))
         if aks and aks:FindFirstChild("variables") then
            local mag = aks.variables:FindFirstChild("magazine") or Instance.new("NumberValue", aks.variables)
            mag.Name = "magazine"
            mag.Value = 50000
            Rayfield:Notify({Title = "Zaza Hub", Content = "AKS-74u Ammo Set!"})
         end
    end,
})

-- // COMBAT MODS \\ --
CombatTab:CreateSection("Aimbot")
CombatTab:CreateToggle({
    Name = "Aimbot Lock-On (Hold Right Click)",
    CurrentValue = false,
    Callback = function(v) _G.AimbotEnabled = v end,
})

CombatTab:CreateSlider({
    Name = "Aimbot Smoothness",
    Range = {0, 1},
    Increment = 0.05,
    CurrentValue = 0.15,
    Callback = function(v) _G.AimbotSmoothing = v end,
})

CombatTab:CreateSection("Hitboxes")
CombatTab:CreateToggle({
    Name = "Super Hitboxes",
    CurrentValue = false,
    Callback = function(v) _G.HitboxEnabled = v end,
})

CombatTab:CreateSlider({
    Name = "Hitbox Radius",
    Range = {1, 100},
    Increment = 1,
    CurrentValue = 25,
    Callback = function(v) _G.HitboxSize = v end,
})

-- // SKY BASE MODS \\ --
local function SpawnBase(centerPos, name)
    if workspace:FindFirstChild(name) then workspace[name]:Destroy() end
    local baseFolder = Instance.new("Folder", workspace)
    baseFolder.Name = name

    local function mkPart(pName, size, pos)
        local p = Instance.new("Part", baseFolder)
        p.Name = pName; p.Size = size; p.Position = pos; p.Anchored = true; p.Transparency = 0.5; p.Color = Color3.fromRGB(0, 255, 0); p.Material = Enum.Material.ForceField
    end

    mkPart("Center", Vector3.new(15, 1, 15), centerPos)
    mkPart("N", Vector3.new(6, 1, 80), centerPos + Vector3.new(0, 0, -45))
    mkPart("S", Vector3.new(6, 1, 80), centerPos + Vector3.new(0, 0, 45))
    mkPart("E", Vector3.new(80, 1, 6), centerPos + Vector3.new(45, 0, 0))
    mkPart("W", Vector3.new(80, 1, 6), centerPos + Vector3.new(-45, 0, 0))

    if LocalPlayer.Character then LocalPlayer.Character:MoveTo(centerPos + Vector3.new(0, 3, 0)) end
end

SkyTab:CreateSection("High Skybase (Y: 1278)")
SkyTab:CreateButton({
    Name = "Spawn High Base",
    Callback = function() SpawnBase(Vector3.new(-34.24, 1275, -10.89), "ZazaSkyBase") end,
})

SkyTab:CreateSection("Mid Skybase (Y: 763)")
SkyTab:CreateButton({
    Name = "Spawn Mid Base",
    Callback = function() SpawnBase(Vector3.new(-412.5, 760, 266.4), "ZazaSkyBase") end,
})

SkyTab:CreateSection("Clean Up")
SkyTab:CreateButton({
    Name = "Destroy Sky Base",
    Callback = function()
        if workspace:FindFirstChild("ZazaSkyBase") then workspace.ZazaSkyBase:Destroy() end
    end,
})

-- // VISUALS MODS \\ --
VisualsTab:CreateSection("ESP Settings")
VisualsTab:CreateToggle({
    Name = "Player Boxes",
    CurrentValue = false,
    Callback = function(v) _G.BoxEnabled = v end,
})

VisualsTab:CreateToggle({
    Name = "Snaplines (Tracers)",
    CurrentValue = false,
    Callback = function(v) _G.TracerEnabled = v end,
})

-- // TELEPORTS \\ --
TPTab:CreateSection("Map Points")
TPTab:CreateButton({
    Name = "Teleport to Mountain Peak",
    Callback = function()
        if LocalPlayer.Character then 
            LocalPlayer.Character:MoveTo(Vector3.new(-6.39, 202.0, -311.91)) 
        end
    end,
})

-- // MISC \\ --
MiscTab:CreateSection("Information")
local PosLabel = MiscTab:CreateLabel("X: 0 | Y: 0 | Z: 0")

MiscTab:CreateSection("Utility")
MiscTab:CreateButton({
    Name = "Rejoin Server",
    Callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
    end,
})

-- // SAFETY \\ --
SafetyTab:CreateSection("Staff Detection")
SafetyTab:CreateToggle({
    Name = "Detector Active",
    CurrentValue = true,
    Callback = function(v) _G.SafetyEnabled = v end,
})

local StaffLabel = SafetyTab:CreateLabel("Scanning for staff...")

-- // LOGIC LOOPS \\ --
task.spawn(function()
    while task.wait(0.5) do
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local p = LocalPlayer.Character.HumanoidRootPart.Position
            PosLabel:Set(string.format("X: %.1f | Y: %.1f | Z: %.1f", p.X, p.Y, p.Z))
        end
        
        if _G.SafetyEnabled then
            for _, p in pairs(Players:GetPlayers()) do
                if table.find(_G.Watchlist, p.Name) and not CurrentlyDetected[p.Name] then
                    CurrentlyDetected[p.Name] = true
                    StaffLabel:Set("⚠️ STAFF DETECTED: " .. p.Name)
                    local s = Instance.new("Sound", workspace)
                    s.SoundId = "rbxassetid://6783209805"; s.Volume = 5; s:Play()
                    Rayfield:Notify({Title = "STAFF ALERT", Content = p.Name .. " is here!"})
                end
            end
        end
    end
end)

-- // RENDER LOOP (AIM/ESP/HITBOX) \\ --
RunService.RenderStepped:Connect(function()
    if _G.AimbotEnabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target, dist = nil, math.huge
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("Head") then
                local pos, vis = Camera:WorldToViewportPoint(v.Character.Head.Position)
                if vis then
                    local mag = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                    if mag < dist then dist = mag; target = v end
                end
            end
        end
        if target then
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, target.Character.Head.Position), 1 - _G.AimbotSmoothing)
        end
    end

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = player.Character.HumanoidRootPart
            local head = player.Character:FindFirstChild("Head")
            local pos, vis = Camera:WorldToViewportPoint(hrp.Position)
            
            if head then
                head.Size = _G.HitboxEnabled and Vector3.new(_G.HitboxSize, _G.HitboxSize, _G.HitboxSize) or Vector3.new(1.2, 1.2, 1.2)
                head.Transparency = _G.HitboxEnabled and 0.6 or 0
                head.CanCollide = not _G.HitboxEnabled
            end

            if not ESP_Table[player] then
                ESP_Table[player] = {T = Drawing.new("Line"), B = Drawing.new("Square")}
            end
            
            local esp = ESP_Table[player]
            local showESP = vis and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0
            
            esp.T.Visible = (showESP and _G.TracerEnabled)
            esp.B.Visible = (showESP and _G.BoxEnabled)
            
            if showESP then
                local color = CurrentlyDetected[player.Name] and Color3.new(1,0,0) or Color3.new(0,1,0)
                esp.T.From = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y)
                esp.T.To = Vector2.new(pos.X, pos.Y)
                esp.T.Color = color
                local size = 1000 / pos.Z
                esp.B.Size = Vector2.new(size, size * 1.5); esp.B.Position = Vector2.new(pos.X - size/2, pos.Y - size/1.5); esp.B.Color = color
            else
                esp.T.Visible = false; esp.B.Visible = false
            end
        else
            RemoveESP(player)
        end
    end
end)
