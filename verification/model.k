import std;
import video_scale from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let dws: i64[3] = [0, 63, 64];
    for di in 0..3 {
        for yuv in 0..2 {
            let dw = dws[di];
            var s = video_scale::ScaleSpec { src_w: 128, src_h: 64, dst_w: dw, dst_h: 64, yuv420: yuv == 1 };
            let res = video_scale::scale_frame(s);
            let exp = (dw > 0) && (yuv == 0 || (dw % 2) == 0);
            let post = if exp {
                res.rc == 0 && res.out_bytes > 0
            } else {
                res.rc > 0 && res.out_bytes == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
