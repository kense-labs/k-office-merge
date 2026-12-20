import std;
import office_merge from "..";

fn main() {
    let r = office_merge::merge_fields("Dear {{name}},", "Lin", true);
    assert(r.ok && r.merged_fields == 1 && r.output[..] == "Dear Lin,");

    let miss = office_merge::merge_fields("Hi {{name}}", "", true);
    assert(!miss.ok && miss.rc == 2);
    assert(office_merge::merge_diagnostic(miss.rc) == "missing_required_field_value");

    let bad = office_merge::merge_fields("Hi {{name", "Lin", false);
    assert(!bad.ok && bad.rc == 1);
    assert(office_merge::merge_diagnostic(0) == "ok");
    assert(office_merge::merge_diagnostic(1) == "unclosed_merge_field");
    assert(office_merge::merge_diagnostic(2) == "missing_required_field_value");
    assert(office_merge::merge_diagnostic(3) == "merged_document_overflow");
    assert(office_merge::merge_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
