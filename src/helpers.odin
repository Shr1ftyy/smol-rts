package main

import math "core:math"
import intrinsics "base:intrinsics"
import rl "vendor:raylib"

cross_3d :: proc(a, b: $T/[3]$E) -> T
where intrinsics.type_is_numeric(E) 
{
	x := a[1]*b[2] - a[2]*b[1]
	y := a[2]*b[0] - a[0]*b[2]
	z := a[0]*b[1] - a[1]*b[0]
	return T{x, y, z}
}

mag :: proc(vec: $T/[3]$E) -> E
where intrinsics.type_is_numeric(E)
{
	mag := math.sqrt(vec[0] * vec[0] + vec[1] * vec[1] + vec[2] * vec[2])
	return mag
}


norm :: proc(vec: $T/[3]$E) -> T
where intrinsics.type_is_numeric(E)
{
	mag := mag(vec)
	b := T{vec[0] / mag, vec[1] / mag, vec[2] / mag} 
	return b
}


// RotateVector3D rotates a 3D vector around the origin by specified angles.
rotate_3d :: proc(v: $T/[3]$E, angleX, angleY, angleZ: f32) -> T 
where intrinsics.type_is_numeric(E) 
{
    // Convert angles to radians
    radiansX := angleX * (math.PI / 180)
    radiansY := angleY * (math.PI / 180)
    radiansZ := angleZ * (math.PI / 180)

    // Compute sin and cos values for each angle
    sinX := f32(math.sin_f64(f64(radiansX)))
    cosX := f32(math.cos_f64(f64(radiansX)))
    sinY := f32(math.sin_f64(f64(radiansY)))
    cosY := f32(math.cos_f64(f64(radiansY)))
    sinZ := f32(math.sin_f64(f64(radiansZ)))
    cosZ := f32(math.cos_f64(f64(radiansZ)))

    // Perform the rotation
    newX := v[0]*(cosY*cosZ) + v[1]*(sinX*sinY*cosZ-cosX*sinZ) + v[2]*(cosX*sinY*cosZ+sinX*sinZ)
    newY := v[0]*(cosY*sinZ) + v[1]*(sinX*sinY*sinZ+cosX*cosZ) + v[2]*(cosX*sinY*sinZ-sinX*cosZ)
    newZ := -v[0]*sinY + v[1]*sinX*cosY + v[2]*cosX*cosY

    return T{newX, newY, newZ}
}

world_to_iso_transform :: proc(vec , tileDims: $T/[2]$E) -> T
where intrinsics.type_is_numeric(E) 
{
    isoVec := vec
    isoVec.x = ((vec.x - vec.y)/2) - (tileDims.x/2)
    isoVec.y = ((vec.x + vec.y)/4)
    return isoVec
}

sort_sprites :: proc (elems: ^[dynamic]Structure, count: i32) {
    if(count > 1){
        for i in 0..=count - 2 {
            for j in 0..=count - 2 - i {
                if elems^[j].position.y > elems^[j+1].position.y {
                    temp := elems^[j+1]
                    temp2 := elems^[j]
                    elems^[j] = temp
                    elems^[j+1] = temp2
                }
            }
        }
    }

}