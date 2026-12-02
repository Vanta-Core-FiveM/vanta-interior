-- Every shell this resource can spawn, by the export name qb-interior used for it.
--   model: the shell's model name
--   exit:  where the player appears (and the door is), as an offset from where the shell is spawned
--   points (optional): other offsets the shell comes with, returned next to `exit`
-- The starter shells are streamed by this resource. The others are K4MB1's paid shells: install them
-- separately and the matching export works; without them the export fades back in and returns nil.
-- Server scripts read this table too (exports['vanta-interior']:GetShell(name)) to know where the door is.

Shells = {
    -- Starter shells (streamed by this resource)
    CreateApartmentFurnished = {
        model = 'furnitured_midapart',
        exit = { x = 1.5, y = -10.0, z = 0.0, h = 358.5 },
        points = {
            clothes = { x = -6.028, y = -9.5, z = 1.2, h = 2.263 },
            stash = { x = -7.305, y = -3.922, z = 0.5, h = 2.263 },
            logout = { x = -0.8, y = 1.0, z = 1.0, h = 2.263 },
        },
    },
    CreateHouseRobbery = { model = 'furnitured_midapart', exit = { x = 1.46, y = -10.33, z = 1.06, h = 0.39 } },
    CreateApartmentShell = { model = 'shell_v16low', exit = { x = 4.693, y = -6.015, z = 1.11, h = 358.634 } },
    CreateTier1House = { model = 'shell_v16mid', exit = { x = 1.561, y = -14.305, z = 1.147, h = 2.263 } },
    CreateTrevorsShell = { model = 'shell_trevor', exit = { x = 0.374, y = -3.789, z = 2.428, h = 358.633 } },
    CreateCaravanShell = { model = 'shell_trailer', exit = { x = -1.4, y = -2.1, z = 3.3, h = 358.634 } },
    CreateLesterShell = { model = 'shell_lester', exit = { x = -1.78, y = -0.795, z = 1.1, h = 270.3 } },
    CreateRanchShell = { model = 'shell_ranch', exit = { x = -1.257, y = -5.469, z = 2.5, h = 270.57 } },
    CreateContainer = { model = 'container_shell', exit = { x = 0.08, y = -5.73, z = 1.24, h = 359.32 } },
    CreateFurniMid = { model = 'furnitured_midapart', exit = { x = 1.46, y = -10.33, z = 1.06, h = 0.39 } },
    CreateFurniMotelModern = { model = 'modernhotel_shell', exit = { x = 4.98, y = 4.35, z = 1.16, h = 179.79 } },
    CreateFranklinAunt = { model = 'shell_frankaunt', exit = { x = -0.36, y = -5.89, z = 1.7, h = 358.21 } },
    CreateGarageMed = { model = 'shell_garagem', exit = { x = 13.9, y = 1.63, z = 1.0, h = 87.05 } },
    CreateMichael = { model = 'shell_michael', exit = { x = -9.49, y = 5.54, z = 9.91, h = 270.86 } },
    CreateOffice1 = { model = 'shell_office1', exit = { x = 1.88, y = 5.06, z = 2.05, h = 180.07 } },
    CreateStore1 = { model = 'shell_store1', exit = { x = -2.61, y = -4.73, z = 1.08, h = 1.0 } },
    CreateWarehouse1 = { model = 'shell_warehouse1', exit = { x = -8.95, y = 0.51, z = 1.04, h = 268.82 } },
    CreateFurniMotelStandard = { model = 'standardmotel_shell', exit = { x = -0.43, y = -2.51, z = 1.0, h = 271.29 } },

    -- Medium Housing Shells V1 https://www.k4mb1maps.com/package/4672307
    CreateMedium2 = { model = 'shell_medium2', exit = { x = 6.04, y = 0.34, z = 1.03, h = 357.99 } },
    CreateMedium3 = { model = 'shell_medium3', exit = { x = 3.32, y = 1.23, z = 2.57, h = 273.46 } },

    -- Modern Housing Shells V1 https://www.k4mb1maps.com/package/4673169
    CreateBanham = { model = 'shell_banham', exit = { x = -3.26, y = -1.63, z = 6.25, h = 90.49 } },
    CreateWestons = { model = 'shell_westons', exit = { x = 4.29, y = 10.59, z = 6.95, h = 183.6 } },
    CreateWestons2 = { model = 'shell_westons2', exit = { x = -1.76, y = 10.62, z = 6.95, h = 179.2 } },

    -- Classic Housing Shells V1 https://www.k4mb1maps.com/package/4673140
    CreateClassicHouse = { model = 'classichouse_shell', exit = { x = 4.78, y = -2.11, z = 5.26, h = 87.93 } },
    CreateClassicHouse2 = { model = 'classichouse2_shell', exit = { x = 4.78, y = -2.09, z = 5.26, h = 90.58 } },
    CreateClassicHouse3 = { model = 'classichouse3_shell', exit = { x = 4.78, y = -2.12, z = 5.26, h = 91.6 } },

    -- Highend Housing Shells V1 https://www.k4mb1maps.com/package/4673131
    CreateHighend1 = { model = 'shell_apartment1', exit = { x = -2.23, y = 9.01, z = 8.69, h = 178.81 } },
    CreateHighend2 = { model = 'shell_apartment2', exit = { x = -2.25, y = 9.0, z = 8.69, h = 177.86 } },
    CreateHighend3 = { model = 'shell_apartment3', exit = { x = 11.75, y = 4.55, z = 8.13, h = 129.16 } },

    -- Deluxe Housing Shells V1 https://www.k4mb1maps.com/package/4673159
    CreateHighend = { model = 'shell_highend', exit = { x = -22.37, y = -0.33, z = 7.26, h = 267.73 } },
    CreateHighendV2 = { model = 'shell_highendv2', exit = { x = -10.51, y = 0.86, z = 6.56, h = 270.38 } },

    -- Stash House Shells https://www.k4mb1maps.com/package/4673273
    CreateStashHouse = { model = 'stashhouse_shell', exit = { x = 20.88, y = -0.4, z = 15.42, h = 86.54 } },
    CreateStashHouse2 = { model = 'stashhouse2_shell', exit = { x = -1.98, y = 2.26, z = 1.0, h = 263.81 } },

    -- Garage Shells https://www.k4mb1maps.com/package/4673177
    CreateGarageLow = { model = 'shell_garages', exit = { x = 5.85, y = 3.86, z = 1.0, h = 180.05 } },
    CreateGarageHigh = { model = 'shell_garagel', exit = { x = 12.02, y = -14.3, z = 0.99, h = 89.42 } },

    -- Office Shells https://www.k4mb1maps.com/package/4673258
    CreateOffice2 = { model = 'shell_office2', exit = { x = 3.66, y = -1.94, z = 1.26, h = 92.73 } },
    CreateOfficeBig = { model = 'shell_officebig', exit = { x = -12.48, y = 1.91, z = 5.3, h = 175.13 } },

    -- Store Shells https://www.k4mb1maps.com/package/4673264
    CreateBarber = { model = 'shell_barber', exit = { x = 1.54, y = 5.4, z = 1.0, h = 175.27 } },
    CreateGunstore = { model = 'shell_gunstore', exit = { x = -1.02, y = -5.43, z = 1.03, h = 359.77 } },
    CreateStore2 = { model = 'shell_store2', exit = { x = -0.64, y = -5.07, z = 1.02, h = 1.91 } },
    CreateStore3 = { model = 'shell_store3', exit = { x = -0.14, y = -7.87, z = 2.01, h = 358.15 } },

    -- Warehouse Shells https://www.k4mb1maps.com/package/4673185
    CreateWarehouse2 = { model = 'shell_warehouse2', exit = { x = 12.51, y = -0.01, z = 1.03, h = 94.52 } },
    CreateWarehouse3 = { model = 'shell_warehouse3', exit = { x = 2.61, y = -1.65, z = 1.0, h = 85.2 } },

    -- Highend Lab Shells https://www.k4mb1maps.com/package/4698329
    CreateK4Coke = { model = 'k4coke_shell', exit = { x = -11.06, y = -2.52, z = 22.64, h = 272.51 } },
    CreateK4Meth = { model = 'k4meth_shell', exit = { x = -11.06, y = -2.48, z = 9.47, h = 277.54 } },
    CreateK4Weed = { model = 'k4weed_shell', exit = { x = -11.05, y = -2.5, z = 20.96, h = 283.97 } },

    -- Furnished Stash House Shells https://www.k4mb1maps.com/package/4672293
    CreateContainer2 = { model = 'container2_shell', exit = { x = 0.02, y = -5.37, z = 1.12, h = 355.28 } },
    CreateFurniStash1 = { model = 'stashhouse1_shell', exit = { x = 21.41, y = -0.52, z = 19.33, h = 85.84 } },
    CreateFurniStash3 = { model = 'stashhouse3_shell', exit = { x = -0.003, y = 5.5, z = 3.04, h = 180.77 } },

    -- Furnished Housing Shells https://www.k4mb1maps.com/package/4672272
    CreateFurniLow = { model = 'furnitured_lowapart', exit = { x = 5.05, y = -1.39, z = 3.0, h = 357.14 } },
    CreateFurniMotel = { model = 'furnitured_motel', exit = { x = -1.51, y = -3.99, z = 1.08, h = 1.28 } },

    -- Furnished Motel Shells https://www.k4mb1maps.com/package/4672296
    CreateFurniMotelClassic = { model = 'classicmotel_shell', exit = { x = 0.045, y = -3.707, z = 1.05, h = 351.86 } },
    CreateFurniMotelHigh = { model = 'highendmotel_shell', exit = { x = 3.21, y = 3.5, z = 1.16, h = 178.23 } },

    -- Furnished Modern Hotels https://www.k4mb1maps.com/package/4672290
    CreateFurniMotelModern2 = { model = 'modernhotel2_shell', exit = { x = 4.87, y = 4.38, z = 1.16, h = 176.4 } },
    CreateFurniMotelModern3 = { model = 'modernhotel3_shell', exit = { x = 4.95, y = 4.38, z = 1.16, h = 176.01 } },

    -- Drug Lab Shells https://www.k4mb1maps.com/package/4672285
    CreateCoke = { model = 'shell_coke1', exit = { x = -6.24, y = 8.48, z = 1.0, h = 179.3 } },
    CreateCoke2 = { model = 'shell_coke2', exit = { x = -6.32, y = 8.6, z = 1.03, h = 179.23 } },
    CreateMeth = { model = 'shell_meth', exit = { x = -6.39, y = 8.54, z = 1.03, h = 178.84 } },
    CreateWeed = { model = 'shell_weed', exit = { x = 17.46, y = 11.71, z = 1.01, h = 88.37 } },
    CreateWeed2 = { model = 'shell_weed2', exit = { x = 17.85, y = 11.75, z = 1.01, h = 88.11 } },

    -- Mansion Housing Shells https://www.k4mb1maps.com/package/4783251
    CreateMansion = { model = 'k4_mansion_shell', exit = { x = -0.32, y = -0.68, z = 7.86, h = 178.98 } },
    CreateMansion2 = { model = 'k4_mansion2_shell', exit = { x = -0.32, y = -0.57, z = 7.86, h = 178.74 } },
    CreateMansion3 = { model = 'k4_mansion3_shell', exit = { x = -0.18, y = -0.57, z = 7.86, h = 180.76 } },

    -- Empty Hotel Shells https://www.k4mb1maps.com/package/4811134
    CreateHotel1 = { model = 'k4_hotel1_shell', exit = { x = 4.94, y = 4.39, z = 1.17, h = 177.55 } },
    CreateHotel2 = { model = 'k4_hotel2_shell', exit = { x = 4.99, y = 4.39, z = 1.17, h = 178.62 } },
    CreateHotel3 = { model = 'k4_hotel3_shell', exit = { x = 4.9, y = 4.39, z = 1.17, h = 182.13 } },

    -- Empty Motel Shells https://www.k4mb1maps.com/package/4811137
    CreateMotel1 = { model = 'k4_motel1_shell', exit = { x = -0.46, y = -2.46, z = 1.0, h = 274.07 } },
    CreateMotel2 = { model = 'k4_motel2_shell', exit = { x = 0.06, y = -3.75, z = 1.05, h = 359.4 } },
    CreateMotel3 = { model = 'k4_motel3_shell', exit = { x = 3.13, y = 3.5, z = 1.16, h = 182.53 } },

    -- Default Shells V2 https://www.k4mb1maps.com/package/5015832
    CreateV2Default1 = { model = 'default_housing1_k4mb1', exit = { x = -2.32, y = -0.63, z = 1.6, h = 272.87 } },
    CreateV2Default2 = { model = 'default_housing2_k4mb1', exit = { x = -5.14, y = -5.05, z = 3.18, h = 270.61 } },
    CreateV2Default3 = { model = 'default_housing3_k4mb1', exit = { x = -1.35, y = -2.06, z = 1.11, h = 1.14 } },
    CreateV2Default4 = { model = 'default_housing4_k4mb1', exit = { x = 0.13, y = -3.85, z = 1.09, h = 1.71 } },
    CreateV2Default5 = { model = 'default_housing5_k4mb1', exit = { x = 1.42, y = -14.34, z = 1.14, h = 0.87 } },
    CreateV2Default6 = { model = 'default_housing6_k4mb1', exit = { x = 4.75, y = -6.49, z = 1.03, h = 359.6 } },

    -- Deluxe Shells V2 https://www.k4mb1maps.com/package/5043817
    CreateV2Deluxe1 = { model = 'deluxe_housing1_k4mb1', exit = { x = -22.28, y = -0.45, z = 7.26, h = 268.97 } },
    CreateV2Deluxe2 = { model = 'deluxe_housing2_k4mb1', exit = { x = -10.3, y = 0.87, z = 6.55, h = 274.91 } },
    CreateV2Deluxe3 = { model = 'deluxe_housing3_k4mb1', exit = { x = -9.37, y = 5.66, z = 1.08, h = 270.04 } },

    -- Highend Shells V2 https://www.k4mb1maps.com/package/5043819
    CreateV2HighEnd1 = { model = 'highend_housing1_k4mb1', exit = { x = -2.22, y = 9.02, z = 8.69, h = 182.64 } },
    CreateV2HighEnd2 = { model = 'highend_housing2_k4mb1', exit = { x = -2.22, y = 8.97, z = 8.69, h = 171.95 } },
    CreateV2HighEnd3 = { model = 'highend_housing3_k4mb1', exit = { x = 11.48, y = 4.5, z = 6.42, h = 128.15 } },

    -- Medium Shells V2 https://www.k4mb1maps.com/package/5043821
    CreateV2Medium1 = { model = 'medium_housing1_k4mb1', exit = { x = -0.24, y = -5.66, z = 1.71, h = 1.5 } },
    CreateV2Medium2 = { model = 'medium_housing2_k4mb1', exit = { x = 6.04, y = 0.34, z = 1.03, h = 357.99 } },
    CreateV2Medium3 = { model = 'medium_housing3_k4mb1', exit = { x = 3.42, y = 1.18, z = 1.01, h = 274.17 } },

    -- Modern Shells V2 https://www.k4mb1maps.com/package/5043818
    CreateV2Modern1 = { model = 'modern_housing1_k4mb1', exit = { x = 4.29, y = 10.52, z = 6.3, h = 178.92 } },
    CreateV2Modern2 = { model = 'modern_housing2_k4mb1', exit = { x = -1.76, y = 10.37, z = 6.3, h = 184.71 } },
    CreateV2Modern3 = { model = 'modern_housing3_k4mb1', exit = { x = -3.39, y = -1.45, z = 5.65, h = 90.77 } },

    -- K4mv1 Vinewood V2 Shells -- https://www.k4mb1maps.com/package/5251329
    VineWoodHouse1 = { model = 'vinewood_housing1_k4mb1', exit = { x = 11.86, y = -2.73, z = 3.96, h = 2.11 } },
    VineWoodHouse2 = { model = 'vinewood_housing2_k4mb1', exit = { x = 1.57, y = 4.96, z = 9.63, h = 2.11 } },
    VineWoodHouse3 = { model = 'vinewood_housing3_k4mb1', exit = { x = 3.41, y = 7.11, z = 2.76, h = 2.11 } },

    -- K4MB1 September Update
    CreateK4GunWarehouse = { model = 'gunworkshop_k4mb1', exit = { x = 0.29, y = 4.74, z = 0.0, h = 179.603 } },
    CreateK4LuxuryHouse1 = { model = 'luxury_housing1_k4mb1', exit = { x = -6.344, y = -1.035, z = 3.0, h = 268.09 } },
    CreateK4LuxuryHouse2 = { model = 'luxury_housing2_k4mb1', exit = { x = -6.344, y = -1.035, z = 3.0, h = 268.09 } },
    CreateK4LuxuryHouse3 = { model = 'luxury_housing3_k4mb1', exit = { x = -6.344, y = -1.035, z = 3.0, h = 268.09 } },
    CreateK4LuxuryHouse4 = { model = 'luxury_housing4_k4mb1', exit = { x = -6.344, y = -1.035, z = 3.0, h = 268.09 } },
    CreateK4ManorHouse = { model = 'manor_housing1_k4mb1', exit = { x = 6.84, y = -9.137, z = 13.0, h = 359.318 } },
    CreateK4Garage1 = { model = 'new_garages1_k4mb1', exit = { x = 0.0, y = 14.13, z = 1.827, h = 183.492 } },
    CreateK4Garage2 = { model = 'new_garages2_k4mb1', exit = { x = -3.738, y = -0.097, z = 1.427, h = 268.67 } },
    CreateK4Garage3 = { model = 'new_garages3_k4mb1', exit = { x = -3.738, y = -0.097, z = 1.427, h = 268.67 } },
    CreateK4Garage4 = { model = 'new_garages4_k4mb1', exit = { x = 8.807, y = 1.58, z = 1.44, h = 93.088 } },
    CreateK4Safehouse = { model = 'safehouse_k4mb1', exit = { x = -5.317, y = 1.032, z = 1.44, h = 269.149 } },
    CreateK4Warehouse = { model = 'warehouse_k4mb1', exit = { x = 13.414, y = -7.386, z = 2.54, h = 90.148 } },

    -- New Garages https://www.k4mb1maps.com/package/5294668
    CreateK4NewGarage = { model = 'new_garages1_k4mb1', exit = { x = -0.01, y = 13.742, z = 5.216, h = 180.0 } },
    CreateK4NewGarage2 = { model = 'new_garages2_k4mb1', exit = { x = -3.885, y = 0.018, z = 0.12, h = 271.723 } },
    CreateK4NewGarage3 = { model = 'new_garages3_k4mb1', exit = { x = -3.557, y = -0.224, z = 0.113, h = 269.101 } },
    CreateK4NewGarage4 = { model = 'new_garages4_k4mb1', exit = { x = 8.948, y = 1.714, z = 0.05, h = 95.899 } },

    -- Basement Shells
    CreateK4Basement = { model = 'k4mb1_basement1_shell', exit = { x = -5.08, y = -4.33, z = 5.9, h = 3.45 } },
    CreateK4Basement1 = { model = 'k4mb1_basement2_shell', exit = { x = -5.08, y = -4.33, z = 5.9, h = 3.45 } },
    CreateK4Basement2 = { model = 'k4mb1_basement3_shell', exit = { x = -5.08, y = -4.33, z = 5.9, h = 3.45 } },
    CreateK4Basement3 = { model = 'k4mb1_basement4_shell', exit = { x = -5.08, y = -4.33, z = 5.9, h = 3.45 } },
    CreateK4Basement4 = { model = 'k4mb1_basement5_shell', exit = { x = -5.08, y = -4.33, z = 5.9, h = 3.45 } },

    -- Casino Hotel
    CreateK4CasinoHotel = { model = 'k4mb1_casinohotel_shell', exit = { x = -3.03, y = -0.03, z = 0.1, h = 266.89 } },

    -- New Houses
    CreateK4House1 = { model = 'k4mb1_house1_shell', exit = { x = -8.33, y = 1.01, z = 2.02, h = 270.22 } },
    CreateK4House2 = { model = 'k4mb1_house2_shell', exit = { x = -8.33, y = 1.01, z = 2.02, h = 270.22 } },
    CreateK4House3 = { model = 'k4mb1_house3_shell', exit = { x = 9.0, y = -7.43, z = 2.02, h = 1.04 } },
    CreateK4House4 = { model = 'k4mb1_house4_shell', exit = { x = -2.22, y = -2.5, z = 0.7, h = 357.22 } },

    -- Furnished Offices
    CreateFurnishedOffice1 = { model = 'k4mb1_furnishedoffice1_shell', exit = { x = 3.33, y = -2.05, z = 1.39, h = 92.2 } },
    CreateFurnishedOffice2 = { model = 'k4mb1_furnishedoffice2_shell', exit = { x = 4.42, y = 3.54, z = 1.36, h = 179.63 } },
    CreateFurnishedOffice3 = { model = 'k4mb1_furnishedoffice3_shell', exit = { x = -0.66, y = 5.81, z = 1.51, h = 90.57 } },
    CreateFurnishedOffice4 = { model = 'k4mb1_furnishedoffice4_shell', exit = { x = 8.6, y = -2.28, z = 1.56, h = 91.17 } },
    CreateFurnishedOffice5 = { model = 'k4mb1_furnishedoffice5_shell', exit = { x = 3.19, y = -13.87, z = 1.26, h = 2.37 } },

    -- Hood House
    CreateHoodHouse = { model = 'k4mb1_hoodhouse1_shell', exit = { x = -2.49, y = -7.38, z = 2.01, h = 93.19 } },

    -- Laundry Shell
    CreateLaundry = { model = 'k4mb1_laundry_shell', exit = { x = 10.45, y = -5.7, z = 3.37, h = 5.13 } },

    -- Paleto House
    CreatePaletoHouse = { model = 'k4mb1_palhouse1_shell', exit = { x = -0.92, y = 5.65, z = 3.34, h = 90.05 } },

    -- Sandy House
    CreateSandyHouse = { model = 'k4mb1_sandyhouse1_shell', exit = { x = 1.65, y = -4.6, z = 3.19, h = 2.53 } },

    -- Empty House
    CreateEmptyHouse = { model = 'kambi_emptyhouse1', exit = { x = -0.42, y = -2.35, z = 1.91, h = 271.88 } },

    -- Furnished House
    CreateFurnishedHouse = { model = 'kambi_furnishedhouse1', exit = { x = -0.47, y = -2.38, z = 1.9, h = 274.87 } },
}
