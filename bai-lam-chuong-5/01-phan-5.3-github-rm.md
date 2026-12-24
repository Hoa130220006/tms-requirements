# Mục 5.3 — Thực hành: Quản lý yêu cầu với GitHub Issues & Projects (TMS)

## I. Kết quả triển khai 8 nhiệm vụ thực hành (5.3.10)

Toàn bộ cấu trúc repository `tms-requirements` đã được tạo sẵn tại thư mục `d:\Thực Hàng\tms-requirements\`, sẵn sàng đẩy lên GitHub:

1. **4 Issue Templates & `config.yml`**:
   - `.github/ISSUE_TEMPLATE/feature-request.md`
   - `.github/ISSUE_TEMPLATE/user-story.md`
   - `.github/ISSUE_TEMPLATE/bug-report.md`
   - `.github/ISSUE_TEMPLATE/change-request.md`
   - `.github/ISSUE_TEMPLATE/config.yml` (`blank_issues_enabled: false` + 3 contact links).
2. **Bộ 21 Labels đầy đủ** (Loại yêu cầu, NEED, Ưu tiên, Trạng thái, FURPS+): được định nghĩa và tự động tạo bằng script `scripts/setup-github-rm.ps1`.
3. **3 Milestones cho 3 Phase của TMS**:
   - `Phase 1 — MVP` (Tháng 1–4): NEED-01 + FEAT-01, FEAT-02, FEAT-04.
   - `Phase 2 — Enhanced` (Tháng 5–8): NEED-02 + FEAT-03.
   - `Phase 3 — Advanced` (Tháng 9–12): NEED-03 + FEAT-05.
4. **10 Issues mẫu** (vượt yêu cầu tối thiểu 8 issues: **2 NEED, 3 FEAT, 3 UC, 2 SUPL**) đã được soạn đầy đủ nội dung chuẩn template trong `scripts/setup-github-rm.ps1`.
5. **GitHub Project Kanban (6 cột)** — `TMS — Requirement Tracker`:
   - `Backlog` → `In Analysis` → `Specified` → `In Development` → `In Review` → `Done`.
6. **Built-in Automation**:
   - Rule 1: `Auto-add to project` với filter `is:issue label:use-case` → tự động thêm vào cột **Backlog**.
   - Rule 2: `Item closed` → tự động chuyển sang cột **Done**.
   - Rule 3: `Pull request merged` → tự động chuyển sang cột **In Review**.
   - Rule 4: `Item reopened` → tự động chuyển về cột **In Analysis**.
7. **Traceability**:
   - Trong mỗi Epic `FEAT`, có Task List (`- [ ] #issue UC-...`) liên kết trực tiếp tới các UC con.
   - Trong mỗi `UC`, có mục `## FEAT liên quan` mention rõ `FEAT ID: FEAT-XX`.
   - Ma trận tổng quan lưu tại `docs/traceability-matrix.md`.
8. **GitHub Actions Workflow “Check Traceability”**:
   - Đã cài đặt tại `.github/workflows/check-traceability.yml`, chạy định kỳ vào 9h sáng thứ Hai hàng tuần (`cron: '0 9 * * 1'`) và hỗ trợ chạy thủ công (`workflow_dispatch`).

---

## II. Đáp án phần Tự kiểm tra (Trang 26)

### Câu 1. Phân tích Kanban board sau khi hoàn thành thực hành

Giả sử trạng thái Kanban board hiện tại của 10 issues (2 NEED, 3 FEAT, 3 UC, 2 SUPL) như sau:

| Cột Kanban | Số lượng | Danh sách Issue |
|---|---:|---|
| **Backlog** | 1 | `#10 SUPL-R-01` (Uptime 99.9%) |
| **In Analysis** | 3 | `#2 NEED-02`, `#5 FEAT-03`, `#8 UC-CTDT-01` |
| **Specified** | 3 | `#4 FEAT-02`, `#7 UC-DK-02`, `#9 SUPL-P-01` |
| **In Development** | 3 | `#1 NEED-01`, `#3 FEAT-01`, `#6 UC-DK-01` |
| **In Review** | 0 | *(Chưa có PR hoàn tất chờ QA)* |
| **Done** | 0 | *(Chưa hoàn thành sprint)* |

- **(a) Số lượng issue trong mỗi cột:** Backlog (1), In Analysis (3), Specified (3), In Development (3), In Review (0), Done (0).
- **(b) Cách nhận biết issue đang bị blocked:** Lọc trên board theo label `blocked` (màu đỏ `#D73A4A`). Ví dụ: nếu `UC-DK-01` phụ thuộc vào `FEAT-04` (Quản lý danh mục môn học) chưa xong, BA/Dev sẽ gắn label `blocked` và ghi rõ `Blocked by #...` trong comment.
- **(c) Làm sao biết issue nào đã sẵn sàng cho developer:** Dựa đồng thời vào **2 dấu hiệu**: (1) Issue đang nằm ở cột **Specified**, và (2) Issue có label `ready-for-dev` (đã hoàn thiện User Story, Acceptance Criteria dạng checkbox và liên kết FEAT ID).

---

### Câu 2. So sánh Issue Template và GitHub Actions trong duy trì chất lượng yêu cầu

| Tiêu chí | Issue Template | GitHub Actions |
|---|---|---|
| **Thời điểm tác động** | **Phòng ngừa trước (Proactive)** — ngay lúc người dùng soạn thảo issue. | **Kiểm tra & xử lý sau (Reactive / Scheduled)** — sau khi issue/PR đã được tạo, cập nhật hoặc theo lịch định kỳ. |
| **Vấn đề giải quyết** | Chuẩn hóa cấu trúc yêu cầu, nhắc người viết điền đủ các mục bắt buộc (User Story, FEAT ID, Acceptance Criteria, Impact Analysis), tự động gắn sẵn bộ label mặc định. | Tự động hóa quy trình vận hành: kiểm tra GAP traceability, tự động gắn/gỡ label theo logic điều kiện, tự động đóng issue khi merge PR, gửi cảnh báo khi thiếu trường. |
| **Giới hạn** | Người dùng vẫn có thể xóa trắng hoặc bỏ qua các mục trong mẫu mà GitHub không chặn submit (với Markdown template). | Không hướng dẫn người dùng viết đúng cấu trúc ngay từ đầu; nếu thiếu template thì dữ liệu đầu vào lộn xộn khiến script khó parse. |

- **Có thể dùng một trong hai mà không cần cái kia không?**
  - **Không nên**, vì hai công cụ này **bổ trợ lẫn nhau**. Nếu chỉ có Issue Template mà không có Actions, đội ngũ vẫn có thể bỏ sót `FEAT ID` hoặc quên cập nhật trạng thái khi merge code. Ngược lại, nếu chỉ có Actions mà không có Template, dữ liệu đầu vào thiếu nhất quán dẫn đến quy tắc tự động dễ sai lệch. Kết hợp cả hai giúp đảm bảo chất lượng từ lúc nhập liệu đến suốt vòng đời yêu cầu.

---

### Câu 3. Phát hiện UC mới quên liên kết FEAT cha và quên gán label

Hệ thống GitHub RM phát hiện và xử lý sai sót này qua **3 lớp phòng vệ kết hợp**:

1. **Lớp 1 — GitHub Actions (Ngay khi tạo issue):**
   - Workflow `label-issue.yml` kích hoạt trên sự kiện `issues: [opened]`. Khi thấy issue không có label `bug` và chưa có `needs-analysis`, hệ thống tự động gán label `needs-analysis` (và có thể đăng comment nhắc điền `FEAT ID` và chọn đúng label loại yêu cầu).
2. **Lớp 2 — Built-in Automation (Cập nhật Kanban):**
   - Vì đồng nghiệp quên gán label `use-case`, rule `Auto-add to project (label:use-case)` sẽ **không** tự động đưa issue này vào board — đây là dấu hiệu cảnh báo trong bước rà soát hàng ngày (Triage). Nếu mở rộng rule Auto-add cho mọi issue mới (hoặc gán `needs-analysis`), issue sẽ xuất hiện ở cột **Backlog** mà không có thẻ màu xanh `use-case`, dễ dàng nhận ra bằng mắt thường.
3. **Lớp 3 — GitHub Actions định kỳ (`check-traceability.yml`) + Quy trình thủ công (Backlog Refinement):**
   - Trong buổi Backlog Refinement hàng tuần, BA lọc các issue `no:label` để gán lại label `use-case`.
   - Sau khi đã có label `use-case`, workflow `check-traceability.yml` chạy lúc 9h sáng thứ Hai (hoặc chạy thủ công) sẽ quét regex `FEAT ID:\s*FEAT-\d+` trong body và **báo lỗi (exit 1)** liệt kê rõ `UC #<số>: <tiêu đề>` là UC mồ côi (orphan UC) để BA bổ sung liên kết ngay.

---

### Câu 4. Thiết kế GitHub Actions workflow tự động gán `needs-analysis` trừ `bug`

File YAML hoàn chỉnh (đã lưu tại `tms-requirements/.github/workflows/label-issue.yml`):

```yaml
name: Auto-label New Issues (Non-Bug)

on:
  issues:
    types: [opened]

permissions:
  issues: write

jobs:
  label:
    runs-on: ubuntu-latest
    steps:
      - name: Add needs-analysis label if not a bug
        uses: actions/github-script@v7
        with:
          script: |
            const issue = context.payload.issue;
            const labels = (issue.labels || []).map(l => l.name.toLowerCase());
            const isBug = labels.includes('bug') || issue.title.toLowerCase().startsWith('[bug]');

            if (!isBug && !labels.includes('needs-analysis')) {
              await github.rest.issues.addLabels({
                owner: context.repo.owner,
                repo: context.repo.repo,
                issue_number: issue.number,
                labels: ['needs-analysis']
              });
            }
```

---

### Câu 5. Đánh giá khả năng đáp ứng của GitHub Issues & Projects cho TMS (12 người, 80 UC)

- **Có đáp ứng được không?**
  - **Có thể đáp ứng ở mức tốt nếu biết kết hợp GitHub Projects (Custom Fields v2) + GitHub Actions**, đặc biệt phù hợp với ngân sách hạn chế và team có 5 developer làm việc trực tiếp trên GitHub. Tuy nhiên, quy mô 80 UC + 30–50 SUPL (tổng ~120+ yêu cầu) đã nằm ở **ngưỡng chuyển giao** giữa công cụ nhẹ (GitHub) và công cụ trung bình (Jira).
- **Những hạn chế sẽ trở nên rõ rệt nhất khi dự án phát triển:**
  1. **Thiếu Workflow Engine có Validator:** Không thể chặn cứng việc kéo một UC chưa có Acceptance Criteria từ `In Analysis` sang `In Development`.
  2. **Bùng nổ Labels & khó lọc phức tạp:** Nếu mô phỏng mọi thuộc tính RE bằng labels (20–30 labels), giao diện issue sẽ rối; GitHub Search cũng yếu hơn JQL khi cần truy vấn kết hợp nhiều điều kiện traceability.
  3. **Traceability thủ công dễ lệch:** Task list và cross-reference đòi hỏi kỷ luật cao; không có ma trận truy vết tự động đa chiều (NEED → FEAT → UC → Test Case).
  4. **Báo cáo cho Stakeholder hạn chế:** Thiếu sẵn Sprint Burndown, Cumulative Flow Diagram hay báo cáo tỉ lệ MoSCoW tự động gửi email cho Ban Giám hiệu/Phòng Đào tạo.
- **Giải pháp khắc phục nếu tiếp tục dùng GitHub:**
  1. Dùng **GitHub Projects Custom Fields** (Single select cho `Priority`, `MoSCoW`, `Kano`, `NEED ID`) thay vì nhồi tất cả vào Labels.
  2. Viết **GitHub Actions** kiểm tra bắt buộc (Validator giả lập): kiểm tra PR/Issue có đủ `FEAT ID` và `Acceptance Criteria` trước khi cho gán `ready-for-dev`, kèm cron job `check-traceability.yml` hàng tuần.
  3. Kết hợp **Notion** (hoặc GitHub Wiki) lưu BRD/SRS và dùng script GitHub API/GraphQL tự động xuất báo cáo tiến độ hàng tuần cho PO/Stakeholder.
