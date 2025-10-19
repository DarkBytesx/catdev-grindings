---@param Usage: ESX.CreateLog(label, message, webhook)
---@param label: string
---@param message: string
---@param webhook: Discord Webhook Link
ESX.CreateLog = function(label, message, webhook)
	local theEmbed = {
		{
			["title"] = "**" .. label .. "**\n",
			["description"] = message,
			["footer"] = {
				["text"] = Config.DiscordInviteLink,
			},
		}
	}
	PerformHttpRequest(webhook or GetConvar('server:system', ''), function(err, text, headers) 
		if err ~= 204 then if err == 429 then else end end
	end, 'POST', json.encode({username = Config.ServerName, embeds = theEmbed, avatar_url = Config.ServerIcon}), { ['Content-Type'] = 'application/json' })
end