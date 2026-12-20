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
    assert(video_vp9::vp9_diagnostic(0) == "ok");
    assert(video_vp9::vp9_diagnostic(1) == "invalid_vp9_frame_marker");
    assert(video_vp9::vp9_diagnostic(2) == "unsupported_vp9_profile");
    assert(video_vp9::vp9_diagnostic(3) == "invalid_keyframe_sync_code");
    assert(video_vp9::vp9_diagnostic(99) == "unknown_error");
    var cov_s_1 = video_vp9::Vp9Header { frame_marker: 3, profile: 2, keyframe: true, sync_code_ok: true, show_frame: true };
    let cov_r_1 = video_vp9::decode_picture(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = video_vp9::Vp9Header { frame_marker: 2, profile: -1, keyframe: true, sync_code_ok: true, show_frame: true };
    let cov_r_2 = video_vp9::decode_picture(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    print("E2E OK");
}
