local WindUI = loadstring(game:HttpGet(
	"https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"
))()

local Window = WindUI:CreateWindow({
	Title = "Poppy's Flower Garden",
	Icon = "flower",
	Author = "Gourdy",
	Folder = "PoppysFlowerGarden",
	Size = UDim2.fromOffset(550, 400)
})


-- MAIN TAB
local MainTab = Window:Tab({
	Title = "Main",
	Icon = "home"
})


-- Fullbright
MainTab:Toggle({
	Title = "Fullbright",
	Default = false,
	Callback = function(Value)

		local Lighting = game:GetService("Lighting")

		if Value then
			_G.OldBrightness = Lighting.Brightness
			_G.OldClockTime = Lighting.ClockTime
			_G.OldShadows = Lighting.GlobalShadows
			_G.OldAmbient = Lighting.OutdoorAmbient

			Lighting.Brightness = 2
			Lighting.ClockTime = 14
			Lighting.GlobalShadows = false
			Lighting.OutdoorAmbient = Color3.fromRGB(128,128,128)

		else
			Lighting.Brightness = _G.OldBrightness or 1
			Lighting.ClockTime = _G.OldClockTime or 12
			Lighting.GlobalShadows = _G.OldShadows or true
			Lighting.OutdoorAmbient = _G.OldAmbient or Color3.fromRGB(0,0,0)
		end

	end
})


-- Instant Skill Check
MainTab:Toggle({
	Title = "Instant Skill Check",
	Default = false,
	Callback = function(Value)

		getgenv().scinstant = Value

		if Value then

			local event = game:GetService("ReplicatedStorage")
				.Events.SkillcheckUpdate

			local ogcb = getcallbackvalue(event,"OnClientInvoke")

			if ogcb then

				local old
				old = hookfunction(ogcb,function(...)

					if getgenv().scinstant then
						return "supercomplete"
					end

					return old(...)
				end)

				print("Skillcheck hooked")

			else
				warn("Skillcheck failed")
			end

		end

	end
})


-- VISUALS TAB
local VisualsTab = Window:Tab({
	Title = "Visuals",
	Icon = "eye"
})


local VisualsEnabled = false


local MonsterNames = {
	"YattaMonster",
	"BoxtenMonster",
	"ShellyMonster",
	"DandyMonster",
	"DyleMonster",
	"PoppyMonster",
	"SquirmMonster",
	"TishaMonster",
	"ShrimpoMonster",
	"ScrapsMonster",
	"GoobMonster",
	"VeeMonster",
	"SproutMonster",
	"CosmoMonster",
	"AstroMonster",
	"PebbleMonster",
	"BlotMonster",
	"LooeyMonster",
	"ToodlesMonster",
	"FlutterMonster",
	"GlistenMonster",
	"FinnMonster",
	"ConnieMonster",
	"RazzleAndDazzleMonster",
	"RodgerMonster",
	"TeaganMonster",
	"BrushaMonster",
	"BrightneyMonster",
	"EggsonMonster",
	"RudieMonster",
	"RibeccaMonster",
	"GigiMonster",
	"GingerMonster",
	"FlyteMonster",
	"SoulvesterMonster",
	"CoalMonster",
	"CocoaMonster",
	"BassieMonster",
	"BobetteMonster",
	"GourdyMonster"
}


local MonsterSet = {}

for _,v in pairs(MonsterNames) do
	MonsterSet[v] = true
end


local function AddESP(model)

	if model:FindFirstChild("MonsterESP") then
		return
	end

	local highlight = Instance.new("Highlight")

	highlight.Name = "MonsterESP"
	highlight.FillColor = Color3.fromRGB(255,0,0)
	highlight.OutlineColor = Color3.fromRGB(255,255,255)

	highlight.FillTransparency = 0.5
	highlight.OutlineTransparency = 0

	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Enabled = VisualsEnabled
	highlight.Parent = model

end


local function Scan()

	for _,v in pairs(workspace:GetDescendants()) do

		if v:IsA("Model")
		and MonsterSet[v.Name] then

			AddESP(v)

		end

	end

end


VisualsTab:Toggle({
	Title = "Monster ESP",
	Default = false,
	Callback = function(Value)

		VisualsEnabled = Value

		Scan()

		for _,v in pairs(workspace:GetDescendants()) do

			if v:FindFirstChild("MonsterESP") then
				v.MonsterESP.Enabled = Value
			end

		end

	end
})


workspace.DescendantAdded:Connect(function(v)

	if VisualsEnabled
	and v:IsA("Model")
	and MonsterSet[v.Name] then

		task.wait(.2)
		AddESP(v)

	end

end)


WindUI:Notify({
	Title = "Poppy's Flower Garden",
	Content = "Loaded successfully!",
	Duration = 3
})
