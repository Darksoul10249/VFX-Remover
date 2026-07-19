local Workspace = game:GetService("Workspace")

local SUPPORTED = {
	ParticleEmitter = true,
	Trail = true,
	Beam = true,
	Fire = true,
	Smoke = true,
	Sparkles = true,
}

local function DisableEffect(instance)
	if not SUPPORTED[instance.ClassName] then
		return
	end

	if instance:IsA("ParticleEmitter") then
		instance.Enabled = false

	elseif instance:IsA("Trail") then
		instance.Enabled = false

	elseif instance:IsA("Beam") then
		instance.Enabled = false

	elseif instance:IsA("Fire") then
		instance.Enabled = false

	elseif instance:IsA("Smoke") then
		instance.Enabled = false

	elseif instance:IsA("Sparkles") then
		instance.Enabled = false
	end
end

-- Bereits vorhandene Effekte deaktivieren
for _, instance in ipairs(Workspace:GetDescendants()) do
	DisableEffect(instance)
end

-- Neu hinzugefügte Effekte automatisch deaktivieren
Workspace.DescendantAdded:Connect(function(instance)
	DisableEffect(instance)
end)
