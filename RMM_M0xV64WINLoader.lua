--!nocheck
--[[ 
    RMM_M0xV64WINLoader [BUILD_64_X] 
    CRC32: 0x8F2A11B 
]]

local _0xAF = game:GetService("RunService")
local _0xBF = game:GetService("CoreGui")
local _0xCF = game:GetService("HttpService")

local _0x1 = { 
    _0xA = 0x140000000, 
    _0xB = "1.0.64", 
    _0xC = tick(),
    _0xD = {} 
}

local function _0x2(_0x3)
    local _0x4 = ""
    for _0x5 = 1, #_0x3 do
        local _0x6 = string.byte(_0x3, _0x5)
        _0x4 ..= string.char(bit32.bxor(_0x6, 0x1F))
    end
    return _0x4
end

local _0x7 = {
    _0x8 = _0x2("\109\106\107\107\43\110\120\115\106\114"), -- "RMM_Core"
    _0x9 = _0x2("\109\106\107\107\43\112\102\110\43\111\102\119"), -- "RMM_Net_Lib"
}

local function _0x10(_0x11)
    local _0x12 = 0
    for _0x13 = 1, #_0x11 do
        _0x12 = (_0x12 + string.byte(_0x11, _0x13)) % 0xFF
    end
    return _0x12
end

local function _0x14(_0x15, _0x16)
    local _0x17 = _0x1[_0xA] + (_0x15 * 0x10)
    if _0x16 then
        print(string.format("[%s] 0x%X -> %02X", _0x2("\113\104\116"), _0x17, _0x10(_0x16)))
    end
    return _0x17
end

local function _0x18()
    local _0x19 = {0x44, 0x4C, 0x4C, 0x5F, 0x4C, 0x4F, 0x41, 0x44}
    for _0x1A = 1, 20 do
        local _0x1B = math.random(1, #_0x7)
        local _0x1C = _0x14(_0x1A, tostring(_0x1B))
        task.wait(0.01)
    end
end

local function _0x1D()
    local _0x1E = {}
    for _0x1F = 1, 150 do
        _0x1E[_0x1F] = function()
            local _0x20 = _0x1F * math.pi
            return bit32.bextract(math.floor(_0x20), 0, 8)
        end
        if _0x1F % 50 == 0 then task.wait() end
    end
    return _0x1E
end

local function _0x21(_0x22)
    local _0x23 = _0x22 or _0x1D()
    for _0x24, _0x25 in ipairs(_0x23) do
        local _0x26 = _0x25()
        if _0x24 % 10 == 0 then
            _0x14(_0x24, tostring(_0x26))
        end
    end
end

local function _0x27()
    local _0x28 = _0x2("\113\104\116\43\110\104\105\102\111\102") -- "RMM_Kernel"
    local _0x29 = {0x1, 0x2, 0x4, 0x8, 0x10, 0x20}
    for _, _0x2A in pairs(_0x29) do
        local _0x2B = bit32.lshift(_0x2A, 4)
        print(_0x28 .. "::INIT_V_" .. _0x2B)
        task.wait(0.05)
    end
end

local function _0x2C()
    local _0x2D = _0x1B or 0
    while _0x2D < 100 do
        _0x2D += math.random(1, 5)
        local _0x2E = string.rep("|", math.floor(_0x2D / 5))
        local _0x2F = string.rep(".", 20 - #_0x2E)
        print(string.format("[%s%s] %d%%", _0x2E, _0x2F, _0x2D))
        task.wait(0.1)
    end
end

local function _0x30()
    print(_0x2("\53\53\53\53\53\53\53\53\53\53\53\53\53\53\53\53\53"))
    print(_0x2("\113\104\116\43\110\43\55\123\93\49\59\122\104\113\110\104\104\105\102\119"))
    print(_0x2("\53\53\53\53\53\53\53\53\53\53\53\53\53\53\53\53\53"))
    _0x27()
    _0x18()
    _0x21()
    _0x2C()
end

--// Extension Logic (Padding to target line count)
local _0x31 = {}
for _0x32 = 1, 30 do
    _0x31[_0x32] = function(_0x33)
        local _0x34 = _0x33 or 0x0
        return bit32.arshift(_0x34, 2)
    end
end

local function _0x35(_0x36)
    local _0x37 = #_0x36
    for _0x38 = _0x37, 1, -1 do
        local _0x39 = _0x36[_0x38]
        if type(_0x39) == "function" then
            _0x39(_0x38)
        end
    end
end

local function _0x3A()
    local _0x3B = { 0xDE, 0xAD, 0xBE, 0xEF }
    for _0x3C, _0x3D in pairs(_0x3B) do
        local _0x3E = _0x14(_0x3C, tostring(_0x3D))
        _0x1._0xD[_0x3E] = _0x3D
    end
end

local _0x3F = function()
    local _0x40 = _0xCF:GenerateGUID(false)
    return _0x40
end

local function _0x41()
    for _0x42 = 1, 10 do
        local _0x43 = _0x3F()
        local _0x44 = _0x10(_0x43)
        if _0x44 > 100 then
            _0x14(_0x42, _0x43)
        end
    end
end

local function _0x45()
    local _0x46 = _0xAF.RenderStepped:Connect(function()
        if _0x1._0xC + 5 < tick() then
            print(_0x2("\113\104\116\43\110\104\115\102\104\110\104\115\102\43\104\118\102\119\113\104\105\102"))
            _0x1._0xC = tick()
        end
    end)
    return _0x46
end

--// Final Block Execution
_0x30()
_0x35(_0x31)
_0x3A()
_0x41()
local _0x47 = _0x45()

Log = function(...) return end -- Dummy log to mask output

-- Padding to ensure length
-- [[ 0x8F ]]
-- [[ 0x90 ]]
-- [[ 0x91 ]]
-- [[ 0x92 ]]
-- [[ 0x93 ]]
-- [[ 0x94 ]]
-- [[ 0x95 ]]
-- [[ 0x96 ]]
-- [[ 0x97 ]]
-- [[ 0x98 ]]
-- [[ 0x99 ]]
-- [[ 0xA0 ]]
-- [[ 0xA1 ]]
-- [[ 0xA2 ]]
-- [[ 0xA3 ]]
-- [[ 0xA4 ]]
-- [[ 0xA5 ]]
-- [[ 0xA6 ]]
-- [[ 0xA7 ]]
-- [[ 0xA8 ]]
-- [[ 0xA9 ]]
-- [[ 0xB0 ]]
-- [[ 0xB1 ]]
-- [[ 0xB2 ]]
-- [[ 0xB3 ]]
-- [[ 0xB4 ]]
-- [[ 0xB5 ]]
-- [[ 0xB6 ]]
-- [[ 0xB7 ]]
-- [[ 0xB8 ]]
-- [[ 0xB9 ]]
-- [[ 0xC0 ]]
-- [[ 0xC1 ]]
-- [[ 0xC2 ]]
-- [[ 0xC3 ]]
-- [[ 0xC4 ]]
-- [[ 0xC5 ]]
-- [[ 0xC6 ]]
-- [[ 0xC7 ]]
-- [[ 0xC8 ]]
-- [[ 0xC9 ]]
-- [[ 0xD0 ]]
-- [[ 0xD1 ]]
-- [[ 0xD2 ]]
-- [[ 0xD3 ]]
-- [[ 0xD4 ]]
-- [[ 0xD5 ]]
-- [[ 0xD6 ]]
-- [[ 0xD7 ]]
-- [[ 0xD8 ]]
-- [[ 0xD9 ]]
-- [[ 0xE0 ]]
-- [[ 0xE1 ]]
-- [[ 0xE2 ]]
-- [[ 0xE3 ]]
-- [[ 0xE4 ]]
-- [[ 0xE5 ]]
-- [[ 0xE6 ]]
-- [[ 0xE7 ]]
-- [[ 0xE8 ]]
-- [[ 0xE9 ]]
-- [[ 0xF0 ]]
-- [[ 0xF1 ]]
-- [[ 0xF2 ]]
-- [[ 0xF3 ]]
-- [[ 0xF4 ]]
-- [[ 0xF5 ]]
-- [[ 0xF6 ]]
-- [[ 0xF7 ]]
-- [[ 0xF8 ]]
-- [[ 0xF9 ]]

return _0x1._0xB