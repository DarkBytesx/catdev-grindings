CATX = {}

function CATX.LoadAnim(dict)
	if not HasAnimDictLoaded(dict) then
		RequestAnimDict(dict) 
		while not HasAnimDictLoaded(dict) do 
			Citizen.Wait(1)
		end
	end
end

function CATX.loadModel(model)
    while not HasModelLoaded(model) do 
        Wait(0) 
        RequestModel(model) 
    end
    return model
end

function CATX.Draw3DText(x,y,z, text)
    local onScreen,_x,_y=World3dToScreen2d(x,y,z)
    local px,py,pz=table.unpack(GetGameplayCamCoords())
    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)

    SetTextEntry("STRING")
    SetTextCentre(1)
    AddTextComponentString(text)
    DrawText(_x,_y)
    local factor = (string.len(text)) / 370
    DrawRect(_x,_y+0.0125, 0.015+ factor, 0.03, 41, 11, 41, 68)
end
-- Example: Notification('SYSTEM', _U('store_no_threat'), 5000, 'error')
-- 3 types of styles info, error, success
function Notification(label, msg, duration, type)
    lib.notify({
        title = label,
        description = msg,
        duration = duration,
        type = type, -- You can map 'type' to ox_lib's notification types (success, error, info, etc.)
        position = 'bottom' -- Based on your preference
    })
end



function CATX.GroundCheck(x, y)
	local groundCheckHeights = { 1.0, 10.0, 40.0, 41.0, 42.0, 43.0, 44.0, 45.0, 46.0, 47.0, 48.0, 49.0, 50.0, 100.0 }
	for i, height in ipairs(groundCheckHeights) do
		local foundGround, z = GetGroundZFor_3dCoord(x, y, height)
		if foundGround then
			return z
		end
	end

	return 43.0
end