namespace scene_frustum;

import std;
import .internal.scene_frustum_core;

struct FrustumQuery {
    near_z:      i64 = 10,
    far_z:       i64 = 100,
    slope_milli: i64 = 1000,
    x:           i64 = 0,
    z:           i64 = 50,
    radius:      i64 = 5,
}

struct FrustumResult {
    ok:         bool = false,
    rc:         i64  = 0,
    is_visible: bool = false,
}

inline fn frustum_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_frustum_planes"; }
    if rc == 2 { return "negative_sphere_radius"; }
    return "unknown_error";
}

inline fn visible(req: FrustumQuery&) -> FrustumResult {
    if req.near_z <= 0 || req.far_z <= req.near_z || req.slope_milli <= 0 {
        return FrustumResult { ok: false, rc: 1, .. };
    }
    if req.radius < 0 {
        return FrustumResult { ok: false, rc: 2, .. };
    }
    let half_x = scene_frustum_core::frustum_half_width(req.z, req.slope_milli);
    let vis = (req.z + req.radius >= req.near_z) && (req.z - req.radius <= req.far_z) && (abs(req.x) <= half_x + req.radius);
    return FrustumResult { ok: true, rc: 0, is_visible: vis };
}
