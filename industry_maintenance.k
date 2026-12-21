namespace industry_maintenance;

import std;
import .internal.industry_maintenance_core;

struct MaintenancePlan {
    ok:      bool = false,
    rc:      i64  = 0,
    due_day: i64  = 0,
    overdue: bool = false,
}

inline fn maintenance_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid_maintenance_schedule_params";
}

inline fn due_date(last_day: i64, interval_days: i64, remaining_run_days: i64, now_day: i64) -> MaintenancePlan {
    if last_day < 0 || interval_days <= 0 || remaining_run_days < 0 || now_day < last_day {
        return MaintenancePlan { ok: false, rc: 1, .. };
    }
    let cal_due = last_day + interval_days;
    let run_due = now_day + remaining_run_days;
    let next_due = industry_maintenance_core::min_i64(cal_due, run_due);
    let overdue = now_day > next_due;
    return MaintenancePlan { ok: true, rc: 0, due_day: next_due, overdue: overdue };
}
