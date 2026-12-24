# TMS - Hệ thống Quản lý Đào tạo (ICTU)

## Thông tin dự án
- **Môn học:** Phân tích và Quản lý Yêu cầu (AMS331)
- **Thời gian:** 12 tháng
- **Team:** 12 người (3 BA, 5 Dev, 2 QA, 1 PO, 1 RE Lead)
- **Mô hình:** Hybrid (upfront planning + Agile/Scrum)

## Cấu trúc quản lý yêu cầu

### Phân cấp yêu cầu
- **NEED** → Milestone / Epic issue (vd: `NEED-01`: Tự động hóa đăng ký môn)
- **FEAT** → Label `feature` + Epic issue
- **UC** → Issue với label `use-case`
- **SUPL** → Issue với label `non-functional` + label nhóm `FURPS-*`

### Trạng thái yêu cầu
| Cột Projects | Ý nghĩa |
|---|---|
| Backlog | Chưa được ưu tiên cho sprint hiện tại |
| In Analysis | BA đang phân tích |
| Specified | Đã có acceptance criteria (Ready for Dev) |
| In Development | Developer đang code |
| In Review | QA đang test / PR đang review |
| Done | Đã hoàn thành, đã merge & verify |

### Traceability
- Mỗi Epic FEAT chứa task list liên kết đến các UC con.
- Mỗi UC issue mention `FEAT ID` cha tương ứng.
- Mỗi PR (Pull Request) phải mention ít nhất 1 issue (vd: `Closes #4`).

### Liên kết nhanh
- [Kanban Board (TMS — Requirement Tracker)](https://github.com/users/Hoa130220006/projects/1)
- [Issue Templates](https://github.com/Hoa130220006/tms-requirements/issues/new/choose)
- [Traceability Matrix](./docs/traceability-matrix.md)
- [Bài làm đầy đủ Chương 5 (5.3 → 5.8)](./bai-lam-chuong-5/)
- [Hướng dẫn chạy script tạo Labels/Milestones/Issues](./scripts/setup-github-rm.ps1)
