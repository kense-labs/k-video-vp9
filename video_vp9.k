namespace video_vp9;

import std;
import .internal.video_vp9_core;

struct Vp9Header {
    frame_marker: i64  = 2,
    profile:      i64  = 0,
    keyframe:     bool = true,
    sync_code_ok: bool = true,
    show_frame:   bool = true,
}

struct Vp9Picture {
    ok:          bool = false,
    rc:          i64  = 0,
    bit_depth:   i64  = 0,
    is_keyframe: bool = false,
}

inline fn vp9_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_vp9_frame_marker"; }
    if rc == 2 { return "unsupported_vp9_profile"; }
    if rc == 3 { return "invalid_keyframe_sync_code"; }
    return "unknown_error";
}

inline fn decode_picture(req: Vp9Header&) -> Vp9Picture {
    if req.frame_marker != 2 {
        return Vp9Picture { ok: false, rc: 1, .. };
    }
    if req.profile < 0 || req.profile > 3 {
        return Vp9Picture { ok: false, rc: 2, .. };
    }
    if req.keyframe && !req.sync_code_ok {
        return Vp9Picture { ok: false, rc: 3, .. };
    }
    return Vp9Picture {
        ok:          true,
        rc:          0,
        bit_depth:   video_vp9_core::profile_bit_depth(req.profile),
        is_keyframe: req.keyframe,
    };
}
