import std;
import scene_camera from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let fovs: i64[3] = [0, 60, 180];
    let fars: i64[3] = [50, 100, 500];
    for fi in 0..3 {
        for zi in 0..3 {
            let fov = fovs[fi];
            let far = fars[zi];
            var c = scene_camera::CameraSpec { fov_deg: fov, aspect_milli: 1600, near_milli: 100, far_milli: far };
            let res = scene_camera::projection_matrix(c);
            let exp = (fov > 0 && fov < 180) && (far > 100);
            let post = if exp {
                res.rc == 0 && res.depth_ratio == far / 100
            } else {
                res.rc > 0 && res.depth_ratio == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
