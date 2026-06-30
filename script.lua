--[[
    Script: South Bronx: The Trenches - Badan Gede + ESP
    Fitur:
    - Hitbox Expander (Badan Gede)
    - ESP (Player & Item)
    - Speed Hack
    - Auto Farm (Opsional)
]]

-- Konfigurasi Awal
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

-- ======================== HITBOX EXPANDER (BADAN GEDE) ========================
-- Fungsi untuk mengubah ukuran semua bagian tubuh karakter
local function ExpandHitbox(scale)
    if not LocalPlayer.Character then return end
    local character = LocalPlayer.Character
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            -- Mengubah ukuran part
            part.Size = part.Size * scale
            -- Meletakkan ulang posisi agar tidak melayang
            part.Position = part.Position + Vector3.new(0, (part.Size.Y / 2) - (part.Size.Y / 2 / scale), 0)
        end
    end
    print("Ukuran karakter diubah menjadi " .. tostring(scale) .. "x lipat")
end

-- Jalankan Expand Hitbox (Misal 2x lipat)
ExpandHitbox(2.0)

-- ======================== ESP PLAYER ========================
-- Membuat ESP untuk melihat musuh
local function CreateESP(target)
    if not target.Character then return end
    
    local highlight = Instance.new("Highlight")
    highlight.FillColor = Color3.fromRGB(255, 0, 0) -- Merah untuk musuh
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.Adornee = target.Character
    highlight.Parent = target.Character
    return highlight
end

-- Loop untuk mendeteksi pemain baru
for _, player in ipairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        CreateESP(player)
    end
end

Players.PlayerAdded:Connect(function(player)
    if player ~= LocalPlayer then
        player.CharacterAdded:Connect(function()
            CreateESP(player)
        end)
    end
end)

-- ======================== SPEED HACK ========================
-- Meningkatkan kecepatan jalan
local function SpeedHack(speed)
    if not LocalPlayer.Character then return end
    local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = speed
        print("Speed diubah menjadi " .. tostring(speed))
    end
end
SpeedHack(50) -- Kecepatan 50 (normal 16)

-- ======================== WITLIS (Perintah Lainnya) ========================
print("=== Daftar Witlis / Perintah yang Tersedia ===")
print("/e DOA          - Tunjukkan Gestur")
print("/e DOAK         - Tunjukkan Gestur (K) ")
print("/e OGZ          - Tunjukkan Gestur")
print("/e DRILLY       - Tunjukkan Gestur Drill")
print("/e WIPENOSE     - Tunjukkan Gestur Hapus Hidung")
print("/e CR           - Tunjukkan Gestur Crip")
print("/e REYWAY       - Tunjukkan Gestur")
print("")
print("Tips Menghasilkan Uang:")
print("1. Robok Toko Kecil / Diner untuk uang cepat (resiko rendah) [citation:2]")
print("2. Cari ikon JOB di langit untuk bekerja [citation:2]")
print("3. Beli Fake ID dari dealer bertopeng dekat bank untuk membuka rekening [citation:2]")

-- Notifikasi
local function Notify(text)
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "Badan Gede Active",
        Text = text,
        Duration = 5
    })
end

Notify("Script Loaded! Badan Gede dan ESP Aktif!")
