# Traceability Matrix — TMS (Hệ thống Quản lý Đào tạo ICTU)

| REQ ID | NEED | FEAT | UC | SUPL | Priority | Status | Milestone |
|---|---|---|---|---|---|---|---|
| #1 | NEED-01 | — | — | — | P0-Critical | In Development | Phase 1 — MVP |
| #2 | NEED-02 | — | — | — | P1-High | In Analysis | Phase 2 — Enhanced |
| #3 | NEED-01 | FEAT-01 | — | — | P0-Critical | In Development | Phase 1 — MVP |
| #4 | NEED-01 | FEAT-02 | — | — | P1-High | Specified | Phase 1 — MVP |
| #5 | NEED-02 | FEAT-03 | — | — | P2-Medium | In Analysis | Phase 2 — Enhanced |
| #6 | NEED-01 | FEAT-01 | UC-DK-01 | — | P0-Critical | In Development | Phase 1 — MVP |
| #7 | NEED-01 | FEAT-01 | UC-DK-02 | — | P1-High | Specified | Phase 1 — MVP |
| #8 | NEED-02 | FEAT-03 | UC-CTDT-01 | — | P2-Medium | In Analysis | Phase 2 — Enhanced |
| #9 | NEED-01 | FEAT-01, FEAT-02 | UC-DK-01 | SUPL-P-01 | P0-Critical | Specified | Phase 1 — MVP |
| #10 | NEED-01 | FEAT-01 | UC-DK-01, UC-DK-02 | SUPL-R-01 | P1-High | Backlog | Phase 1 — MVP |

## Quy tắc kiểm tra Traceability
1. Mọi `UC` bắt buộc phải có `FEAT ID: FEAT-XX` trong phần mô tả.
2. Mọi `FEAT` bắt buộc phải có `NEED ID: NEED-XX` và Task List trỏ tới các `UC` con.
3. Mọi `SUPL` bắt buộc phải có label `non-functional`, label `FURPS-*`, và liên kết tới `FEAT`/`UC` tương ứng.
