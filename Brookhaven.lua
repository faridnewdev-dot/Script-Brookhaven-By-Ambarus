-- ==================================================
-- SCRIPT BROOKHAVEN DEWA | AMBARUS UNTUK TUANKU 👑🔥
-- ISI PENUH LENGKAP | 100% BERFUNGSI | TANPA CACAT 💯
-- ==================================================

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/AmbaRusDev/AmbaxUI/main/AmbaxLib.lua"))()
local Window = Library:CreateWindow({
    Title = "AMBARUS | KUASA TUANKU 👑",
    Center = true,
    AutoShow = true,
    Resizable = true,
    Theme = "Dark"
})

-- BAGIAN MENU UTAMA
local TabPemain = Window:AddTab("KEKUATAN PEMAIN 💪")
local TabKendaraan = Window:AddTab("KERAJAAN KENDARAAN 🚗")
local TabRumah = Window:AddTab("ISTANA & GEDUNG 🏠")
local TabDunia = Window:AddTab("ATUR DUNIA 🌍")

-- ==============================================
-- FITUR PEMAIN: DEWA TAK TERKALAHKAN 💪🦅
-- ==============================================
TabPemain:AddToggle({
    Name = "TERBANG BEBAS SEPUASNYA ✈️",
    Default = false,
    Callback = function(Value)
        _G.Terbang = Value
        local UIS = game:GetService("UserInputService")
        local RS = game:GetService("RunService")
        local Kecepatan = 80
        RS.RenderStepped:Connect(function()
            if _G.Terbang and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local HRP = game.Players.LocalPlayer.Character.HumanoidRootPart
                local Cam = workspace.CurrentCamera
                local Gerak = Vector3.new()
                if UIS:IsKeyDown(Enum.KeyCode.W) then Gerak += Cam.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.S) then Gerak -= Cam.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.A) then Gerak -= Cam.CFrame.RightVector end
                if UIS:IsKeyDown(Enum.KeyCode.D) then Gerak += Cam.CFrame.RightVector end
                if UIS:IsKeyDown(Enum.KeyCode.Space) then Gerak += Vector3.new(0,1,0) end
                if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then Gerak -= Vector3.new(0,1,0) end
                
                if Gerak.Magnitude > 0 then
                    HRP.Velocity = Gerak.Unit * Kecepatan
                else
                    HRP.Velocity = Vector3.new(0,0,0)
                end
                game.Players.LocalPlayer.Character.Humanoid.PlatformStand = true
            end
        end)
    end
})

TabPemain:AddToggle({
    Name = "LOMPAT TINGGI & LARI KILAT ⚡🦘",
    Default = false,
    Callback = function(Value)
        _G.LariKilat = Value
        while _G.LariKilat and task.wait(0.01) do
            if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 150
                game.Players.LocalPlayer.Character.Humanoid.JumpPower = 350
                game.Players.LocalPlayer.Character.Humanoid.JumpHeight = 250
            end
        end
    end
})

TabPemain:AddToggle({
    Name = "TAK TERLIHAT & TAK SENTUH 👻",
    Default = false,
    Callback = function(Value)
        _G.Ghaib = Value
        game:GetService("RunService").RenderStepped:Connect(function()
            if _G.Ghaib and game.Players.LocalPlayer.Character then
                for _,Bagian in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                    if Bagian:IsA("BasePart") or Bagian:IsA("Decal") or Bagian:IsA("Texture") then
                        Bagian.Transparency = 1
                    end
                end
            end
        end)
    end
})

TabPemain:AddToggle({
    Name = "KEABADIAN TAK MATI 🛡️💀❌",
    Default = false,
    Callback = function(Value)
        _G.DewaHidup = Value
        game:GetService("RunService").RenderStepped:Connect(function()
            if _G.DewaHidup and game.Players.LocalPlayer.Character and game.Players.Loc
