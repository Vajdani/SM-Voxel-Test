dofile "vanilla_override.lua"

---@class Game : GameClass
---@field sv table
Game = class( nil )

function Game.server_onCreate( self )
	print("Game.server_onCreate")
    self.sv = {}
	self.sv.saved = self.storage:load()
    if self.sv.saved == nil then
		self.sv.saved = {}
		self.sv.saved.world = sm.world.createWorld( "$CONTENT_DATA/Scripts/World.lua", "World" )
		self.storage:save( self.sv.saved )
	end
end

function Game.server_onPlayerJoined( self, player, isNewPlayer )
    print("Game.server_onPlayerJoined")
    if isNewPlayer then
        if not sm.exists( self.sv.saved.world ) then
            sm.world.loadWorld( self.sv.saved.world )
        end
        self.sv.saved.world:loadCell( 0, 0, player, "sv_createPlayerCharacter" )
    end
end

function Game.sv_createPlayerCharacter( self, world, x, y, player, params )
    local character = sm.character.createCharacter( player, world, sm.vec3.new( 0, 0, 0.5 ), 0, 0 )
	player:setCharacter( character )
end

function Game:sv_recreate()
    self.sv.saved.world:destroy()

	self.sv.saved.world = sm.world.createWorld( "$CONTENT_DATA/Scripts/World.lua", "World" )
	self.storage:save( self.sv.saved )

	if not sm.exists( self.sv.saved.world ) then
		sm.world.loadWorld( self.sv.saved.world )
	end

    for k, v in pairs(sm.player.getAllPlayers()) do
        self.sv.saved.world:loadCell( 0, 0, v, "sv_createPlayerCharacter" )
    end
end



function Game:client_onCreate()
    self:cl_commands()
end

function Game:cl_commands()
    if something then return end

    something = true
    sm.game.bindChatCommand("/recreate", {}, "cl_recreate", "")
end

function Game:cl_recreate()
    self.network:sendToServer("sv_recreate")
end