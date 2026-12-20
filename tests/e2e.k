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
    assert(scene_camera::camera_diagnostic(0) == "ok");
    assert(scene_camera::camera_diagnostic(1) == "invalid_fov_or_aspect");
    assert(scene_camera::camera_diagnostic(2) == "invalid_clip_planes");
    assert(scene_camera::camera_diagnostic(99) == "unknown_error");
    var cov_s_1 = scene_camera::CameraSpec { fov_deg: 0, aspect_milli: 1600, near_milli: 100, far_milli: 1000 };
    let cov_r_1 = scene_camera::projection_matrix(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
