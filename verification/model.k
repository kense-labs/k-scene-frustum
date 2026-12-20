import std;
import scene_frustum from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let zs:   i64[3] = [0, 8, 50];
    let rads: i64[2] = [-1, 5];
    for zi in 0..3 {
        for ri in 0..2 {
            for near_ok in 0..2 {
                let z = zs[zi];
                let rad = rads[ri];
                let nz: i64 = if near_ok == 1 { 10 } else { 200 };
                var q = scene_frustum::FrustumQuery { near_z: nz, far_z: 100, slope_milli: 1000, x: 0, z: z, radius: rad };
                let res = scene_frustum::visible(q);
                let exp = (near_ok == 1) && (rad >= 0);
                let exp_v = (z + rad >= 10) && (z - rad <= 100);
                let post = if exp {
                    res.rc == 0 && res.is_visible == exp_v
                } else {
                    res.rc > 0 && !res.is_visible
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
