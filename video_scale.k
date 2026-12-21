namespace video_scale;

import std;
import .internal.video_scale_core;

struct ScaleSpec {
    src_w:  i64  = 1280,
    src_h:  i64  = 720,
    dst_w:  i64  = 640,
    dst_h:  i64  = 360,
    yuv420: bool = true,
}

struct ScaleResult {
    ok:        bool = false,
    rc:        i64  = 0,
    out_bytes: i64  = 0,
}

inline fn scale_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_frame_dimensions"; }
    if rc == 2 { return "yuv420_requires_even_dimensions"; }
    return "unknown_error";
}

inline fn scale_frame(req: ScaleSpec&) -> ScaleResult {
    if req.src_w <= 0 || req.src_h <= 0 || req.dst_w <= 0 || req.dst_h <= 0 {
        return ScaleResult { ok: false, rc: 1, .. };
    }
    if req.yuv420 && ((req.dst_w % 2) != 0 || (req.dst_h % 2) != 0) {
        return ScaleResult { ok: false, rc: 2, .. };
    }
    return ScaleResult { ok: true, rc: 0, out_bytes: video_scale_core::frame_bytes(req.dst_w, req.dst_h, req.yuv420) };
}
