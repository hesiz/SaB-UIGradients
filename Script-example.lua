local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Gradients = require(ReplicatedStorage.Packages.Gradients)

local function applyEffect(label, effectName)
    if not label then return end

    local mainGrad = label:FindFirstChildOfClass("UIGradient")
    if not mainGrad then
        mainGrad = Instance.new("UIGradient")
        mainGrad.Rotation = 90
        mainGrad.Parent = label
    end

    local stroke = label:FindFirstChildOfClass("UIStroke")
    if not stroke then
        stroke = Instance.new("UIStroke")
        stroke.Thickness = 1.5
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        stroke.Color = Color3.new(1, 1, 1)
        stroke.Parent = label
    end

    local strokeGrad = stroke:FindFirstChildOfClass("UIGradient")
    if not strokeGrad then
        strokeGrad = Instance.new("UIGradient")
        strokeGrad.Rotation = 90
        strokeGrad.Parent = stroke
    end

    return Gradients.apply(label, effectName)
end
