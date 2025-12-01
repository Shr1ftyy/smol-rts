package main

import rl "vendor:raylib"
import fmt "core:fmt"

Terrain :: struct
{
    using entity: Entity,
    sprite: rl.Texture2D,
    spriteCenter: rl.Vector2,
}


Terrain_new :: proc(_src: rl.Vector2, _textureDims: rl.Vector2, _hitboxDims: rl.Vector2, _outputDims: rl.Vector2, _tileDims: rl.Vector2, _origin: rl.Vector2, _sprite: rl.Texture2D, _spriteCenter: rl.Vector2) -> Terrain
{
    e := Entity_new(_src, _textureDims, _hitboxDims, _outputDims, _tileDims, _origin, EntityType.STRUCTURE)
    t := Terrain{e, _sprite, _spriteCenter}

    return t
}

Terrain_draw :: proc(_terrain: ^Terrain, _manager: ^Manager)
{ 
    srcRec := rl.Rectangle{_terrain.src.x, _terrain.src.y, _terrain.textureDims.x, _terrain.textureDims.y}
    destRec := rl.Rectangle{_terrain^.position.x, _terrain^.position.y, _terrain.hitboxDims.x, _terrain.hitboxDims.y}

    offset := -_terrain^.spriteCenter
    rl.DrawTexturePro(_terrain^.sprite, srcRec,  destRec,  rl.Vector2{_terrain.hitboxDims.x/2, _terrain.hitboxDims.y - _terrain.hitboxDims.x/4}, 0.0, rl.WHITE)
}

Terrain_update :: proc(_terrain: ^Terrain, _manager: ^Manager, _dt: f32)
{ 
    _terrain^.position = _manager^.currentTilePos
}