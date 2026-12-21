namespace web_redirector_core;
import std;

inline fn valid_code(code: const u8[:]) -> bool {
    if code.len < 3 || code.len > 32 { return false; }
    for i in code.len {
        let c = code[i];
        let ok = (c >= 97 && c <= 122) || (c >= 65 && c <= 90) || (c >= 48 && c <= 57) || c == 45 || c == 95;
        if !ok { return false; }
    }
    return true;
}

// Allow only explicit https:// or http:// (rejects //, javascript:, data:, control chars)
inline fn safe_target(url: const u8[:]) -> bool {
    let is_https = url.len >= 9 && url[..8] == "https://";
    let is_http = url.len >= 8 && url[..7] == "http://";
    if !is_https && !is_http { return false; }
    for i in url.len {
        let c = url[i];
        if c <= 32 || c == 127 { return false; }
    }
    return true;
}
