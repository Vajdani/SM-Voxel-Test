---@class Player : PlayerClass
Player = class( nil )

function Player.server_onCreate( self )
	print("Player.server_onCreate")
end

function Player:sv_reload()
	self.player.character:setWorldPosition(sm.vec3.new(0, 0, 0.5))
end


function Player:client_onReload()
	self.network:sendToServer("sv_reload")
	return true
end

function Player:client_onInteract(char, state)
	return true
end