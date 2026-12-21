namespace scene_camera;

import std;
import .internal.scene_camera_core;

struct CameraSpec {
    fov_deg:      i64 = 60,
    aspect_milli: i64 = 1777,
    near_milli:   i64 = 100,
    far_milli:    i64 = 100000,
}

struct ProjectionInfo {
    ok:                bool = false,
    rc:                i64  = 0,
    depth_scale_milli: i64  = 0,
    depth_ratio:       i64  = 0,
}

inline fn camera_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_fov_or_aspect"; }
    if rc == 2 { return "invalid_clip_planes"; }
    return "unknown_error";
}

inline fn projection_matrix(req: CameraSpec&) -> ProjectionInfo {
    if req.fov_deg <= 0 || req.fov_deg >= 180 || req.aspect_milli <= 0 {
        return ProjectionInfo { ok: false, rc: 1, .. };
    }
    if req.near_milli <= 0 || req.far_milli <= req.near_milli {
        return ProjectionInfo { ok: false, rc: 2, .. };
    }
    return ProjectionInfo {
        ok:                true,
        rc:                0,
        depth_scale_milli: scene_camera_core::depth_scale_milli(req.near_milli, req.far_milli),
        depth_ratio:       req.far_milli / req.near_milli,
    };
}
