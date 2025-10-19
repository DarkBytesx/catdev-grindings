local Cocaine = 0
local CocaineTable = {}
local IsPickingUpCocaine = false

function GenerateCocaines()
	while true do
		Citizen.Wait(1)
		local CocaineX, CocaineY
		math.randomseed(GetGameTimer())
		local modX = math.random(-10, 10)
		Citizen.Wait(100)
		math.randomseed(GetGameTimer())
		local modY = math.random(-10, 10)
		CocaineX = Config.CocaineFarmLoc.x + modX
		CocaineY = Config.CocaineFarmLoc.y + modY
		local HasInGround = CATX.GroundCheck(CocaineX, CocaineY)
		local CurrentPos = vector3(CocaineX, CocaineY, HasInGround)
		if ValidateCocaine(CurrentPos) then
			return CurrentPos
		end
	end
end

function ValidateCocaine(plantCoord)
	if Cocaine > 0 then
		local validate = true
		for k, v in pairs(CocaineTable) do
            local EntityCoords = vector3(GetEntityCoords(v).x, GetEntityCoords(v).y, GetEntityCoords(v).z)
            local dist = #(plantCoord - GetEntityCoords(v))
			if dist < 5 then
				validate = false
			end
		end
        local dist2 = #(plantCoord - Config.CocaineFarmLoc)
		if dist2 > 50 then
			validate = false
		end
		return validate
	else
		return true
	end
end

function SpawnCocaine()
	while Cocaine < 30 do
		Citizen.Wait(0)
		local ObjectCoords = GenerateCocaines()
		ESX.Game.SpawnLocalObject('prop_plant_01a', ObjectCoords, function(object)
			PlaceObjectOnGroundProperly(object)
			FreezeEntityPosition(object, true)

			table.insert(CocaineTable, object)
			Cocaine = Cocaine + 1
		end)
	end
end

-- Spawn Object
Citizen.CreateThread(function()
	while true do
		Citizen.Wait(1000)
        local ped = PlayerPedId()
		local PlayerCoords = GetEntityCoords(ped)
        local dist = #(PlayerCoords - Config.CocaineFarmLoc)
		if dist < 50 then
			Citizen.Wait(1)
			SpawnCocaine()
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

        for i = 1, #CocaineTable, 1 do
            local theData = CocaineTable[i]
            local dist = #(coords - GetEntityCoords(theData))
            if dist < 2 then
                nearbyObject, nearbyID = theData, i
                break
            end
        end

        if nearbyObject and IsPedOnFoot(playerPed) then
            if not IsPickingUp then
                lib.showTextUI('[E] Pick up Cocaine', {
                    position = 'left-center',
                    icon = 'hand',
                })

                if IsControlJustReleased(0, 38) and not IsPickingUp then
                    local hasItem = exports.ox_inventory:Search('count', 'shovel')

                    if hasItem and hasItem >= 1 then
                        IsPickingUp = true
						TaskStartScenarioInPlace(playerPed, 'WORLD_HUMAN_GARDENER_PLANT', 0, false)

                        local success = lib.skillCheck({'easy', 'easy', 'easy'}, {'e'})
                        if success then
                            DeleteObject(nearbyObject)
                            ClearPedTasks(playerPed)
                            TriggerServerEvent('catx_grindings:AddItem', 'coca_leaf', Config.CocaineFarmReward, 'Cocaine', GlobalState.Token)
                            table.remove(CocaineTable, nearbyID)
                            Cocaine = Cocaine - 1
                            IsPickingUp = false

                            -- lib.notify({
                            --     title = 'Cocaine',
                            --     description = 'Successfully collected Cocaine!',
                            --     type = 'success',
                            --     position = 'bottom',
                            --     duration = 5000
                            -- })
                        else
                            lib.notify({
                                id = 'grindings',
                                title = 'Cocaine',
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
                            title = 'Cocaine',
                            description = 'You must have 1 Shovel to proceed with this action!',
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
		for k, v in pairs(CocaineTable) do
			ESX.Game.DeleteObject(v)
		end
	end
end)

