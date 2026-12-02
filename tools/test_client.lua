-- Tests for vanta-interior, run with stock Lua 5.4 against fake natives.
-- Usage (from the repo root): lua tools/test_client.lua
local failures, passes = 0, 0
local realPrint = print
local function check(name, cond, detail)
    if cond then passes = passes + 1 else
        failures = failures + 1
        realPrint('FAIL ' .. name .. (detail ~= nil and (': ' .. tostring(detail)) or ''))
    end
end
print = function() end

local function readFile(path)
    local f = assert(io.open(path, 'rb'))
    local src = f:read('a'):gsub('`([^`\n]*)`', "joaat('%1')")
    f:close()
    return src
end
local function loadFile(path) assert(load(readFile(path), '@' .. path, 't', _G))() end

-- Every export qb-interior had (client/main.lua + client/optional.lua at the fork point).
local QB_EXPORTS = [[
    DespawnInterior CreateShell CreateApartmentFurnished CreateHouseRobbery CreateApartmentShell CreateTier1House 
    CreateTrevorsShell CreateCaravanShell CreateLesterShell CreateRanchShell CreateContainer CreateFurniMid 
    CreateFurniMotelModern CreateFranklinAunt CreateGarageMed CreateMichael CreateOffice1 CreateStore1 
    CreateWarehouse1 CreateMedium2 CreateMedium3 CreateBanham CreateWestons CreateWestons2 CreateClassicHouse 
    CreateClassicHouse2 CreateClassicHouse3 CreateHighend1 CreateHighend2 CreateHighend3 CreateHighend 
    CreateHighendV2 CreateStashHouse CreateStashHouse2 CreateGarageLow CreateGarageHigh CreateOffice2 
    CreateOfficeBig CreateBarber CreateGunstore CreateStore2 CreateStore3 CreateWarehouse2 CreateWarehouse3 
    CreateK4Coke CreateK4Meth CreateK4Weed CreateContainer2 CreateFurniStash1 CreateFurniStash3 CreateFurniLow 
    CreateFurniMotel CreateFurniMotelClassic CreateFurniMotelHigh CreateFurniMotelModern2 CreateFurniMotelModern3 
    CreateCoke CreateCoke2 CreateMeth CreateWeed CreateWeed2 CreateMansion CreateMansion2 CreateMansion3 
    CreateHotel1 CreateHotel2 CreateHotel3 CreateMotel1 CreateMotel2 CreateMotel3 CreateV2Default1 
    CreateV2Default2 CreateV2Default3 CreateV2Default4 CreateV2Default5 CreateV2Default6 CreateV2Deluxe1 
    CreateV2Deluxe2 CreateV2Deluxe3 CreateV2HighEnd1 CreateV2HighEnd2 CreateV2HighEnd3 CreateV2Medium1 
    CreateV2Medium2 CreateV2Medium3 CreateV2Modern1 CreateV2Modern2 CreateV2Modern3 VineWoodHouse1 VineWoodHouse2 
    VineWoodHouse3 CreateK4GunWarehouse CreateK4LuxuryHouse1 CreateK4LuxuryHouse2 CreateK4LuxuryHouse3 
    CreateK4LuxuryHouse4 CreateK4ManorHouse CreateK4Garage1 CreateK4Garage2 CreateK4Garage3 CreateK4Garage4 
    CreateK4Safehouse CreateK4Warehouse CreateK4NewGarage CreateK4NewGarage2 CreateK4NewGarage3 
    CreateK4NewGarage4 CreateK4Basement CreateK4Basement1 CreateK4Basement2 CreateK4Basement3 CreateK4Basement4 
    CreateK4CasinoHotel CreateK4House1 CreateK4House2 CreateK4House3 CreateK4House4 CreateFurnishedOffice1 
    CreateFurnishedOffice2 CreateFurnishedOffice3 CreateFurnishedOffice4 CreateFurnishedOffice5 CreateHoodHouse 
    CreateLaundry CreatePaletoHouse CreateSandyHouse CreateEmptyHouse CreateFurnishedHouse
]]

-- ── fake natives ──
function joaat(s) local h = 0 for i = 1, #s do h = (h * 31 + s:lower():byte(i)) % 4294967296 end return h end
local now = 0
function GetGameTimer() return now end
function Wait(ms) now = now + (ms or 0) end
function CreateThread(fn) fn() end
function SetTimeout(_, fn) fn() end
local installed = {}     -- model hash -> true
local loaded = {}
local requested = {}
function IsModelInCdimage(h) return installed[h] == true end
function RequestModel(h) requested[#requested + 1] = h; loaded[h] = true end
function HasModelLoaded(h) return loaded[h] == true end
function SetModelAsNoLongerNeeded() end
local fade = 'in'
function DoScreenFadeOut() fade = 'out' end
function DoScreenFadeIn() fade = 'in' end
function IsScreenFadedOut() return fade == 'out' end
local ped = { coords = nil, heading = nil }
function PlayerPedId() return 1 end
function SetEntityCoords(_, x, y, z) ped.coords = { x = x, y = y, z = z } end
function SetEntityHeading(_, h) ped.heading = h end
local objects, nextObj = {}, 100
function CreateObject(hash, x, y, z) nextObj = nextObj + 1 objects[nextObj] = { hash = hash, x = x, y = y, z = z } return nextObj end
function FreezeEntityPosition(e) objects[e].frozen = true end
function DoesEntityExist(e) return objects[e] ~= nil end
function DeleteEntity(e) objects[e] = nil end
local events = {}
function TriggerEvent(name) events[#events + 1] = name end
local handlers = {}
function RegisterNetEvent(name, fn) handlers[name] = fn end
function AddEventHandler(name, fn) handlers[name] = fn end
function GetResourceState(name) return name == 'vanta-clothing' and 'started' or 'missing' end
local ex = {}
exports = function(name, fn) ex[name] = fn end

loadFile('shared/shells.lua')
loadFile('client/main.lua')

-- ── every qb export is still there ──
local missing = {}
for name in QB_EXPORTS:gmatch('%S+') do
    if not ex[name] then missing[#missing + 1] = name end
end
check('every qb-interior export still exists', #missing == 0, table.concat(missing, ', '))
check('GetShell is new', ex.GetShell ~= nil)
check('CreateFurniMotelStandard exists again (qb-houses tier 16 called it, qb-interior had dropped it)', ex.CreateFurniMotelStandard ~= nil)

-- ── the starter shells are all streamed here ──
local STARTER = { 'CreateApartmentFurnished', 'CreateHouseRobbery', 'CreateApartmentShell', 'CreateTier1House', 'CreateTrevorsShell',
    'CreateCaravanShell', 'CreateLesterShell', 'CreateRanchShell', 'CreateContainer', 'CreateFurniMid', 'CreateFurniMotelModern',
    'CreateFranklinAunt', 'CreateGarageMed', 'CreateMichael', 'CreateOffice1', 'CreateStore1', 'CreateWarehouse1', 'CreateFurniMotelStandard' }
local notStreamed = {}
for _, name in ipairs(STARTER) do
    local f = io.open('stream/' .. Shells[name].model .. '.ydr', 'rb')
    if f then f:close() else notStreamed[#notStreamed + 1] = name .. ' (' .. Shells[name].model .. ')' end
    installed[joaat(Shells[name].model)] = true
end
check('every starter shell uses a model this resource streams (qb asked for shell_garagemed, the file is shell_garagem)', #notStreamed == 0, table.concat(notStreamed, ', '))

-- ── spawning ──
local spawn = { x = 100.0, y = 200.0, z = -30.0 }
local data = ex.CreateTier1House(spawn)
check('a shell returns { objects, offsets }', type(data) == 'table' and type(data[1]) == 'table' and data[2].exit ~= nil)
local obj = data[1][1]
check('the shell is spawned frozen at the spawn point', objects[obj] and objects[obj].frozen and objects[obj].x == 100.0 and objects[obj].z == -30.0)
check('the player is put at spawn + exit', ped.coords and math.abs(ped.coords.x - (100 + 1.561)) < 1e-6 and math.abs(ped.coords.y - (200 - 14.305)) < 1e-6)
check('the screen fades back in', fade == 'in')
check('the right model', objects[obj].hash == joaat('shell_v16mid'))

local ranch = ex.CreateRanchShell(spawn)
check('the ranch shell works (qb had broken JSON for its exit and errored)', ranch and ranch[2].exit.h == 270.57)

local garage = ex.CreateGarageMed(spawn)
check('the medium garage loads shell_garagem', garage and objects[garage[1][1]].hash == joaat('shell_garagem'))

-- a paid shell that isn't installed
local before = #requested
local none = ex.CreateMansion(spawn)
check('a shell that is not installed returns nil instead of a black screen forever', none == nil and fade == 'in')
check('and does not even request the model', #requested == before)
-- installed but never finishes loading
installed[joaat('shell_banham')] = true
local realRequest = RequestModel
RequestModel = function(h) requested[#requested + 1] = h end
local t0 = now
check('a model that never loads gives up', ex.CreateBanham(spawn) == nil and now - t0 >= 10000 and fade == 'in')
RequestModel = realRequest

check('bad spawn coords are refused', ex.CreateTier1House(nil) == nil and ex.CreateTier1House({ x = 'a' }) == nil)

-- the generic export
local custom = ex.CreateShell(spawn, { x = 1, y = 2, z = 3, h = 90 }, 'shell_v16low')
check('CreateShell(spawn, exit, model) still works', custom and custom[2].exit.h == 90 and ped.coords.z == -27.0)

-- ── the starting apartment ──
local apt = ex.CreateApartmentFurnished(spawn)
check('the furnished apartment returns its stash / clothes / logout points', apt and apt[2].stash and apt[2].clothes and apt[2].logout and apt[2].stash.x == -7.305)
check('no first-character clothing menu unless told', #events == 0)
handlers['qb-interior:client:SetNewState'](true)
ex.CreateApartmentFurnished(spawn)
check('a new character gets the clothing menu once', events[1] == 'vanta-clothing:client:CreateFirstCharacter' and #events == 1)
ex.CreateApartmentFurnished(spawn)
check('and only once', #events == 1)

-- returned offsets are copies
apt[2].stash.x = 999
check('changing what an export returned does not change the shell table', Shells.CreateApartmentFurnished.points.stash.x == -7.305)

-- ── despawning ──
local called = false
ex.DespawnInterior(data[1], function() called = true end)
check('DespawnInterior deletes the objects and calls back', not objects[obj] and called)
ex.DespawnInterior(nil)
check('DespawnInterior with nothing does not error', true)

-- ── server ──
local sx = {}
exports = function(name, fn) sx[name] = fn end
loadFile('server/main.lua')
local s = sx.GetShell('CreateTier1House')
check('the server knows a shell\'s exit', s and s.exit.y == -14.305 and s.model == 'shell_v16mid')
s.exit.y = 0
check('and hands out copies', Shells.CreateTier1House.exit.y == -14.305)
check('unknown shells are nil', sx.GetShell('Nope') == nil)

-- ── every Lua file parses ──
for _, path in ipairs({ 'client/main.lua', 'server/main.lua', 'shared/shells.lua', 'fxmanifest.lua' }) do
    local ok, err = load(readFile(path), '@' .. path)
    check('syntax ' .. path, ok ~= nil, err)
end

realPrint(('%d passed, %d failed'):format(passes, failures))
os.exit(failures == 0 and 0 or 1)
