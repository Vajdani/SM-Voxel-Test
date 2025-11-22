sm.log.warning("Load override")

local matToStrength = {
    [0] = 0,
    [1] = 0.675,
    [2] = 0.2
}

oldExplode = oldExplode or sm.physics.explode
function sm.physics.explode(position, level, destructionRadius, impulseRadius, magnitude, effectName, ignoreShape, parameters)
    oldExplode(position, level, destructionRadius, impulseRadius, magnitude, effectName, ignoreShape, parameters)

    -- local voxels = sm.voxelTerrain.getVoxelsInSphere(position, destructionRadius)
    -- local vradius = destructionRadius * destructionRadius
    -- local expStrength = math.min(level/10, 1)
    -- for k, voxel in pairs(voxels) do
    --     local falloff = voxel[2]/vradius
    --     local strength = matToStrength[voxel[3]] + math.random(0, 20) / 100 * falloff
    --     if expStrength > strength then
    --         sm.voxelTerrain.reduceVoxelsInSphere(voxel[1], 1, expStrength * (1 - voxel[2]/vradius))
    --     end
    -- end

    local vradius = destructionRadius * destructionRadius
    local expStrength = math.min(level/10, 1)
    sm.voxelTerrain.iterateVoxels(
    ---@param voxelWorldPos Vec3
    ---@param voxelLocalPos Vec3
    ---@param material number
    ---@param density number
    ---@return number material, number density
    function(voxelWorldPos, voxelLocalPos, material, density)
        local distance = (voxelWorldPos - position):length2() * 0.5
        if distance > vradius then
            return material, density
        end

        -- return 0, density * distance/vradius

        local falloff = distance/vradius
        local strength = matToStrength[material] + math.random(0, 10) * 0.01 * falloff
        if expStrength < strength then
            return material, density
        end

        -- return material, density * expStrength * (1 - falloff)
        return material, density - density * (1 - falloff)
    end, position, sm.vec3.one() * destructionRadius, nil, false)
    -- sm.voxelTerrain.reduceVoxelsInSphere(position, destructionRadius, 1)
end