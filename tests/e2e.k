import std;
import video_scale from "..";

fn main() {
    var s = video_scale::ScaleSpec { src_w: 1280, src_h: 720, dst_w: 640, dst_h: 360, yuv420: true };
    let r = video_scale::scale_frame(s);
    assert(r.ok && r.out_bytes == 345600);

    var odd = video_scale::ScaleSpec { src_w: 1280, src_h: 720, dst_w: 641, dst_h: 360, yuv420: true };
    let e = video_scale::scale_frame(odd);
    assert(!e.ok && e.rc == 2);
    assert(video_scale::scale_diagnostic(e.rc) == "yuv420_requires_even_dimensions");
    assert(video_scale::scale_diagnostic(0) == "ok");
    assert(video_scale::scale_diagnostic(1) == "invalid_frame_dimensions");
    assert(video_scale::scale_diagnostic(2) == "yuv420_requires_even_dimensions");
    assert(video_scale::scale_diagnostic(99) == "unknown_error");
    var cov_s_1 = video_scale::ScaleSpec { src_w: 0, src_h: 720, dst_w: 640, dst_h: 360, yuv420: true };
    let cov_r_1 = video_scale::scale_frame(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_rgb = video_scale::ScaleSpec { src_w: 1280, src_h: 720, dst_w: 10, dst_h: 10, yuv420: false };
    let cov_rr = video_scale::scale_frame(cov_rgb);
    assert(cov_rr.ok && cov_rr.out_bytes == 400);
    print("E2E OK");
}
