import std;
import web_redirector from "..";

fn main() {
    // 01: valid permanent and temporary redirects
    var loc: u8[>..] = [];
    let r1 = web_redirector::resolve_short("k2026", "https://kense.dev/docs", true, 100, 200, 2, 5, loc);
    assert(r1.ok && r1.status == 301 && r1.remaining_hits == 2 && loc[..] == "https://kense.dev/docs");
    let r2 = web_redirector::resolve_short("tmp_1", "http://example.org/a", false, 100, 200, 0, 0, loc);
    assert(r2.ok && r2.status == 302 && r2.remaining_hits == -1);

    // 02: diagnostics for bad code, open-redirect javascript://, expired, exhausted
    var keep = str("none");
    let e1 = web_redirector::resolve_short("a!", "https://kense.dev", true, 100, 200, 0, 5, keep);
    assert(!e1.ok && e1.rc == 1 && web_redirector::redirector_diagnostic(e1.rc) == "invalid_short_code" && keep[..] == "none");
    let e2 = web_redirector::resolve_short("abc", "javascript:alert(1)", true, 100, 200, 0, 5, keep);
    assert(!e2.ok && e2.rc == 2 && web_redirector::redirector_diagnostic(e2.rc) == "unsafe_redirect_target");
    let e3 = web_redirector::resolve_short("abc", "//evil.com", true, 100, 200, 0, 5, keep);
    assert(!e3.ok && e3.rc == 2);
    let e4 = web_redirector::resolve_short("abc", "https://kense.dev", true, 200, 200, 0, 5, keep);
    assert(!e4.ok && e4.rc == 3 && web_redirector::redirector_diagnostic(e4.rc) == "short_link_expired");
    let e5 = web_redirector::resolve_short("abc", "https://kense.dev", true, 100, 200, 5, 5, keep);
    assert(!e5.ok && e5.rc == 4 && web_redirector::redirector_diagnostic(e5.rc) == "short_link_quota_exhausted");

    // 03: isolated replay
    let r3 = web_redirector::resolve_short("xyz", "https://kense.dev", false, 199, 200, 4, 5, loc);
    assert(r3.ok && r3.remaining_hits == 0);
    // diagnostic coverage
    assert(web_redirector::redirector_diagnostic(0) == "ok");
    assert(web_redirector::redirector_diagnostic(1) == "invalid_short_code");
    assert(web_redirector::redirector_diagnostic(2) == "unsafe_redirect_target");
    assert(web_redirector::redirector_diagnostic(3) == "short_link_expired");
    assert(web_redirector::redirector_diagnostic(4) == "short_link_quota_exhausted");
    assert(web_redirector::redirector_diagnostic(99) == "unknown_redirector_error");
    assert(web_redirector::redirector_diagnostic(-1) == "unknown_redirector_error");
    print("E2E OK");
}
