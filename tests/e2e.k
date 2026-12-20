import std;
import scene_camera from "..";

fn main() {
    var c = scene_camera::CameraSpec { fov_deg: 60, aspect_milli: 1600, near_milli: 100, far_milli: 1000 };
    let r = scene_camera::projection_matrix(c);
    assert(r.ok && r.depth_ratio == 10 && r.depth_scale_milli == 1111);

    var bad = scene_camera::CameraSpec { fov_deg: 60, aspect_milli: 1600, near_milli: 100, far_milli: 100 };
    let e = scene_camera::projection_matrix(bad);
    assert(!e.ok && e.rc == 2);
    assert(scene_camera::camera_diagnostic(e.rc) == "invalid_clip_planes");
    print("E2E OK");
}
