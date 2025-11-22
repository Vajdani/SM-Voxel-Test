---@class World : WorldClass
World = class( nil )
World.terrainScript = "$CONTENT_DATA/Scripts/terrain.lua"
World.renderMode = "overworld"
World.enableSurface = false
World.isStatic = false

local size = 10
World.cellMinX = -size
World.cellMaxX = size - 1
World.cellMinY = -size
World.cellMaxY = size - 1
World.worldBorder = true

World.voxelMaterialSet = "$CONTENT_DATA/VoxelMeshes/Materials/voxel_materialset_standard.json"

function World.server_onCreate( self )
    print("World.server_onCreate")
end