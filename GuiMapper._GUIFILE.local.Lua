-- GuiHNDL v1.4 (Fixed)
local loader = require(script.Parent:FindFirstChild("loader.m"))
local data = loader.load()

-- Extract the actual tools from the loader data
local Gui = data.Gui 
local CreateGuiFunct = data.CreateGuiFunct
local Waitfor = data.Waitfor or function(f) f() end -- Fallback if Waitfor isn't in loader

return function()
    -- These functions now use the actual logic from the loader
    local function CreateGuiFunctionFrame()
        Waitfor(CreateGuiFunct)
        return Gui:new({name = "GUIFUNCT", type = 'Frame', id = 'FunctionFrame'}):Setproperties({
            auto = true,
        })
    end

    local function CreateGuiMain()
        Waitfor(CreateGuiFunct)
        return Gui:new({name = "GUIFUNCT", type = 'Frame', id = 'Main'}):Setproperties({
            auto = true,
        })
    end

    local function CreateGuiFileFinder()
        Waitfor(CreateGuiFunct)
        return Gui:new({name = "GUIFUNCT", type = 'Frame', id = 'FileFinder'}):Setproperties({
            auto = true,
        })
    end

    local function CreateGuiImporter()
        Waitfor(CreateGuiFunct)
        return Gui:new({name = "GUIFUNCT", type = 'Frame', id = 'Importer'}):Setproperties({
            auto = true,
        })
    end

    local function CreateGuiMods()
        Waitfor(CreateGuiFunct)
        return Gui:new({name = "GUIFUNCT", type = 'Frame', id = 'Mods'}):Setproperties({
            auto = true,
        })
    end

    -- Return the table of functions so they can be called elsewhere
    return {
        CreateGuiFunctionFrame = CreateGuiFunctionFrame,
        CreateGuiMain = CreateGuiMain,
        CreateGuiFileFinder = CreateGuiFileFinder,
        CreateGuiImporter = CreateGuiImporter,
        CreateGuiMods = CreateGuiMods,
    }
end