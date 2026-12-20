namespace visual_export_core;

fn svg_overhead_bytes(primitives: i64) -> i64 {
    return 48 + primitives * 24;
}
