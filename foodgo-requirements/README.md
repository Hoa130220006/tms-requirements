# FoodGo — Hệ thống Đặt đồ ăn trực tuyến (Requirements Management)

## Thông tin dự án
- **Dự án:** FoodGo — Ứng dụng đặt đồ ăn trực tuyến
- **Team:** 8 người (2 BA, 4 Dev, 1 QA, 1 PO) — Scrum 2 tuần/sprint
- **Công cụ RM:** GitHub Issues & Projects + GitHub Actions CI/CD & AI Triage

## Cấu trúc quản lý yêu cầu
- **NEED:** Epic issue với label `feature` + `NEED-01` / `NEED-02`
- **FEAT:** Issue dùng template Feature Request (`feature`)
- **UC:** Issue dùng template User Story (`use-case`)
- **SUPL:** Issue với label `non-functional` + `FURPS-*`

## Kanban Board (5 cột)
| Cột | Ý nghĩa |
|---|---|
| Backlog | Yêu cầu mới ghi nhận, chưa đưa vào sprint |
| In Analysis | BA đang phân tích và viết Acceptance Criteria |
| In Development | Dev đang triển khai code & unit test |
| In Review | PR đang review / QA kiểm thử |
| Done | Đã merge, deploy và verify |

## Built-in Automation Rules
1. `Auto-add to project`: Issue có label `use-case` → tự động thêm vào cột **Backlog**.
2. `Item closed`: Issue được đóng → tự động chuyển sang cột **Done**.

## GitHub Actions Workflows
- `.github/workflows/check-traceability.yml`: Chạy định kỳ mỗi tuần phát hiện UC không liên kết FEAT.
- `.github/workflows/ci-cd-ai-rm.yml`: Pipeline CI/CD + AI tự động chạy test, cập nhật trạng thái/tạo bug khi fail, và dùng LLM/Python classifier phân loại issue mới, gợi ý priority và assignee.
