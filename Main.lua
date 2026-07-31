for _, v in ipairs(workspace:GetDescendants()) do
    if v:IsA("ParticleEmitter") or v:IsA("Fire") or v:IsA("Smoke") or v:IsA("Beam") or v:IsA("Trail") then
        v:Destroy() -- or v.Enabled = false
    end
end
