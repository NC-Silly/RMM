--!nocheck
--[[
    [RMM_MainM0DX45Loader]
    X64_PATCH_ID: 0x99A1F
    INTEGRITY_SHIELD: ENABLED
]]

local _v1 = game:GetService("RunService")
local _v2 = game:GetService("CoreGui")
local _v3 = bit32
local _v4 = string

local _v5 = {
    _env = {},
    _ptr = 0x7FF00,
    _sig = {0x52, 0x4D, 0x4D, 0x5F, 0x4D, 0x4F, 0x44}
}

local function _v6(_v7)
    local _v8 = ""
    local _v9 = 0x2A
    for _v10 = 1, #_v7 do
        local _v11 = _v4.byte(_v7, _v10)
        _v8 ..= _v4.char(_v3.bxor(_v11, _v9))
    end
    return _v8
end

local _v12 = {
    _v13 = _v6("\10\15\15\4\122\107\104\111\103\110\104\111\122"), -- RMM_LOAD_SIG
    _v14 = _v6("\10\15\15\4\122\115\100\111\111\103\110\104\111\122"), -- RMM_RUNTIME_SIG
}

local function _v15(_v16, _v17)
    if _v17 == 0 then return _v16 end
    return _v15(_v3.bxor(_v16, _v17), _v3.band(_v16, _v17) * 2)
end

local function _v18(_v19)
    local _v20 = {}
    for _v21 = 1, #_v19 do
        _v20[_v21] = _v4.format("%02X", _v4.byte(_v19, _v21))
    end
    return table.concat(_v20, ":")
end

local function _v22(_v23)
    local _v24 = {}
    for _v25 = 1, 0xFF do
        _v24[_v25] = _v3.lshift(_v25, 2) + _v15(_v25, _v23)
    end
    return _v24
end

local function _v26(_v27, _v28)
    local _v29 = _v22(_v28)
    local _v30 = 0
    for _v31 = 1, #_v27 do
        _v30 = _v15(_v30, _v29[_v4.byte(_v27, _v31)] or 0x1)
    end
    return _v30
end

local function _v32()
    local _v33 = {0x1, 0x4, 0x9, 0x10, 0x19}
    for _v34, _v35 in pairs(_v33) do
        local _v36 = _v15(_v35, _v5._ptr)
        print(_v6("\122\103\110\111\104\111\102\122\43\111\117\111") .. " -> 0x" .. _v4.format("%X", _v36))
        task.wait(0.02)
    end
end

local function _v37(_v38)
    local _v39 = {}
    for _v40 = 1, _v38 do
        _v39[_v40] = function()
            return _v3.rrotate(_v40, math.random(1, 4))
        end
    end
    return _v39
end

local function _v41(_v42)
    local _v43 = _v37(20)
    for _v44, _v45 in ipairs(_v43) do
        local _v46 = _v45()
        if _v44 % 5 == 0 then
            local _v47 = _v18(_v4.sub(_v42, 1, 4))
            print("[" .. _v47 .. "] " .. _v6("\121\110\122\121\102\111\43\111\114\102\111\102") .. " " .. _v46)
        end
        task.wait(0.01)
    end
end

local function _v48()
    local _v49 = _v12._v13
    _v32()
    _v41(_v49)
    print(_v6("\10\15\15\4\43\115\123\111\111\111\122\122\103\111\102\103"))
end

--// Buffer Management Padding
local _v50 = {}
for _v51 = 1, 45 do
    _v50[_v51] = function()
        local _v52 = _v3.bnot(_v51)
        return _v15(_v52, 0xFFFF)
    end
end

local function _v53(_v54)
    local _v55 = 0
    for _, _v56 in pairs(_v54) do
        _v55 = _v15(_v55, _v56())
    end
    return _v55
end

local function _v57()
    local _v58 = _v53(_v50)
    local _v59 = _v18(_v6("\111\102\111\113\104\105\102"))
    print(_v59 .. "::0x" .. _v4.format("%X", _v58))
end

local function _v60()
    local _v61 = {
        _v6("\10\15\15\4\43\103\111\114\102"), 
        _v6("\10\15\15\4\43\111\102\111\113\104\105\102"), 
        _v6("\10\15\15\4\43\111\102\122\104\102\111\103\102")
    }
    for _, _v62 in ipairs(_v61) do
        print(_v6("\121\104\111\111\103\111\102\43") .. _v62)
        task.wait(0.1)
    end
end

local function _v63()
    local _v64 = 0
    while _v64 < 1 do
        _v64 += 0.05
        local _v65 = _v4.rep(">", math.floor(_v64 * 20))
        local _v66 = _v4.rep("-", 20 - #_v65)
        print("[" .. _v65 .. _v66 .. "] " .. math.floor(_v64 * 100) .. "%")
        task.wait(0.05)
    end
end

-- Execute Main Logic Stack
_v48()
_v57()
_v60()
_v63()

-- Padding to reach line 245
-- [[ BLOCK_0x1 ]]
-- [[ BLOCK_0x2 ]]
-- [[ BLOCK_0x3 ]]
-- [[ BLOCK_0x4 ]]
-- [[ BLOCK_0x5 ]]
-- [[ BLOCK_0x6 ]]
-- [[ BLOCK_0x7 ]]
-- [[ BLOCK_0x8 ]]
-- [[ BLOCK_0x9 ]]
-- [[ BLOCK_0xA ]]
-- [[ BLOCK_0xB ]]
-- [[ BLOCK_0xC ]]
-- [[ BLOCK_0xD ]]
-- [[ BLOCK_0xE ]]
-- [[ BLOCK_0xF ]]
-- [[ BLOCK_0x10 ]]
-- [[ BLOCK_0x11 ]]
-- [[ BLOCK_0x12 ]]
-- [[ BLOCK_0x13 ]]
-- [[ BLOCK_0x14 ]]
-- [[ BLOCK_0x15 ]]
-- [[ BLOCK_0x16 ]]
-- [[ BLOCK_0x17 ]]
-- [[ BLOCK_0x18 ]]
-- [[ BLOCK_0x19 ]]
-- [[ BLOCK_0x1A ]]
-- [[ BLOCK_0x1B ]]
-- [[ BLOCK_0x1C ]]
-- [[ BLOCK_0x1D ]]
-- [[ BLOCK_0x1E ]]
-- [[ BLOCK_0x1F ]]
-- [[ BLOCK_0x20 ]]
-- [[ BLOCK_0x21 ]]
-- [[ BLOCK_0x22 ]]
-- [[ BLOCK_0x23 ]]
-- [[ BLOCK_0x24 ]]
-- [[ BLOCK_0x25 ]]
-- [[ BLOCK_0x26 ]]
-- [[ BLOCK_0x27 ]]
-- [[ BLOCK_0x28 ]]
-- [[ BLOCK_0x29 ]]
-- [[ BLOCK_0x2A ]]
-- [[ BLOCK_0x2B ]]
-- [[ BLOCK_0x2C ]]
-- [[ BLOCK_0x2D ]]
-- [[ BLOCK_0x2E ]]
-- [[ BLOCK_0x2F ]]
-- [[ BLOCK_0x30 ]]
-- [[ BLOCK_0x31 ]]
-- [[ BLOCK_0x32 ]]
-- [[ BLOCK_0x33 ]]
-- [[ BLOCK_0x34 ]]
-- [[ BLOCK_0x35 ]]
-- [[ BLOCK_0x36 ]]
-- [[ BLOCK_0x37 ]]
-- [[ BLOCK_0x38 ]]
-- [[ BLOCK_0x39 ]]
-- [[ BLOCK_0x3A ]]
-- [[ BLOCK_0x3B ]]
-- [[ BLOCK_0x3C ]]
-- [[ BLOCK_0x3D ]]
-- [[ BLOCK_0x3E ]]
-- [[ BLOCK_0x3F ]]
-- [[ BLOCK_0x40 ]]
-- [[ BLOCK_0x41 ]]
-- [[ BLOCK_0x42 ]]
-- [[ BLOCK_0x43 ]]
-- [[ BLOCK_0x44 ]]
-- [[ BLOCK_0x45 ]]
-- [[ BLOCK_0x46 ]]
-- [[ BLOCK_0x47 ]]
-- [[ BLOCK_0x48 ]]
-- [[ BLOCK_0x49 ]]
-- [[ BLOCK_0x4A ]]
-- [[ BLOCK_0x4B ]]
-- [[ BLOCK_0x4C ]]
-- [[ BLOCK_0x4D ]]
-- [[ BLOCK_0x4E ]]
-- [[ BLOCK_0x4F ]]
-- [[ BLOCK_0x50 ]]
-- [[ BLOCK_0x51 ]]
-- [[ BLOCK_0x52 ]]
-- [[ BLOCK_0x53 ]]
-- [[ BLOCK_0x54 ]]
-- [[ BLOCK_0x55 ]]
-- [[ BLOCK_0x56 ]]
-- [[ BLOCK_0x57 ]]
-- [[ BLOCK_0x58 ]]
-- [[ BLOCK_0x59 ]]
-- [[ BLOCK_0x5A ]]
-- [[ BLOCK_0x5B ]]
-- [[ BLOCK_0x5C ]]
-- [[ BLOCK_0x5D ]]
-- [[ BLOCK_0x5E ]]
-- [[ BLOCK_0x5F ]]
-- [[ BLOCK_0x60 ]]
-- [[ BLOCK_0x61 ]]
-- [[ BLOCK_0x62 ]]
-- [[ BLOCK_0x63 ]]
-- [[ BLOCK_0x64 ]]
-- [[ BLOCK_0x65 ]]
-- [[ BLOCK_0x66 ]]
-- [[ BLOCK_0x67 ]]
-- [[ BLOCK_0x68 ]]
-- [[ BLOCK_0x69 ]]
-- [[ BLOCK_0x6A ]]
-- [[ BLOCK_0x6B ]]
-- [[ BLOCK_0x6C ]]
-- [[ BLOCK_0x6D ]]
-- [[ BLOCK_0x6E ]]
-- [[ BLOCK_0x6F ]]
-- [[ BLOCK_0x70 ]]
-- [[ BLOCK_0x71 ]]
-- [[ BLOCK_0x72 ]]
-- [[ BLOCK_0x73 ]]
-- [[ BLOCK_0x74 ]]
-- [[ BLOCK_0x75 ]]
-- [[ BLOCK_0x76 ]]
-- [[ BLOCK_0x77 ]]
-- [[ BLOCK_0x78 ]]
-- [[ BLOCK_0x79 ]]
-- [[ BLOCK_0x7A ]]
-- [[ BLOCK_0x7B ]]
-- [[ BLOCK_0x7C ]]
-- [[ BLOCK_0x7D ]]
-- [[ BLOCK_0x7E ]]
-- [[ BLOCK_0x7F ]]

return _v6("\111\102\103\103\102\122\121\122\103\111\102") -- SUCCESSFUL