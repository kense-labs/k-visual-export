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
    print("E2E OK");
}
