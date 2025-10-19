local Steel = 0
local SteelTable = {}
local IsPickingUpSteel = false

function GenerateSteelCoords()
	while true do
		Citizen.Wait(1)
		local SteelCoordX, SteelCoordY
		math.randomseed(GetGameTimer())
		local modX = math.random(-10, 10)
		Citizen.Wait(100)
		math.randomseed(GetGameTimer())
		local modY = math.random(-10, 10)
		SteelCoordX = Config.SteelLoc.x + modX
		SteelCoordY = Config.SteelLoc.y + modY
		local HasInGround = CATX.GroundCheck(SteelCoordX, SteelCoordY)
		local CurrentPos = vector3(SteelCoordX, SteelCoordY, HasInGround)
		if ValidateSteelCoord(CurrentPos) then
			return CurrentPos
		end
	end
end

function ValidateSteelCoord(plantCoord)
	if Steel > 0 then
		local validate = true
		for k, v in pairs(SteelTable) do
            local EntityCoords = vector3(GetEntityCoords(v).x, GetEntityCoords(v).y, GetEntityCoords(v).z)
            local dist = #(plantCoord - GetEntityCoords(v))
			if dist < 5 then
				validate = false
			end
		end
        local dist2 = #(plantCoord - Config.SteelLoc)
		if dist2 > 50 then
			validate = false
		end
		return validate
	else
		return true
	end
end

function SpawnSteel()
	while Steel < 30 do
		Citizen.Wait(0)
		local ObjectCoords = GenerateSteelCoords()
		ESX.Game.SpawnLocalObject('prop_rub_carwreck_5', ObjectCoords, function(object)
			PlaceObjectOnGroundProperly(object)
			FreezeEntityPosition(object, true)

			table.insert(SteelTable, object)
			Steel = Steel + 1
		end)
	end
end

-- Spawn Object
Citizen.CreateThread(function()
	while true do
		Citizen.Wait(1000)
        local ped = PlayerPedId()
		local PlayerCoords = GetEntityCoords(ped)
        local dist = #(PlayerCoords - Config.SteelLoc)
		if dist < 50 then
			Citizen.Wait(1)
			SpawnSteel()
			Citizen.Wait(500)
		else
			Citizen.Wait(500)
		end
	end
end)

CreateThread(function()
    while true do
        Wait(0)

        local playerPed = PlayerPedId()
        local coords = GetEntityCoords(playerPed)
        local nearbyObject, nearbyID

        for i = 1, #SteelTable, 1 do
            local theData = SteelTable[i]
            local dist = #(coords - GetEntityCoords(theData))
            if dist < 2 then
                nearbyObject, nearbyID = theData, i
                break
            end
        end

        if nearbyObject and IsPedOnFoot(playerPed) then
            if not IsPickingUp then
                lib.showTextUI('[E] Pick up Steel', {
                    position = 'left-center',
                    icon = 'hand',
                })

                if IsControlJustReleased(0, 38) and not IsPickingUp then
                    local hasItem = exports.ox_inventory:Search('count', 'blowtorch')

                    if hasItem and hasItem >= 1 then
                        IsPickingUp = true
						TaskStartScenarioInPlace(playerPed, 'WORLD_HUMAN_WELDING', 0, false)

                        local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})
                        if success then
                            DeleteObject(nearbyObject)
                            ClearPedTasks(playerPed)
                            TriggerServerEvent('catx_grindings:AddItem', 'Steel_scrap', Config.SteelReward, 'Steel', GlobalState.Token)
                            table.remove(SteelTable, nearbyID)
                            Steel = Steel - 1
                            IsPickingUp = false

                            -- lib.notify({
                            --     title = 'Steel',
                            --     description = 'Successfully collected Steel!',
                            --     type = 'success',
                            --     position = 'bottom',
                            --     duration = 5000
                            -- })
                        else
                            lib.notify({
                                id = 'grindings',
                                title = 'Steel',
                                description = 'Action failed!',
                                type = 'error',
                                position = 'bottom',
                                duration = 5000
                            })
                            ClearPedTasks(playerPed)
                            IsPickingUp = false
                        end
                    else
                        lib.notify({
                            id = 'grindings',
                            title = 'Steel',
                            description = 'You must have 1 Blowtorch to proceed with this action!',
                            type = 'error',
                            position = 'bottom',
                            duration = 5000
                        })
                    end
                end
            end
        else
            lib.hideTextUI()
            Wait(5000)
        end
    end
end)

AddEventHandler('onResourceStop', function(resource)
	if resource == GetCurrentResourceName() then
		for k, v in pairs(SteelTable) do
			ESX.Game.DeleteObject(v)
		end
	end
end)

