**Modules:**
- Controller: `game.ReplicatedStorage.Packages.Gradients`
- Effects: `game.ReplicatedStorage.Packages.Gradients.Effects`

## Available Effects

Effect names are case-sensitive.

### "Zebra"

### "OG"

### many more, you can find them in `game.ReplicatedStorage.Packages.Gradients.Effects`

## Required Structure

The TextLabel needs this exact hierarchy before applying effects to avoid errors:

```
TextLabel
├── UIGradient (Rotation = 90)
└── UIStroke (ApplyStrokeMode = Contextual, Color = 255,255,255)
    └── UIGradient (Rotation = 90)
```

The module automatically animates the Color properties of UIGradients. You don't need to manually configure gradient colors, the script will overwrite them.

### Import

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Gradients = require(ReplicatedStorage.Packages.Gradients)
```

### The apply Function

```lua
local cleanupFunction = Gradients.apply(object, effectName)

-- Example
Gradients.apply(myTextLabel, "Zebra")
```
