local GuiController = {}
GuiController.__index = GuiController

function GuiController.new(mainGui)
    local self = setmetatable({}, GuiController)
    self.mainGui = mainGui
    self.frames = {}
    self.activeFrame = nil
    return self
end

function GuiController:registerFrame(name, frame)
    self.frames[name] = frame
    frame.Visible = false
end

function GuiController:showFrame(name)
    if self.activeFrame then
        self.frames[self.activeFrame].Visible = false
    end
    
    if self.frames[name] then
        self.frames[name].Visible = true
        self.activeFrame = name
    end
end

function GuiController:hideFrame(name)
    if self.frames[name] then
        self.frames[name].Visible = false
        if self.activeFrame == name then
            self.activeFrame = nil
        end
    end
end

function GuiController:getFrame(name)
    return self.frames[name]
end

function GuiController:toggle(name)
    if self.activeFrame == name then
        self:hideFrame(name)
    else
        self:showFrame(name)
    end
end

return GuiController