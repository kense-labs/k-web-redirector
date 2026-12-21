namespace web_redirector;
import std;
import .internal.web_redirector_core;

struct RedirectResult {
    ok:             bool = false,
    rc:             i64  = 0,
    status:         i64  = 0,
    remaining_hits: i64  = 0,
}

inline fn redirector_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_short_code"; }
    if rc == 2 { return "unsafe_redirect_target"; }
    if rc == 3 { return "short_link_expired"; }
    if rc == 4 { return "short_link_quota_exhausted"; }
    return "unknown_redirector_error";
}

inline fn resolve_short(
    code:       const u8[:],
    target_url: const u8[:],
    permanent:  bool,
    now_sec:    i64,
    exp_sec:    i64,
    hits:       i64,
    max_hits:   i64,
    loc_out:    u8[>..]&,
) -> RedirectResult {
    if !web_redirector_core::valid_code(code) {
        return RedirectResult { ok: false, rc: 1, .. };
    }
    if !web_redirector_core::safe_target(target_url) {
        return RedirectResult { ok: false, rc: 2, .. };
    }
    if now_sec >= exp_sec {
        return RedirectResult { ok: false, rc: 3, .. };
    }
    if max_hits > 0 && hits >= max_hits {
        return RedirectResult { ok: false, rc: 4, .. };
    }
    loc_out.clear();
    loc_out.append(target_url);
    return RedirectResult {
        ok:             true,
        rc:             0,
        status:         if permanent { 301 } else { 302 },
        remaining_hits: if max_hits > 0 { max_hits - hits - 1 } else { -1 },
    };
}
