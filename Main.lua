-- VNZZ GMN HUB v3.7 - FIX SUPREMO
if game.CoreGui:FindFirstChild("VNZZ_GMN_V3") then game.CoreGui.VNZZ_GMN_V3:Destroy() end
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "VNZZ_GMN_V3"

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.Size = UDim2.new(0, 280, 0, 380)
MainFrame.Position = UDim2.new(0.3, 0, 0.2, 0)
MainFrame.Active = true
MainFrame.Draggable = true 
Instance.new("UICorner", MainFrame)

local OpenBtn = Instance.new("TextButton", ScreenGui)
OpenBtn.Size = UDim2.new(0, 100, 0, 30)
OpenBtn.Position = UDim2.new(0, 10, 0, 10)
OpenBtn.Text = "ABRIR VNZZ"
OpenBtn.Visible = false
Instance.new("UICorner", OpenBtn)

local function HeaderBtn(txt, x, col, func)
    local b = Instance.new("TextButton", MainFrame)
    b.Size = UDim2.new(0, 30, 0, 30)
    b.Position = UDim2.new(x, 0, 0.02, 0)
    b.Text = txt
    b.BackgroundColor3 = col
    b.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(func)
end

HeaderBtn("X", 0.88, Color3.fromRGB(200, 0, 0), function() ScreenGui:Destroy() end)
HeaderBtn("-", 0.75, Color3.fromRGB(50, 50, 50), function() MainFrame.Visible = false OpenBtn.Visible = true end)
OpenBtn.MouseButton1Click:Connect(function() MainFrame.Visible = true OpenBtn.Visible = false end)

local function CreateTab(name, x)
    local btn = Instance.new("TextButton", MainFrame)
    btn.Size = UDim2.new(0, 80, 0, 30)
    btn.Position = UDim2.new(x, 0, 0.12, 0)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    btn.TextColor3 = Color3.new(1,1,1)
    local p = Instance.new("ScrollingFrame", MainFrame)
    p.Size = UDim2.new(1, 0, 0.75, 0)
    p.Position = UDim2.new(0, 0, 0.25, 0)
    p.Visible = false
    p.BackgroundTransparency = 1
    Instance.new("UIListLayout", p).HorizontalAlignment = Enum.HorizontalAlignment.Center
    btn.MouseButton1Click:Connect(function()
        for _, v in pairs(MainFrame:GetChildren()) do if v:IsA("ScrollingFrame") then v.Visible = false end end
        p.Visible = true
    end)
    return p
end

local pvp = CreateTab("PVP", 0.05)
local farm = CreateTab("FARM", 0.38)
local lag = CreateTab("LAG", 0.71)

local function AddToggle(txt, parent, func)
    local state = false
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(0.9, 0, 0, 40)
    b.Text = txt .. ": OFF"
    b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    b.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(function()
        state = not state
        b.Text = txt .. (state and ": ON" or ": OFF")
        b.BackgroundColor3 = state and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(40, 40, 40)
        func(state)
    end)
end

-- PVP E LAG COM O NOVO ANTI-LAG
AddToggle("LOW POLY", pvp, function(s)
    for _, v in pairs(game:GetDescendants()) do if v:IsA("ParticleEmitter") then v.Enabled = not s end end
end)

AddToggle("ANTI-LAG SUPREMO", lag, function(s)
    if s then
        game:GetService("Lighting").GlobalShadows = false
        settings().Rendering.QualityLevel = 1
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic v.Color = Color3.fromRGB(163, 162, 165)
            elseif v:IsA("Decal") or v:IsA("Texture") then v:Destroy() end
        end
        collectgarbage("collect")
    end
end)

AddToggle("CARTOON", lag, function(s)
    if s then
        for _, p in pairs(game.Players:GetPlayers()) do
            if p.Character then
                for _, v in pairs(p.Character:GetChildren()) do
                    if v:IsA("BasePart") then v.Color = Color3.new(1,1,0) v.Material = "SmoothPlastic" end
                    if v:IsA("Accessory") then v:Destroy() end
                end
            end
        end
    end
end)

pvp.Visible = true
