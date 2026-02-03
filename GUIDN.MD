
# Loading Data from Roblox Studio

## Overview
To load data from Roblox Studio in your GUI handler, you'll need to use Roblox's APIs and DataStoreService.

## Basic Setup

```lua
local DataStoreService = game:GetService("DataStoreService")
local dataStore = DataStoreService:GetDataStore("GuiData")

-- Load data function
local function loadDataFromStudio()
    local success, data = pcall(function()
        return dataStore:GetAsync("guiConfig")
    end)
    
    if success and data then
        return data
    else
        warn("Failed to load data from Roblox Studio")
        return nil
    end
end
```

## Usage in GUI

```lua
local guiData = loadDataFromStudio()
if guiData then
    -- Apply loaded data to GUI elements
    updateGuiElements(guiData)
end
```

## Key Points
- Use `DataStoreService` for persistent data storage
- Wrap data operations in `pcall()` for error handling
- Test in Roblox Studio before publishing
- Ensure API access is enabled in game settings
