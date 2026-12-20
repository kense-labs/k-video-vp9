import std;
import video_vp9 from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let profs: i64[3] = [0, 2, 4];
    for pi in 0..3 {
        for kf in 0..2 {
            for sc in 0..2 {
                let pr = profs[pi];
                var h = video_vp9::Vp9Header { frame_marker: 2, profile: pr, keyframe: kf == 1, sync_code_ok: sc == 1, show_frame: true };
                let res = video_vp9::decode_picture(h);
                let exp = (pr <= 3) && (kf == 0 || sc == 1);
                let post = if exp {
                    res.rc == 0 && res.bit_depth == (if pr >= 2 { 10 } else { 8 })
                } else {
                    res.rc > 0 && res.bit_depth == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
