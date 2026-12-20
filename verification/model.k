import std;
import web_redirector from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let urls = ["https://kense.dev/ok", "javascript:alert(1)", "//evil.io"];
    let nows = [100, 200];
    let hits = [0, 2, 3, 4];
    for ui in 3 {
        for ni in 2 {
            for hi in 4 {
                var loc = str("orig");
                let r = web_redirector::resolve_short("go1", urls[ui], ui == 0, nows[ni], 200, hits[hi], 3, loc);
                let exp = ui == 0 && ni == 0 && hits[hi] < 3;
                let post = if exp {
                    r.rc == 0 && r.status == 301 && loc[..] == urls[ui] && r.remaining_hits == 3 - hits[hi] - 1
                } else {
                    r.rc != 0 && loc[..] == "orig"
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
