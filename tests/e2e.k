import std;
import visual_export from "..";

fn main() {
    let r = visual_export::export_svg(400, 300, 10);
    assert(r.ok && r.estimated_bytes == 288 && r.header[..] == "<svg xmlns=\"http://www.w3.org/2000/svg\"></svg>");

    let bad = visual_export::export_svg(400, 300, -1);
    assert(!bad.ok && bad.rc == 2);
    assert(visual_export::export_diagnostic(bad.rc) == "invalid_primitive_count");

    let zero = visual_export::export_svg(0, 300, 5);
    assert(!zero.ok && zero.rc == 1);
    assert(visual_export::export_diagnostic(0) == "ok");
    assert(visual_export::export_diagnostic(1) == "invalid_svg_dimensions");
    assert(visual_export::export_diagnostic(2) == "invalid_primitive_count");
    assert(visual_export::export_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
