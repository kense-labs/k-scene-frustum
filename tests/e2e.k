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
    print("E2E OK");
}
