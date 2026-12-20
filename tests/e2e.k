import std;
import scene_frustum from "..";

fn main() {
    var q = scene_frustum::FrustumQuery { near_z: 10, far_z: 100, slope_milli: 1000, x: 0, z: 8, radius: 5 };
    let r = scene_frustum::visible(q);
    assert(r.ok && r.is_visible);

    var bad = scene_frustum::FrustumQuery { near_z: 10, far_z: 100, slope_milli: 1000, x: 0, z: 50, radius: -1 };
    let e = scene_frustum::visible(bad);
    assert(!e.ok && e.rc == 2);
    assert(scene_frustum::frustum_diagnostic(e.rc) == "negative_sphere_radius");
    assert(scene_frustum::frustum_diagnostic(0) == "ok");
    assert(scene_frustum::frustum_diagnostic(1) == "invalid_frustum_planes");
    assert(scene_frustum::frustum_diagnostic(2) == "negative_sphere_radius");
    assert(scene_frustum::frustum_diagnostic(99) == "unknown_error");
    var cov_s_1 = scene_frustum::FrustumQuery { near_z: 0, far_z: 100, slope_milli: 1000, x: 0, z: 8, radius: 5 };
    let cov_r_1 = scene_frustum::visible(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
