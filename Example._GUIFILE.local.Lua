-- GuiHNDL v1.4
local loader = require(script.Parent:FindFirstChild("loader.m"))
local data = loader.load()

-- It's safer to check if 'data' exists immediately
local Gui = data 

local function CreateGui()
    if not Gui or not Gui.new then 
        warn("Gui library or 'new' method not found in loader")
        return nil 
    end

    -- 1. Ensure 'SetProperties' is spelled correctly (usually capital P)
    -- 2. Verify 'UDim2' and 'Color3' are available in this environment
    local gui = Gui:new("GUIFUNCT", "Frame", "Name"):SetProperties({
        Size = UDim2.new(0, 200, 0, 100),
        Position = UDim2.new(0.5, -100, 0.5, -50),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    })
    
    return gui
end

-- Return the function so other scripts can call it
-- Example usage: local myGui = require(this_script)()
return CreateGui