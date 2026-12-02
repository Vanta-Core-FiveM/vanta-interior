-- vanta-interior client: spawns a shell (a whole interior as one frozen object) for the local player and puts
-- them at its door. Every qb-interior export is still here under the same name and signature; they are all
-- built from the Shells table in shared/shells.lua instead of 130 copies of the same function.
--
-- Shells are only ever created on this client (not networked), so nothing here needs the server.

local MODEL_TIMEOUT = 10000 -- ms to wait for a shell model; a paid shell that isn't installed never loads
local IsNew = false          -- the next furnished apartment is a new character's first spawn

local function setNewState(bool) IsNew = bool == true end
RegisterNetEvent('qb-interior:client:SetNewState', setNewState)
AddEventHandler('vanta-interior:client:SetNewState', setNewState)

local function copy(t)
    local c = {}
    for k, v in pairs(t) do c[k] = type(v) == 'table' and copy(v) or v end
    return c
end

local function isCoords(spawn)
    return (type(spawn) == 'table' or type(spawn) == 'vector3' or type(spawn) == 'vector4')
        and tonumber(spawn.x) and tonumber(spawn.y) and tonumber(spawn.z)
end

--- Kept global (qb-interior had it global and some scripts call it).
function TeleportToInterior(x, y, z, h)
    CreateThread(function()
        SetEntityCoords(PlayerPedId(), x, y, z, false, false, false, false)
        SetEntityHeading(PlayerPedId(), h)
        Wait(100)
        DoScreenFadeIn(1000)
    end)
end

local function loadModel(model)
    local hash = type(model) == 'number' and model or joaat(model)
    if not IsModelInCdimage(hash) then return nil end
    RequestModel(hash)
    local giveUp = GetGameTimer() + MODEL_TIMEOUT
    while not HasModelLoaded(hash) do
        if GetGameTimer() > giveUp then return nil end
        Wait(50)
    end
    return hash
end

--- Spawns `model` at `spawn` and teleports the player to spawn + exit.
--- Returns { objects, offsets } like qb-interior, or nil when the model doesn't exist (the screen fades back in
--- instead of staying black forever, which is what qb-interior did for a shell that isn't installed).
local function CreateShell(spawn, exit, model, points)
    if not isCoords(spawn) or type(exit) ~= 'table' or not model then return nil end
    DoScreenFadeOut(500)
    local fadeLimit = GetGameTimer() + 2000
    while not IsScreenFadedOut() and GetGameTimer() < fadeLimit do Wait(10) end

    local hash = loadModel(model)
    if not hash then
        print(('^3[vanta-interior] shell model %s is not installed^7'):format(tostring(model)))
        DoScreenFadeIn(500)
        return nil
    end

    local house = CreateObject(hash, spawn.x, spawn.y, spawn.z, false, false, false)
    FreezeEntityPosition(house, true)
    SetModelAsNoLongerNeeded(hash)

    local offsets = { exit = { x = exit.x, y = exit.y, z = exit.z, h = exit.h or 0.0 } }
    for name, point in pairs(points or {}) do offsets[name] = copy(point) end
    TeleportToInterior(spawn.x + exit.x, spawn.y + exit.y, spawn.z + exit.z, exit.h or 0.0)
    return { { house }, offsets }
end

exports('CreateShell', function(spawn, exitXYZH, model)
    return CreateShell(spawn, exitXYZH, model)
end)

exports('DespawnInterior', function(objects, cb)
    CreateThread(function()
        for _, v in pairs(type(objects) == 'table' and objects or {}) do
            if DoesEntityExist(v) then DeleteEntity(v) end
        end
        if cb then cb() end -- functions from other resources arrive as callable tables
    end)
end)

--- The shell's model and offsets, for scripts that place things inside it.
exports('GetShell', function(name)
    local shell = Shells[name]
    return shell and copy(shell) or nil
end)

-- One export per shell, named as in qb-interior.
for name, shell in pairs(Shells) do
    if name ~= 'CreateApartmentFurnished' then
        exports(name, function(spawn)
            return CreateShell(spawn, shell.exit, shell.model, shell.points)
        end)
    end
end

-- The starting apartment also sets up a brand-new character's clothes the first time.
exports('CreateApartmentFurnished', function(spawn)
    local shell = Shells.CreateApartmentFurnished
    local data = CreateShell(spawn, shell.exit, shell.model, shell.points)
    if data and IsNew then
        IsNew = false
        SetTimeout(750, function()
            if GetResourceState('vanta-clothing') == 'started' then
                TriggerEvent('vanta-clothing:client:CreateFirstCharacter')
            else
                TriggerEvent('qb-clothes:client:CreateFirstCharacter')
            end
        end)
    end
    return data
end)
