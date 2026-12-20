import std;
import office_merge from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for t_i in 0..4 {
        for v_i in 0..2 {
            for st in 0..2 {
                let tmpl: const u8[:] = if t_i == 0 { "plain" } else if t_i == 1 { "a{{x}}b" } else if t_i == 2 { "{{x}}{{y}}" } else { "bad{{x" };
                let val:  const u8[:] = if v_i == 0 { "" } else { "OK" };
                let has_f = t_i == 1 || t_i == 2;
                let exp = t_i != 3 && !(has_f && val.len == 0 && st == 1);
                let r = office_merge::merge_fields(tmpl, val, st == 1);
                let ef = if t_i == 0 { 0 } else if t_i == 1 { 1 } else { 2 };
                let post = if exp {
                    r.rc == 0 && r.merged_fields == ef
                } else {
                    r.rc > 0 && r.output.len == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
    for k in 0..8 {
        let r = office_merge::merge_fields("Hi {{u}}", "K", true);
        law(idx, true, r.ok, r.merged_fields == 1 && r.output.len == 4);
        idx += 1;
    }
}
