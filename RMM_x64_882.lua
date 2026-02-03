--!nocheck
local function Scramble(data)
    local key = 0x7A
    local scrambled = {}
    for i = 1, #data do
        local byte = string.byte(data, i)
        scrambled[i] = bit32.bxor(byte, key) -- XOR gate simulation
    end
    return scrambled
end