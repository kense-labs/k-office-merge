namespace office_merge;

import std;
import .internal.office_merge_core;

struct MergeResult {
    ok:            bool     = false,
    rc:            i64      = 0,
    merged_fields: i64      = 0,
    output:        u8[..63] = "",
}

inline fn merge_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unclosed_merge_field"; }
    if rc == 2 { return "missing_required_field_value"; }
    if rc == 3 { return "merged_document_overflow"; }
    return "unknown_error";
}

inline fn merge_fields(tmpl: const u8[:], val: const u8[:], strict: bool) -> MergeResult {
    var out: u8[>..] = [];
    var cnt: i64     = 0;
    var i:   i64     = 0;
    while i >= 0 && i < tmpl.len {
        if office_merge_core::is_open_field(tmpl, i) {
            let cl = office_merge_core::find_close_field(tmpl, i + 2);
            if cl < 0 { return MergeResult { ok: false, rc: 1, .. }; }
            if val.len == 0 && strict {
                return MergeResult { ok: false, rc: 2, .. };
            }
            out.append(val);
            cnt += 1;
            i = cl + 2;
        } else {
            out.push(tmpl[i]);
            i += 1;
        }
        if out.len > 63 { return MergeResult { ok: false, rc: 3, .. }; }
    }
    var res = MergeResult { ok: true, rc: 0, merged_fields: cnt, .. };
    res.output = out[..];
    return res;
}
