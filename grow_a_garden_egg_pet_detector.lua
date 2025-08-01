--📌 Grow a Garden Egg + Pet Detector Script
--✅ Safe | Local Only | No injection

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

-- Kriteria nama objek telur
local eggKeywords = { "Egg", "egg", "GoldenEgg", "MysticEgg", "PetEgg" }

-- Fungsi cek apakah objek termasuk egg
local function isEgg(objectName)
	for _, keyword in pairs(eggKeywords) do
		if string.find(objectName, keyword) then
			return true
		end
	end
	return false
end

-- Fungsi untuk mendeteksi pet name dalam egg (jika visible)
local function detectPetInEgg(eggObject)
	for _, child in pairs(eggObject:GetDescendants()) do
		if child:IsA("TextLabel") or child:IsA("TextBox") then
			local text = child.Text
			if text and text ~= "" and not string.find(text:lower(), "egg") then
				return text
			end
		end
	end
	return "❓ Unknown"
end

-- Scan terus-menerus
RunService.RenderStepped:Connect(function()
	for _, obj in pairs(workspace:GetDescendants()) do
		if (obj:IsA("Part") or obj:IsA("MeshPart")) and isEgg(obj.Name) then
			local eggName = obj.Name
			local pos = obj.Position
			local petName = detectPetInEgg(obj)

			print(string.format("🥚 Egg: %s | 📍 Pos: (%.1f, %.1f, %.1f) | 🐾 Pet Inside: %s", eggName, pos.X, pos.Y, pos.Z, petName))
		end
	end
end)

print("[✅] Egg & Pet Detector aktif! Pantau console untuk hasil deteksi.")
