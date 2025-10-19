local prop = nil
local cardboard = nil
local meat = nil
local packing = 0

Citizen.CreateThread(function()
    while true do
		local sleep = 1000
        local plyCoords = GetEntityCoords(PlayerPedId())
        local PackPigLoc = vec3(Config.PigActionsCoords.PackPig.x, Config.PigActionsCoords.PackPig.y, Config.PigActionsCoords.PackPig.z)
        local distance2 = #(plyCoords - PackPigLoc)
        if distance2 <= 1.0 and packing == 0 then
			sleep = 0
            CATX.Draw3DText(Config.PigActionsCoords.PackPig.x, Config.PigActionsCoords.PackPig.y, Config.PigActionsCoords.PackPig.z, "Press ~g~[E]~w~ To pack pig")
        elseif distance2 <= 2.0 and packing == 1 then
			sleep = 0
            CATX.Draw3DText(Config.PigActionsCoords.PackPig.x, Config.PigActionsCoords.PackPig.y, Config.PigActionsCoords.PackPig.z, "Press ~g~[G]~w~ To stop packing")
            CATX.Draw3DText(Config.PigActionsCoords.PackPig.x, Config.PigActionsCoords.PackPig.y, Config.PigActionsCoords.PackPig.z + 0.1, "Press ~g~[E]~w~ To keep packing")
        end
		if distance2 <= 1.0 then
			sleep = 0
            if IsControlJustPressed(0, 38) then
                PackMeat()
            elseif IsControlJustPressed(0, 47) then
                StopMeatPacking()
            end
        end
		Citizen.Wait(sleep)
    end
end)

function StopMeatPacking()
	local ped = PlayerPedId()
	FreezeEntityPosition(ped, false)
	packing = 0
	ClearPedTasks(ped)
end

function PackMeat()
    local quantity = exports.ox_inventory:Search('count', 'raw_meat')

    if quantity >= 5 then
        local ped = PlayerPedId()
        SetEntityHeading(ped, 40.0)
        local PedCoords = GetEntityCoords(ped)
        local meat = CreateObject(GetHashKey('prop_cs_steak'), PedCoords.x, PedCoords.y, PedCoords.z, true, true, true)
        AttachEntityToEntity(meat, ped, GetPedBoneIndex(ped, 0x49D9), 0.15, 0.0, 0.01, 0.0, 0.0, 0.0, false, false, false, false, 2, true)

        local cardboard = CreateObject(GetHashKey('prop_cs_clothes_box'), PedCoords.x, PedCoords.y, PedCoords.z, true, true, true)
        AttachEntityToEntity(cardboard, ped, GetPedBoneIndex(ped, 57005), 0.13, 0.0, -0.16, 250.0, -30.0, 0.0, false, false, false, false, 2, true)

        packing = 1
        CATX.LoadAnim("anim@heists@ornate_bank@grab_cash_heels")
        TaskPlayAnim(ped, "anim@heists@ornate_bank@grab_cash_heels", "grab", 8.0, -8.0, -1, 1, 0, false, false, false)
        FreezeEntityPosition(ped, true)

        LocalPlayer.state.invBusy = true
        LocalPlayer.state.DisableHandsUp = true
        LocalPlayer.state.DisablePointFinger = true
        LocalPlayer.state.isEmoteDisable = true

        lib.progressBar({
            duration = 6500, 
            label = 'Packaging Raw Meat...', 
            useWhileDead = false, 
            canCancel = false, 
            controlDisables = {disableMovement = true, disableMouse = false, disableCombat = true}
        })

        TriggerServerEvent('catx_grindings:GiveProcessedItem', 'packaging_success')
        
        ClearPedTasks(ped)
        DeleteEntity(cardboard)
        DeleteEntity(meat)

        LocalPlayer.state.invBusy = false
        LocalPlayer.state.DisableHandsUp = false
        LocalPlayer.state.DisablePointFinger = false
        LocalPlayer.state.isEmoteDisable = false

    else
        lib.notify({
            id = 'grindings',
            title = 'RAVENS',
            description = 'You need at least 5 Raw Meat to proceed.',
            type = 'error',
            duration = 5000
        })
    end
end



local isHarvesting = false
local isHunting = false
local animals = {-1323586730}

HuntingMan = {
    [1] = {
        text = '[E] Access Hunting',
        pos = vector3(2483.0754, 4695.4834, 33.8984),
        heading = 46.534,
        people = 0xDB9C0997,
    },
}

Citizen.CreateThread(function()
    while true do
        local sleep = 1000
        local pedCoords = GetEntityCoords(PlayerPedId())
        for i = 1, #HuntingMan, 1 do
            local distSell = #(pedCoords - HuntingMan[i].pos)
            if distSell <= 1.0 and not isSelling then
                sleep = 1
                CATX.Draw3DText(HuntingMan[i].pos.x, HuntingMan[i].pos.y, HuntingMan[i].pos.z, HuntingMan[i].text)
                
                if IsControlJustReleased(0, 38) then
                    if not isHunting then
						lib.registerContext({
							id = 'start_hunting',
							title = 'Hunting',
							options = {
								{
									title = 'Start Hunting',
									description = 'Hunt and Harvest Meats',
									event = 'nw_hunting:options',
                                    args = {
                                        value = true,
                                    }
								}
							},
						})
						lib.showContext('start_hunting')
                    elseif isHunting then
						lib.registerContext({
							id = 'stop_hunting',
							title = 'Hunting',
							options = {
								{
									title = 'Stop Hunting',
									description = 'Take a break fo hunting.',
									event = 'nw_hunting:options',
                                    args = {
                                        value = false,
                                    }
								}
							},
						})
						lib.showContext('stop_hunting')
                    end
                end
            end
        end
        Citizen.Wait(sleep)
    end
end)

RegisterNetEvent('nw_hunting:options')
AddEventHandler('nw_hunting:options', function(data)
    if lib.progressBar({
        duration = 5000,
        label = 'Please Wait ..',
        useWhileDead = false,
        canCancel = false,
        disable = {
            car = true,
            move = true,
        },
        anim = {
            dict = 'missheistdockssetup1clipboard@base',
            clip = 'base'
        }
    }) then
        if data.value then
            if isHunting then
                lib.notify({
                    title = 'HUNTING',
                    description = 'You are already in hunting mode.',
                    type = 'error',
                    duration = 5000
                })
            else
                lib.notify({
                    title = 'HUNTING',
                    description = 'You are now in hunting mode.',
                    type = 'info',
                    duration = 5000
                })
                isHunting = true
            end
        else
            if isHunting then
                lib.notify({
                    title = 'HUNTING',
                    description = 'You are no longer in hunting mode.',
                    type = 'error',
                    duration = 5000
                })
                isHunting = false
            else
                lib.notify({
                    title = 'HUNTING',
                    description = 'You are not in hunting mode.',
                    type = 'info',
                    duration = 5000
                })
            end
        end
        spawnEntity()
    end
end)


NPCEnable = true

Citizen.CreateThread(function()
    for i = 1, #HuntingMan, 1 do
        if NPCEnable then
            RequestModel(HuntingMan[i].people)
            while not HasModelLoaded(HuntingMan[i].people) do
                Wait(1)
            end
            
            people = CreatePed(1, HuntingMan[i].people, HuntingMan[i].pos.x, HuntingMan[i].pos.y, HuntingMan[i].pos.z - 1, HuntingMan[i].heading, false, true)
            SetBlockingOfNonTemporaryEvents(people, true)
            SetPedDiesWhenInjured(people, false)
            SetPedCanPlayAmbientAnims(people, true)
            SetPedCanRagdollFromPlayerImpact(people, false)
            SetEntityInvincible(people, true)
            FreezeEntityPosition(people, true)
            TaskStartScenarioInPlace(people, "CODE_HUMAN_CROSS_ROAD_WAIT", 0, true);
        end
    end
end)

local entities = {}
local spawnLocations = {
    {x = 2468.4404 , y = 4738.0566 , z = 34.3039}, 
    {x = 2456.3689 , y = 4750.2690 , z = 34.3039}, 
    {x = 2443.5479 , y = 4763.9639 , z = 34.3039} 
}

function spawnEntity()
    local playerPed = PlayerPedId()
    local pos = GetEntityCoords(playerPed, 1)
    local ground
	RequestModel("a_c_pig")
	while not HasModelLoaded("a_c_pig") or not HasCollisionForModelLoaded("a_c_pig") do
		Wait(1)
	end
	
	local posX = pos.x
	local posY = pos.y
	local posZZ = pos.z
	local heading = 359
	
	local ground, posZ = GetGroundZFor_3dCoord(posX, posY, posZZ, 1)
	
	local addX = 1
	if (ground) then
		for i = 1, #spawnLocations, 1 do
			local ped = CreatePed(28, "a_c_pig",  spawnLocations[i].x + addX, spawnLocations[i].y + addX, spawnLocations[i].z, heading, true, true)
			SetEntityAsMissionEntity(ped, true, true)
			TaskWanderStandard(ped, 10.0, 10)
			SetModelAsNoLongerNeeded(ped)
			SetPedAsNoLongerNeeded(ped)
			table.insert(entities, ped)
		end
	end
end


Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        if isHunting then
            local playerped = PlayerPedId()
            local playerCoords = GetEntityCoords(playerped)
            local handle, ped = FindFirstPed()
            local success
            local distanceFrom
            repeat
                local pos = GetEntityCoords(ped)
                local distance = #(playerCoords - pos)
                if distance < 2.0 and not IsPedAPlayer(ped) and GetPedType(ped) == 28 and IsEntityDead(ped) and not isHarvesting then
                    for i = 1, #animals, 1 do
                        if GetEntityModel(ped) == animals[i] and not IsPedInAnyVehicle(playerped, true) then
                            CATX.Draw3DText(pos.x, pos.y, pos.z, '[E] Harvest Meat')
                            
                            if IsControlJustReleased(0, 38) then
                                local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
                                if GetSelectedPedWeapon(playerped) == GetHashKey('WEAPON_KNIFE')  then
                                    if closestDistance > 2.0 or closestPlayer == -1 then
                                        isHarvesting = true
                                        HarvestMeat(ped, animals[i])
                                        break
                                    else
										Notification('HUNTING', 'You can not pick up meat when someone is near.', 5000, 'error')
                                    end
                                else
									Notification('HUNTING', 'You need to use the knife!', 5000, 'error')
                                end
                            end
                        end
                    end
                end
                success, ped = FindNextPed(handle)
            until not success
            EndFindPed(handle)
        else
            Citizen.Wait(1000)
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        if isHunting then
            spawnEntity()
			Notification('HUNTING', 'You are currently on hunting mode.', 5000, 'info')
            Citizen.Wait(30000)
        else
            Citizen.Wait(1000)
        end
    end
end)


function HarvestMeat(ped, animal)
    LocalPlayer.state.DisableHandsUp = true
    LocalPlayer.state.DisablePointFinger = true
    LocalPlayer.state.isEmoteDisable = true
    
    LocalPlayer.state.invBusy = true
    FreezeEntityPosition(PlayerPedId(), true)
    CATX.LoadAnim('amb@medic@standing@kneel@base')
    CATX.LoadAnim('anim@gangops@facility@servers@bodysearch@')
    TaskPlayAnim(PlayerPedId(), "amb@medic@standing@kneel@base" ,"base" ,8.0, -8.0, -1, 1, 0, false, false, false )
    TaskPlayAnim(PlayerPedId(), "anim@gangops@facility@servers@bodysearch@" ,"player_search" ,8.0, -8.0, -1, 48, 0, false, false, false )

    if lib.progressBar({
        duration = 5000,
        label = 'Harvesting Meat...',
        useWhileDead = false,
        canCancel = false,
        disable = {
            car = true,
            move = true,
        },
        anim = {
            dict = 'amb@medic@standing@kneel@base',
            clip = 'base'
        }
    }) then
        ClearPedTasks(PlayerPedId())
        isHarvesting = false
        DeletePed(ped)
        spawnEntity()

        LocalPlayer.state.DisableHandsUp = false
        LocalPlayer.state.DisablePointFinger = false
        LocalPlayer.state.isEmoteDisable = false
        
        LocalPlayer.state.invBusy = false
        FreezeEntityPosition(PlayerPedId(), false)

        if animal == -1323586730 then
            TriggerServerEvent('catx_grindings:AddItem', 'raw_meat', Config.AlivePigReward, 'Raw Meat', GlobalState.Token)
        end
    end
end

