namespace video_vp9_core;

import std;

inline fn profile_bit_depth(profile: i64) -> i64 {
    return if profile >= 2 { 10 } else { 8 };
}
