import std;
import industry_maintenance from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ivs:  const i64[2] = [0, 30];
    let nows: const i64[4] = [90, 110, 130, 140];
    let rems: const i64[2] = [5, 50];
    for ii in 0..2 {
        for ni in 0..4 {
            for ri in 0..2 {
                let exp = ivs[ii] > 0 && nows[ni] >= 100;
                let r = industry_maintenance::due_date(100, ivs[ii], rems[ri], nows[ni]);
                let cal = 100 + ivs[ii];
                let rd = nows[ni] + rems[ri];
                let wdue = if cal < rd { cal } else { rd };
                let wov = nows[ni] > wdue;
                let post = if exp { r.rc == 0 && r.due_day == wdue && r.overdue == wov } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
