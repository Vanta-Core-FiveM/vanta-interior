fx_version 'cerulean'
game 'gta5'
lua54 'yes'
name 'vanta-interior'
author 'Vanta Core (based on qb-interior by Kakarot; shells by K4MB1)'
description 'Interior shells for Vanta Core housing: spawns a shell for the player and puts them at its door'
version '2.0.0'
repository 'https://github.com/Vanta-Core-FiveM/vanta-interior'
this_is_a_map 'yes'

-- Resources that use qb-interior's exports (CreateHouseRobbery, CreateApartmentFurnished, ...) keep working.
provide 'qb-interior'

dependency 'vanta-core'

shared_script 'shared/shells.lua'
client_script 'client/main.lua'
server_script 'server/main.lua'

files {
    'stream/starter_shells_k4mb1.ytyp'
}

data_file 'DLC_ITYP_REQUEST' 'stream/starter_shells_k4mb1.ytyp'
