# vanta-interior

Interior shells for [Vanta Core](https://github.com/Vanta-Core-FiveM/vanta-core) housing. Forked from qb-interior.
Shells by [K4MB1](https://www.k4mb1maps.com/).

- **Shells:** spawns a whole interior as one frozen object (only for the local player) and puts the player at
  its door. Used by [vanta-houses](https://github.com/Vanta-Core-FiveM/vanta-houses),
  [vanta-apartments](https://github.com/Vanta-Core-FiveM/vanta-apartments) and
  [vanta-houserobbery](https://github.com/Vanta-Core-FiveM/vanta-houserobbery).
- **Starter shells included:** apartment, tier 1 house, Trevor's, caravan, Lester's, ranch, container,
  furnished mid apartment, modern and standard motel rooms, Franklin's aunt, medium garage, Michael's, office,
  store and warehouse.
- **K4MB1's paid shells:** every export qb-interior had for them is still here. Install the shell pack and the
  matching export works. Without it, the export fades the screen back in and returns `nil` (qb-interior left the
  player on a black screen forever).
- **One table:** every shell (model, door offset, extra points) is listed once in `shared/shells.lua`, and the
  server can read it, so housing scripts check doors and "inside" against the same numbers the client uses.

## Requirements

- [vanta-core](https://github.com/Vanta-Core-FiveM/vanta-core)

## Installation

Put this folder in your `resources` directory and add, after `vanta-core`:

```cfg
ensure vanta-interior
```

It also answers to the `qb-interior` name, so resources that call `exports['qb-interior']` keep working.

### For other resources

Client:

```lua
-- spawn a shell at `spawn` and put the player at its door; nil if the shell isn't installed
local data = exports['vanta-interior']:CreateTier1House({ x = x, y = y, z = z })
local objects, offsets = data[1], data[2]   -- offsets.exit = { x, y, z, h } relative to spawn

exports['vanta-interior']:DespawnInterior(objects, function() end)
exports['vanta-interior']:CreateShell(spawn, { x = 1.0, y = -2.0, z = 1.0, h = 90.0 }, 'shell_v16low')
```

Every shell export from qb-interior is kept with the same name (`CreateApartmentShell`, `CreateHouseRobbery`,
`CreateApartmentFurnished`, `CreateMichael`, `CreateK4Garage1`, ...). The full list is the `Shells` table in
`shared/shells.lua`.

Server or client:

```lua
exports['vanta-interior']:GetShell('CreateTier1House') -- { model, exit = { x, y, z, h }, points = { ... } }
```

The client event `qb-interior:client:SetNewState(true)` (or `vanta-interior:client:SetNewState`) makes the next
furnished apartment open the first-character clothing menu, as before.

## Security

This resource only runs on the client and has no server events, so there is nothing a cheater can ask it
for. The server export only reads the shell table. Housing resources decide who may enter what and check it
on their server.

### Changes from qb-interior

There were no security holes (no server code). Fixed bugs:

- **The medium garage never loaded:** `CreateGarageMed` asked for `shell_garagemed`, but the streamed shell is
  called `shell_garagem`. The player waited on a black screen forever.
- **The ranch shell errored:** its door offset was written as broken JSON (a trailing comma), so
  `CreateRanchShell` failed and left the screen black.
- **Paid shells that aren't installed left the screen black forever:** every export waited for its model with no
  time limit. Now it gives up after 10 seconds (or at once when the model isn't in the game), fades back in and
  returns `nil`.
- **`CreateFurniMotelStandard` was missing:** qb-houses uses it for tier 16 and the `standardmotel_shell` model
  is streamed here, but the export had been removed. It's back.
- About 1,700 lines of copied functions became one function and a table.

## Testing

```sh
lua tools/test_client.lua
```

Runs the client and server code against fake natives (30 checks: every qb-interior export still exists, the
starter shells use models that are streamed here, the garage and ranch fixes, shells that aren't installed or
never load, the first-character clothing menu, despawning, the server's shell table, and syntax of every file).

## Credits

Based on qb-interior by Kakarot and the QBCore Framework team; their history is kept in this repository's git
log. Shells by K4MB1 (see `k4mb1shellstarter.pdf`).

## License

GPL-3.0, like qb-interior (see LICENSE).
