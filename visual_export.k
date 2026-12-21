namespace visual_export;

import std;
import .internal.visual_export_core;

struct SvgExport {
    ok:              bool     = false,
    rc:              i64      = 0,
    estimated_bytes: i64      = 0,
    header:          u8[..63] = "",
}

inline fn export_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_svg_dimensions"; }
    if rc == 2 { return "invalid_primitive_count"; }
    return "unknown_error";
}

inline fn export_svg(width: i64, height: i64, primitives: i64) -> SvgExport {
    if width <= 0 || height <= 0 {
        return SvgExport { ok: false, rc: 1, .. };
    }
    if primitives < 0 || primitives > 10000 {
        return SvgExport { ok: false, rc: 2, .. };
    }
    var res = SvgExport { ok: true, rc: 0, estimated_bytes: visual_export_core::svg_overhead_bytes(primitives), .. };
    res.header = "<svg xmlns=\"http://www.w3.org/2000/svg\"></svg>";
    return res;
}
