import std;
import industry_maintenance from "..";

fn main() {
    let p = industry_maintenance::due_date(100, 30, 10, 115);
    assert(p.ok && p.due_day == 125 && !p.overdue);

    let ov = industry_maintenance::due_date(100, 30, 50, 135);
    assert(ov.ok && ov.due_day == 130 && ov.overdue);

    let bad = industry_maintenance::due_date(100, 0, 10, 110);
    assert(!bad.ok && bad.rc == 1);
    assert(industry_maintenance::maintenance_diagnostic(bad.rc) == "invalid_maintenance_schedule_params");
    print("E2E OK");
}
