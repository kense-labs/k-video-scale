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
    print("E2E OK");
}
