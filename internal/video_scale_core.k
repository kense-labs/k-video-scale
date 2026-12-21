namespace video_scale_core;

import std;

inline fn frame_bytes(w: i64, h: i64, yuv420: bool) -> i64 {
    if yuv420 { return (w * h * 3) / 2; }
    return w * h * 4;
}
