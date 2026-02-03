--!nocheck
local function BalanceThreads()
    local threads = {"RMM_NET", "RMM_GL", "RMM_UI"}
    for _, t in pairs(threads) do
        local priority = math.random(1, 10)
        print(string.format("[THREAD] %s assigned to Core_%d", t, priority))
        task.wait(0.01)
    end
end