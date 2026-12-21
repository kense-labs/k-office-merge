namespace office_merge_core;

inline fn is_open_field(s: const u8[:], i: i64) -> bool {
    let i1 = i + 1;
    return i >= 0 && i < s.len && i1 >= 0 && i1 < s.len && s[i] == 123 && s[i1] == 123;
}

inline fn find_close_field(s: const u8[:], start: i64) -> i64 {
    var i = start;
    while i >= 0 && i < s.len && i + 1 < s.len {
        let i1 = i + 1;
        if i1 >= 0 && i1 < s.len && s[i] == 125 && s[i1] == 125 { return i; }
        i += 1;
    }
    return -1;
}
