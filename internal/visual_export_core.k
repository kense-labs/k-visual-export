namespace visual_export_core;

inline fn svg_overhead_bytes(primitives: i64) -> i64 {
    return 48 + primitives * 24;
}
