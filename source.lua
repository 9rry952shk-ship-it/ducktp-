-- AYARLAR: İstediğin ismi tırnak içindeki "KANYEHUB" yazan yerle değiştirebilirsin!
local HubIsmi = "KANYEHUB" 

local P, LP, S = game:GetService("Players"), game:GetService("Players").LocalPlayer, game:GetService("Stats")
local BA, FA = true, true
local WalkSpeedDegeri, JumpPowerDegeri = 90, 50 -- Başlangıç hız ve zıplama değerleri

if game:GetService("CoreGui"):FindFirstChild("KanyeHubGui") then 
    game:GetService("CoreGui").KanyeHubGui:Destroy() 
end 

local SG = Instance.new("ScreenGui", game:GetService("CoreGui") or LP:FindFirstChildOfClass("PlayerGui")) 
SG.Name = "KanyeHubGui" 

local BF = Instance.new("Frame", SG) 
BF.Size, BF.Position, BF.BackgroundColor3, BF.Active, BF.Draggable = UDim2.new(0, 220, 0, 110), UDim2.new(0.3, 0, 0.05, 0), Color3.fromRGB(43, 62, 45), true, true 
Instance.new("UICorner", BF).CornerRadius = UDim.new(0, 12) 

local BT = Instance.new("TextLabel", BF) 
BT.Size, BT.Text, BT.TextColor3, BT.Font, BT.TextSize, BT.BackgroundTransparency = UDim2.new(1, 0, 0, 30), "Booster", Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 16, 1 

local SB = Instance.new("TextButton", BF) 
SB.Size, SB.Position, SB.BackgroundColor3, SB.Text = UDim2.new(0, 45, 0, 22), UDim2.new(0.7, 0, 0.35, 0), Color3.fromRGB(46, 204, 113), "" 

local SC = Instance.new("Frame", SB) 
SC.Size, SC.Position, SC.BackgroundColor3 = UDim2.new(0, 18, 0, 18), UDim2.new(0.5, 0, 0.1, 0), Color3.fromRGB(255, 255, 255) 
Instance.new("UICorner", SB).CornerRadius = UDim.new(1, 0) 
Instance.new("UICorner", SC).CornerRadius = UDim.new(1, 0) 

local SL = Instance.new("TextLabel", BF) 
SL.Size, SL.Position, SL.Text, SL.TextColor3, SL.Font, SL.TextSize, SL.BackgroundTransparency = UDim2.new(0, 180, 0, 30), UDim2.new(0.05, 0, 0.65, 0), "Speed on Steal: " .. tostring(WalkSpeedDegeri), Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 13, 1 

-- Ana Menü Frame
local MF = Instance.new("Frame", SG) 
MF.Size, MF.Position, MF.BackgroundColor3, MF.BackgroundTransparency, MF.Active, MF.Draggable = UDim2.new(0, 240, 0, 280), UDim2.new(0.65, 0, 0.25, 0), Color3.fromRGB(15, 15, 15), 0.15, true, true 
Instance.new("UICorner", MF).CornerRadius = UDim.new(0, 10) 

local T = Instance.new("TextLabel", MF) 
T.Size, T.Position, T.Text, T.TextColor3, T.Font, T.TextSize, T.TextXAlignment, T.BackgroundTransparency = UDim2.new(0.8, 0, 0, 40), UDim2.new(0.05, 0, 0, 0), HubIsmi .. " FLASH TP", Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 15, Enum.TextXAlignment.Left, 1 

local Arrow = Instance.new("TextLabel", MF) 
Arrow.Size, Arrow.Position, Arrow.Text, Arrow.TextColor3, Arrow.Font, Arrow.TextSize, Arrow.BackgroundTransparency = UDim2.new(0.15, 0, 0, 40), UDim2.new(0.85, 0, 0, 0), "▼", Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 12, 1 

local FT = Instance.new("TextButton", MF) 
FT.Size, FT.Position, FT.BackgroundColor3, FT.Text, FT.TextColor3, FT.Font, FT.TextSize = UDim2.new(0.9, 0, 0, 32), UDim2.new(0.05, 0, 0.15, 0), Color3.fromRGB(40, 40, 40), "FLASH TP: ON", Color3.fromRGB(46, 204, 113), Enum.Font.GothamBold, 13 
Instance.new("UICorner", FT).CornerRadius = UDim.new(0, 5) 

local GP = Instance.new("TextButton", MF) 
GP.Size, GP.Position, GP.BackgroundColor3, GP.Text, GP.TextColor3, GP.Font, GP.TextSize = UDim2.new(0.9, 0, 0, 32), UDim2.new(0.05, 0, 0.28, 0), Color3.fromRGB(40, 40, 40), "GIANT POTION: ON", Color3.fromRGB(46, 204, 113), Enum.Font.GothamBold, 13 
Instance.new("UICorner", GP).CornerRadius = UDim.new(0, 5) 

local AL = Instance.new("TextButton", MF) 
AL.Size, AL.Position, AL.BackgroundColor3, AL.Text, AL.TextColor3, AL.Font, AL.TextSize = UDim2.new(0.9, 0, 0, 32), UDim2.new(0.05, 0, 0.41, 0), Color3.fromRGB(30, 30, 30), "ALIGN               [F]", Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 13 
Instance.new("UICorner", AL).CornerRadius = UDim.new(0, 5) 

-- Hız Ayar Butonu (Bost)
local BoostBtn = Instance.new("TextButton", MF)
BoostBtn.Size, BoostBtn.Position, BoostBtn.BackgroundColor3, BoostBtn.Text, BoostBtn.TextColor3, BoostBtn.Font, BoostBtn.TextSize = UDim2.new(0.9, 0, 0, 32), UDim2.new(0.05, 0, 0.54, 0), Color3.fromRGB(40, 40, 40), "BOOST SPEED: " .. tostring(WalkSpeedDegeri), Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 13
Instance.new("UICorner", BoostBtn).CornerRadius = UDim.new(0, 5)

-- Zıplama Ayar Butonu (Jump)
local JumpBtn = Instance.new("TextButton", MF)
JumpBtn.Size, JumpBtn.Position, JumpBtn.BackgroundColor3, JumpBtn.Text, JumpBtn.TextColor3, JumpBtn.Font, JumpBtn.TextSize = UDim2.new(0.9, 0, 0, 32), UDim2.new(0.05, 0, 0.67, 0), Color3.fromRGB(40, 40, 40), "JUMP POWER: " .. tostring(JumpPowerDegeri), Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 13
Instance.new("UICorner", JumpBtn).CornerRadius = UDim.new(0, 5)

local TM = Instance.new("TextLabel", MF) 
TM.Size, TM.Position, TM.Text, TM.TextColor3, TM.Font, TM.TextSize, TM.TextXAlignment, TM.BackgroundTransparency = UDim2.new(0.9, 0, 0, 25), UDim2.new(0.05, 0, 0.85, 0), "TIMING:                 90%", Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 14, Enum.TextXAlignment.Left, 1 

local IF = Instance.new("Frame", SG) 
IF.Size, IF.Position, IF.BackgroundTransparency = UDim2.new(0, 280, 0, 80), UDim2.new(0.38, 0, 0.75, 0), 1 

local IT = Instance.new("TextLabel", IF) 
IT.Size, IT.Text, IT.TextColor3, IT.Font, IT.TextSize, IT.BackgroundTransparency = UDim2.new(1, 0, 0, 30), "FLASH TP", Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 28, 1 

local IS = Instance.new("TextLabel", IF) 
IS.Size, IS.Position, IS.Text, IS.TextColor3, IS.Font, IS.TextSize, IS.BackgroundTransparency = UDim2.new(1, 0, 0, 50), UDim2.new(0, 0, 0.4, 0), "FPS: 60 | PING: --ms\nDISCORD.GG/" .. HubIsmi:upper(), Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold, 14, 1 

-- Hız Ayarlama Fonksiyonu
BoostBtn.MouseButton1Click:Connect(function()
    if WalkSpeedDegeri == 90 then
        WalkSpeedDegeri = 120
    elseif WalkSpeedDegeri == 120 then
        WalkSpeedDegeri = 150
    elseif WalkSpeedDegeri == 150 then
        WalkSpeedDegeri = 30
    elseif WalkSpeedDegeri == 30 then
        WalkSpeedDegeri = 60
    else
        WalkSpeedDegeri = 90
    end
    BoostBtn.Text = "BOOST SPEED: " .. tostring(WalkSpeedDegeri)
    SL.Text = "Speed on Steal: " .. tostring(WalkSpeedDegeri)
end)

-- Zıplama Ayarlama Fonksiyonu
JumpBtn.MouseButton1Click:Connect(function()
    if JumpPowerDegeri == 50 then
        JumpPowerDegeri = 75
    elseif JumpPowerDegeri == 75 then
        JumpPowerDegeri = 100
    elseif JumpPowerDegeri == 100 then
        JumpPowerDegeri = 30
    else
        JumpPowerDegeri = 50
    end
    JumpBtn.Text = "JUMP POWER: " .. tostring(JumpPowerDegeri)
end)

SB.MouseButton1Click:Connect(function() 
    BA = not BA 
    SB.BackgroundColor3 = BA and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(120, 120, 120) 
    SC.Position = BA and UDim2.new(0.5, 0, 0.1, 0) or UDim2.new(0.05, 0, 0.1, 0) 
end) 

FT.MouseButton1Click:Connect(function() 
    FA = not FA 
    FT.Text = FA and "FLASH TP: ON" or "FLASH TP: OFF" 
    FT.TextColor3 = FA and Color3.fromRGB(46, 204, 113) or Color3.fromRGB(231, 76, 60) 
end) 

task.spawn(function() 
    while true do 
        task.wait(1) 
        local fps = math.floor(workspace:GetRealPhysicsFPS()) 
        local ping = math.floor(S.Network.ServerToClientConnectionAveragePing:GetValue() * 1000) 
        IS.Text = "FPS: " .. fps .. " | PING: " .. ping .. "ms\nDISCORD.GG/" .. HubIsmi:upper()
    end 
end) 

task.spawn(function() 
    while true do 
        task.wait(0.2) 
        if BA then 
            pcall(function() 
                local char = LP.Character 
                local root = char and char:FindFirstChild("HumanoidRootPart") 
                local hum = char and char:FindFirstChildOfClass("Humanoid") 
                if root and hum then 
                    hum.WalkSpeed = WalkSpeedDegeri 
                    hum.UseJumpPower = true 
                    hum.JumpPower = JumpPowerDegeri 
                    
                    if FA then 
                        local targetPlayer = nil 
                        local closestDistance = math.huge 
                        for _, p in pairs(P:GetPlayers()) do 
                            if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then 
                                local dist = (root.Position - p.Character.HumanoidRootPart.Position).Magnitude 
                                if dist < closestDistance and dist < 120 then 
                                    closestDistance = dist 
                                    targetPlayer = p 
                                end 
                            end 
                        end 
                        if targetPlayer then 
                            local targetRoot = targetPlayer.Character.HumanoidRootPart 
                            local originalCFrame = root.CFrame 
                            root.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 1.5) 
                            for _, obj in pairs(targetPlayer.Character:GetDescendants()) do 
                                if obj:IsA("ProximityPrompt") then 
                                    fireproximityprompt(obj) 
                                end 
                            end 
                            task.wait(0.05) 
                            root.CFrame = originalCFrame 
                        end 
                    end 
                end 
            end) 
        end 
    end 
end)
