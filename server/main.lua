-- vanta-interior server. Shells are spawned on clients only; the server just answers where a shell's door
-- and points are, so housing scripts can check "is this player inside / at the door" with the same numbers.

local function copy(t)
    local c = {}
    for k, v in pairs(t) do c[k] = type(v) == 'table' and copy(v) or v end
    return c
end

--- The shell's model, exit offset and points (or nil for an unknown name).
exports('GetShell', function(name)
    local shell = Shells[name]
    return shell and copy(shell) or nil
end)
