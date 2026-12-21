namespace scene_frustum_core;

import std;

inline fn frustum_half_width(z: i64, slope_milli: i64) -> i64 {
    let az = if z < 0 { 0 } else { z };
    return (az * slope_milli) / 1000;
}
