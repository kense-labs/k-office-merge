namespace office_merge_core;

fn is_open_field(s: const u8[:], i: i64) -> bool {
    return i + 1 < s.len && s[i] == 123 && s[i + 1] == 123;
}

fn find_close_field(s: const u8[:], start: i64) -> i64 {
    var i = start;
    while i + 1 < s.len {
        if s[i] == 125 && s[i + 1] == 125 { return i; }
        i += 1;
    }
    return -1;
}
