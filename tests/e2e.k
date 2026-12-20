import std;
import video_vp9 from "..";

fn main() {
    var h = video_vp9::Vp9Header { frame_marker: 2, profile: 2, keyframe: true, sync_code_ok: true, show_frame: true };
    let r = video_vp9::decode_picture(h);
    assert(r.ok && r.bit_depth == 10 && r.is_keyframe);

    var bad = video_vp9::Vp9Header { frame_marker: 2, profile: 0, keyframe: true, sync_code_ok: false, show_frame: true };
    let e = video_vp9::decode_picture(bad);
    assert(!e.ok && e.rc == 3);
    assert(video_vp9::vp9_diagnostic(e.rc) == "invalid_keyframe_sync_code");
    print("E2E OK");
}
