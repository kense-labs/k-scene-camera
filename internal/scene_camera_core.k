namespace scene_camera_core;

import std;

inline fn depth_scale_milli(near_m: i64, far_m: i64) -> i64 {
    return (far_m * 1000) / (far_m - near_m);
}
