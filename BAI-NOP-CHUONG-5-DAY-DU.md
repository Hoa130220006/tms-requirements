# BÁO CÁO THỰC HÀNH & BÀI TẬP CHƯƠNG 5 (MỤC 5.3 → 5.8)
**Môn học:** Phân tích và Quản lý Yêu cầu (AMS331)  
**Tài khoản GitHub triển khai:** https://github.com/Hoa130220006/tms-requirements  
**Kanban Board:** https://github.com/users/Hoa130220006/projects/1  

---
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


---

# Mục 5.4 — Thực hành: Quản lý yêu cầu với Jira (TMS)

## I. Hoàn thành 10 nhiệm vụ thực hành Jira RM cho TMS (5.4.10)

### 1. Tạo Scrum Project
- **Name:** `TMS — Quản lý Đào tạo`
- **Key:** `TMS` (Issue keys: `TMS-1`, `TMS-2`, ...)
- **Template:** `Scrum` (phù hợp mô hình Hybrid: lập kế hoạch theo Phase/Release kết hợp thực thi theo Sprint 2 tuần).

### 2. Tạo Custom Issue Type “Change Request”
- Vào **Project Settings → Issue Types → Add Issue Type**:
  - **Name:** `Change Request`
  - **Description:** `Yêu cầu thay đổi đối với các yêu cầu (NEED/FEAT/UC/SUPL) đã chốt baseline.`
  - **Icon:** Biểu tượng mũi tên vòng (Change).

### 3. Thiết lập Custom Fields cho RE (8 trường — vượt yêu cầu tối thiểu 5 trường)

| STT | Tên Field | Loại Field | Giá trị / Cách dùng |
|---:|---|---|---|
| 1 | `NEED ID` | Select List (single) | `NEED-01`, `NEED-02`, `NEED-03` |
| 2 | `FEAT ID` | Select List (single) | `FEAT-01`, `FEAT-02`, `FEAT-03`, `FEAT-04`, `FEAT-05` |
| 3 | `Kano Category` | Select List (single) | `Basic`, `Performance`, `Delighter`, `Indifferent`, `Reverse` |
| 4 | `MoSCoW Priority` | Select List (single) | `Must-have`, `Should-have`, `Could-have`, `Won't-have` |
| 5 | `Acceptance Criteria` | Paragraph (multi-line) | Danh sách tiêu chí chấp nhận (Given-When-Then) |
| 6 | `Stakeholder` | Select List (multiple) | `Sinh viên`, `Giảng viên`, `Phòng Đào tạo`, `Ban Giám hiệu`, `Phụ huynh` |
| 7 | `FURPS+ Type` | Select List (single) | `F`, `U`, `R`, `P`, `S`, `Design`, `Implementation`, `Interface`, `Physical` |
| 8 | `Related UC / FEAT` | URL Field | Liên kết nhanh tới issue/tài liệu đặc tả liên quan |

*Gắn các trường trên vào Screen của `Story`, `Task`, và `Change Request` trong **Project Settings → Screens**.*

### 4. Tạo 3 Epic cho NEED
1. **`TMS-1` (Epic) — NEED-01: Tự động hóa đăng ký môn học**
   - *Summary:* Giảm thời gian xử lý đăng ký môn học từ 5 ngày xuống < 1 ngày; giảm sai sót từ 3% xuống < 0.1%.
   - *NEED ID:* `NEED-01` | *MoSCoW:* `Must-have`
2. **`TMS-2` (Epic) — NEED-02: Minh bạch thông tin đào tạo**
   - *Summary:* Cung cấp cổng tra cứu chương trình đào tạo, lịch học, điểm số và tiến độ tín chỉ theo thời gian thực.
   - *NEED ID:* `NEED-02` | *MoSCoW:* `Must-have`
3. **`TMS-3` (Epic) — NEED-03: Cảnh báo học vụ sớm**
   - *Summary:* Tự động phát hiện sớm sinh viên có nguy cơ rớt môn/bị cảnh báo học vụ để cố vấn học tập can thiệp kịp thời.
   - *NEED ID:* `NEED-03` | *MoSCoW:* `Should-have`

### 5. Tạo 10 Issues (3 FEAT, 5 UC, 2 SUPL)

| Key | Type | Labels | Summary | Epic Link | FEAT ID | Kano / FURPS+ | MoSCoW | Stakeholder |
|---|---|---|---|---|---|---|---|---|
| `TMS-4` | Story | `feature` | FEAT-01: Đăng ký môn học trực tuyến | `TMS-1` | `FEAT-01` | Performance | Must-have | Sinh viên, Phòng Đào tạo |
| `TMS-5` | Story | `feature` | FEAT-02: Xếp thời khóa biểu tự động | `TMS-1` | `FEAT-02` | Performance | Must-have | Phòng Đào tạo, Giảng viên |
| `TMS-6` | Story | `feature` | FEAT-03: Tra cứu chương trình đào tạo | `TMS-2` | `FEAT-03` | Basic | Should-have | Sinh viên, Giảng viên |
| `TMS-7` | Story | `use-case` | UC-DK-01: Sinh viên đăng ký môn học | `TMS-1` | `FEAT-01` | Performance | Must-have | Sinh viên, Phòng Đào tạo |
| `TMS-8` | Story | `use-case` | UC-DK-02: Sinh viên hủy đăng ký môn học | `TMS-1` | `FEAT-01` | Basic | Must-have | Sinh viên |
| `TMS-9` | Story | `use-case` | UC-DK-03: Xem lịch sử đăng ký môn học | `TMS-1` | `FEAT-01` | Basic | Should-have | Sinh viên |
| `TMS-10` | Story | `use-case` | UC-TKB-01: Tự động sinh TKB theo lớp học phần | `TMS-1` | `FEAT-02` | Performance | Must-have | Phòng Đào tạo |
| `TMS-11` | Story | `use-case` | UC-CTDT-01: Tra cứu CTDT & tiến độ tín chỉ | `TMS-2` | `FEAT-03` | Basic | Should-have | Sinh viên, Giảng viên |
| `TMS-12` | Task | `non-functional` | SUPL-P-01: Phản hồi ≤ 2s với 5.000 CCU | `TMS-1` | `FEAT-01` | FURPS+: `P` | Must-have | Sinh viên, Phòng Đào tạo |
| `TMS-13` | Task | `non-functional` | SUPL-R-01: Uptime ≥ 99.9% mùa đăng ký | `TMS-1` | `FEAT-01` | FURPS+: `R` | Must-have | Ban Giám hiệu, Phòng Đào tạo |

*(Mỗi UC đều điền đầy đủ Description dạng User Story và Acceptance Criteria dạng Given-When-Then).*

### 6. Thiết lập Issue Links (Traceability)
- `TMS-7`, `TMS-8`, `TMS-9` (`UC-DK-01..03`) — **relates to** → `TMS-4` (`FEAT-01`).
- `TMS-10` (`UC-TKB-01`) — **relates to** → `TMS-5` (`FEAT-02`).
- `TMS-11` (`UC-CTDT-01`) — **relates to** → `TMS-6` (`FEAT-03`).
- `TMS-12` (`SUPL-P-01`) — **relates to** → `TMS-4` (`FEAT-01`), `TMS-5` (`FEAT-02`), `TMS-7` (`UC-DK-01`).
- `TMS-13` (`SUPL-R-01`) — **relates to** → `TMS-4` (`FEAT-01`), `TMS-7` (`UC-DK-01`), `TMS-8` (`UC-DK-02`).

### 7. Thiết lập Workflow “RE Lifecycle” (7 trạng thái + Validators)

```mermaid
flowchart LR
    P["Proposed (Đề xuất)"] --> A["In Analysis (Đang phân tích)"]
    A --> S["Specified (Đã đặc tả)"]
    A -. "Không khả thi" .-> R["Rejected (Từ chối)"]
    S --> D["In Development (Đang phát triển)"]
    S -. "Thay đổi" .-> A
    D --> IR["In Review (Đang kiểm tra)"]
    IR --> DN["Done (Hoàn thành)"]
    IR -. "Bug" .-> D
```

- **Validator 1 (`In Analysis → Specified`):**
  - *Field Required Validator:* `Acceptance Criteria`, `MoSCoW Priority`, `FEAT ID` không được để trống.
  - *Permission Condition:* Chỉ nhóm `ba-team` được thực hiện.
- **Validator 2 (`In Development → In Review`):**
  - *Field Required Validator:* Phải có liên kết PR/Commit hoặc Comment giải pháp kỹ thuật; `Assignee` không được để trống.

### 8. Viết 3+ JQL Queries phát hiện GAP trong Traceability

```jql
-- 1. Tìm UC (Story) không có FEAT ID
project = TMS AND issuetype = Story AND "FEAT ID" IS EMPTY AND (labels IS EMPTY OR labels != feature)

-- 2. Tìm UC (Story) không liên kết với Epic (NEED) nào
project = TMS AND issuetype = Story AND "Epic Link" IS EMPTY AND (labels IS EMPTY OR labels != feature)

-- 3. Tìm SUPL (Task) thiếu phân loại FURPS+ Type
project = TMS AND issuetype = Task AND labels = non-functional AND "FURPS+ Type" IS EMPTY

-- 4. Tìm UC đã Specified quá 2 tuần nhưng chưa được đưa vào Development
project = TMS AND issuetype = Story AND status = "Specified" AND updated <= -2w
```

### 9. Tạo Dashboard “TMS RE Dashboard” (4+ Gadgets)
1. **Filter Results:** Liệt kê tất cả UC ở trạng thái `In Analysis` hoặc `Specified`.
2. **Two Dimensional Filter Statistics:** Hàng = `FEAT ID`, Cột = `Status` (theo dõi tiến độ từng FEAT).
3. **Pie Chart:** Phân bố UC theo `MoSCoW Priority`.
4. **Created vs. Resolved Chart:** Xu hướng tạo mới và hoàn thành UC hàng tuần.
5. **Issue Statistics:** Khối lượng UC theo `Assignee`.

### 10. Lưu JQL Filter & Subscription hàng tuần
- Lưu JQL #1 thành filter tên **`TMS — Weekly Traceability GAP Report`**.
- Vào **Details → New Subscription**:
  - **Recipients:** Group `re-leads` (hoặc cá nhân RE Lead).
  - **Schedule:** Days per week → **Monday**, **08:30 AM**.
  - **Email this filter, even if there are no issues found:** Tích chọn (để RE Lead yên tâm biết tuần này không có GAP).

---

## II. Đáp án phần Tự kiểm tra 5.4 (Trang 33)

### Câu 1. So sánh Custom Fields trong Jira và mô phỏng bằng Labels trong GitHub

| Tiêu chí | Custom Fields (Jira) | Labels (GitHub Issues) |
|---|---|---|
| **Kiểu dữ liệu** | Đa dạng: Single/Multi Select, Text, Number, Date, URL, User Picker. | Chỉ là chuỗi văn bản phẳng (flat string). |
| **Ràng buộc giá trị** | Ép chọn đúng danh sách định sẵn (tránh sai chính tả, tránh chọn 2 mức ưu tiên cùng lúc). | Dễ gán nhầm 2 label mâu thuẫn (vd: vừa `P0-Critical` vừa `P3-Low`). |
| **Truy vấn & Báo cáo** | Hỗ trợ mạnh trong JQL, Pie Chart, 2D Filter Statistics. | Khó nhóm theo chiều dữ liệu để vẽ biểu đồ. |
| **Validator** | Có thể bắt buộc nhập (Field Required) trong workflow. | Không thể bắt buộc gán label khi chuyển cột Kanban. |

- **Khi nào Labels là đủ?** Dự án nhỏ (< 50 yêu cầu, 5–10 người), quy trình đơn giản, ít loại thuộc tính (chỉ cần loại yêu cầu + mức ưu tiên) và không cần báo cáo thống kê phức tạp.
- **Khi nào bắt buộc phải cần Custom Fields?** Dự án vừa và lớn (> 50–100 yêu cầu), cần báo cáo đa chiều cho stakeholder (theo NEED, FEAT, MoSCoW, Kano, FURPS+), cần kiểm soát chất lượng bằng workflow validator và kiểm tra GAP tự động bằng JQL.

### Câu 2. JQL tìm Story (UC) thỏa mãn đồng thời 3 điều kiện

```jql
project = TMS AND issuetype = Story AND "Epic Link" = NEED-01 AND "MoSCoW Priority" = "Must-have" AND status = "In Analysis" AND updated <= -5d
```
*(Lưu ý: nếu Epic key là `TMS-1` trong Jira Cloud next-gen/team-managed, dùng `parent = TMS-1` thay cho `"Epic Link" = NEED-01`).*

### Câu 3. Thiết kế 3 Validators cho transition `In Development → In Review`
Mục tiêu đảm bảo code đã sẵn sàng để QA test:
1. **Pull Request / Code Link Validator (Development/Field Required):** Bắt buộc issue phải có ít nhất 1 Pull Request đã mở (hoặc trường `PR Link` không được để trống) để QA và Reviewer có mã nguồn kiểm tra.
2. **Unit Test / Checklist Validator (Field Required):** Trường `Dev Self-Test Notes` (hoặc checkbox `Unit Tests Passed`) bắt buộc phải được điền/tích, xác nhận developer đã chạy pass toàn bộ unit test và đối chiếu từng Acceptance Criteria.
3. **Deployment Environment Validator (Field Required):** Trường `Staging Build Version` (hoặc `Test Environment`) không được để trống, đảm bảo tính năng đã được deploy lên môi trường Staging để QA có thể vào kiểm thử ngay mà không bị trả ngược.

### Câu 4. JQL Filter & Subscription gửi báo cáo hàng tuần cho Trưởng phòng Đào tạo (NEED-01)
- **JQL Filter** (đặt tên: `TMS — Báo cáo tiến độ NEED-01 hàng tuần`):
  ```jql
  project = TMS AND issuetype = Story AND "NEED ID" = "NEED-01" AND (labels IS EMPTY OR labels != feature) ORDER BY status ASC, "MoSCoW Priority" ASC
  ```
- **Cách cấu hình Subscription:**
  1. Lưu JQL trên thành Filter, bấm **Details → Edit Permissions**, chia sẻ quyền `View` cho tài khoản của Trưởng phòng Đào tạo (hoặc nhóm `stakeholders-pdt`).
  2. Chọn **Details → New Subscription**.
  3. **Recipients:** Chọn user Trưởng phòng Đào tạo (hoặc nhóm `stakeholders-pdt`).
  4. **Schedule:** `Days per week` → chọn **Monday**, giờ **08:00 AM** (trước buổi họp giao ban đầu tuần).
  5. Tích chọn **Email this filter, even if there are no issues found** rồi bấm **Subscribe**.

### Câu 5. Lựa chọn công cụ cho dự án TMS (200–300 từ)

Với đặc điểm của dự án **TMS — Hệ thống Quản lý Đào tạo (ICTU)** gồm 12 thành viên (3 BA, 5 Dev, 2 QA, 1 PO, 1 RE Lead), kéo dài 12 tháng theo mô hình Hybrid với khoảng 50–80 Use Case và 30–50 yêu cầu phi chức năng (SUPL), tôi lựa chọn **Jira Cloud (Standard) kết hợp tích hợp GitHub cho mã nguồn**.

Thứ nhất, về **quy mô và quy trình**, tổng số yêu cầu của TMS vượt ngưỡng 100 hạng mục và vận hành theo mô hình Hybrid nên cần kiểm soát chặt chẽ vòng đời yêu cầu (Proposed → In Analysis → Specified → In Development → In Review → Done). Jira cung cấp Workflow Engine với Validators giúp chặn tuyệt đối các UC chưa có Acceptance Criteria lọt sang đội Dev — điều mà GitHub Projects không làm được triệt để.

Thứ hai, về **traceability và báo cáo**, TMS có nhiều bên liên quan ngoài kỹ thuật như Phòng Đào tạo và Ban Giám hiệu. Jira hỗ trợ Custom Fields chuẩn hóa (NEED ID, FEAT ID, Kano, MoSCoW, FURPS+), Issue Links và JQL giúp RE Lead phát hiện GAP chỉ trong vài giây, đồng thời tạo Dashboard trực quan và tự động gửi email báo cáo tiến độ hàng tuần cho stakeholder.

Thứ ba, về **ngân sách và kỹ năng team**, chi phí Jira Standard cho 12 người chỉ khoảng \$98/tháng (~1.170 USD/năm), hoàn toàn hợp lý so với rủi ro trễ tiến độ hoặc sai sót yêu cầu trong dự án kéo dài 1 năm. Đội ngũ có RE Lead và 3 BA đủ năng lực cấu hình Jira, trong khi 5 Dev vẫn giữ trải nghiệm Git liền mạch nhờ plugin tích hợp GitHub for Jira. Vì vậy, Jira là lựa chọn tối ưu và bền vững nhất cho TMS.


---

# Mục 5.5 — AI và Tự động hóa trong Công cụ RM (Đáp án Tự kiểm tra)

### Câu 1. Phân biệt 3 cấp độ tự động hóa trong RM & ví dụ dự án TMS

| Cấp độ | Bản chất | Ví dụ cụ thể trong dự án TMS | Đánh giá mức độ sẵn sàng |
|---|---|---|---|
| **Cấp 1: Rule-based Automation** | Dựa trên luật tất định `If X → Then Y`, không cần AI. | Khi Dev merge PR có dòng `Closes #6` (`UC-DK-01`), GitHub Actions tự động đóng issue và chuyển thẻ từ `In Development` sang `In Review` / `Done`. | **Sẵn sàng áp dụng ngay** — tin cậy 100%, chi phí thấp, nên triển khai đại trà. |
| **Cấp 2: AI-Assisted (AI hỗ trợ)** | AI phân tích ngữ cảnh và **đề xuất**, con người review và **quyết định**. | Khi BA tạo issue `UC-DK-05: Xem lịch sử đăng ký`, Atlassian Intelligence / LLM tự động sinh nháp 5 Acceptance Criteria và gợi ý gán cho BA phụ trách mảng đăng ký môn; BA rà soát rồi xác nhận. | **Sẵn sàng áp dụng có kiểm soát** — tiết kiệm 40–60% thời gian thao tác lặp lại nhưng bắt buộc có bước human-in-the-loop. |
| **Cấp 3: AI-Autonomous (AI tự động hoàn toàn)** | AI tự động ra quyết định và thực thi thay đổi mà không cần người duyệt. | AI tự động đọc phản hồi sinh viên, tự đóng các bug mà AI cho là trùng lặp và tự đổi mức ưu tiên từ `P0` xuống `P3` không qua PO/RE Lead. | **Cần thận trọng / Chưa khuyến nghị** — rủi ro cao nếu AI phân loại nhầm lỗi nghiêm trọng (vd: lỗi đăng ký môn gây mất tín chỉ) hoặc đóng nhầm yêu cầu hợp lệ. |

---

### Câu 2. Thiết kế GitHub Actions workflow thực hiện đồng thời 3 việc khi tạo issue mới

File YAML hoàn chỉnh (đã lưu tại `tms-requirements/.github/workflows/welcome-and-triage.yml`):

```yaml
name: Welcome and Triage New Issues

on:
  issues:
    types: [opened]

permissions:
  issues: write

jobs:
  triage:
    runs-on: ubuntu-latest
    steps:
      # (a) Gán label needs-analysis và (c) Post comment chào mừng
      - name: Add needs-analysis label and welcome comment
        uses: actions/github-script@v7
        with:
          script: |
            const issue = context.payload.issue;
            const labels = (issue.labels || []).map(l => l.name.toLowerCase());

            if (!labels.includes('needs-analysis')) {
              await github.rest.issues.addLabels({
                owner: context.repo.owner,
                repo: context.repo.repo,
                issue_number: issue.number,
                labels: ['needs-analysis']
              });
            }

            await github.rest.issues.createComment({
              owner: context.repo.owner,
              repo: context.repo.repo,
              issue_number: issue.number,
              body: '👋 Chào mừng bạn đã tạo yêu cầu mới! Vui lòng điền đầy đủ **FEAT ID** và **Acceptance Criteria** để BA có thể nhanh chóng phân tích.'
            });

      # (b) Thêm issue vào GitHub Project "TMS Board"
      - name: Add issue to GitHub Project "TMS Board"
        env:
          GH_TOKEN: ${{ secrets.PROJECT_PAT }} # PAT có quyền project:write
          PROJECT_NUMBER: 1                    # Số thứ tự của Project "TMS Board"
          ISSUE_URL: ${{ github.event.issue.html_url }}
        run: |
          gh project item-add "$PROJECT_NUMBER" \
            --owner "${{ github.repository_owner }}" \
            --url "$ISSUE_URL"
```

---

### Câu 3. Áp dụng Prompt mẫu “Sinh Acceptance Criteria” cho `UC-DK-01` và đánh giá kết quả

#### Đầu vào (User Story `UC-DK-01`)
> **Là một** sinh viên, **tôi muốn** chọn môn học từ danh sách môn được mở và đăng ký, **để** hoàn thành việc đăng ký môn học cho học kỳ mà không cần đến phòng đào tạo.

#### Kết quả Acceptance Criteria do LLM sinh ra
- [ ] **AC1 (Happy Path — Đăng ký thành công):** Given sinh viên đã đăng nhập trong thời gian mở cổng đăng ký và lớp học phần còn chỗ trống, không trùng lịch, đủ môn tiên quyết, When sinh viên chọn lớp học phần và nhấn "Đăng ký", Then hệ thống lưu kết quả đăng ký, giảm sĩ số còn lại đi 1 và gửi email xác nhận trong vòng 5 phút.
- [ ] **AC2 (Edge Case — Không đủ điều kiện tiên quyết):** Given sinh viên chưa đạt môn học tiên quyết của học phần muốn đăng ký, When sinh viên nhấn "Đăng ký", Then hệ thống từ chối đăng ký và hiển thị thông báo nêu rõ mã và tên môn tiên quyết còn thiếu.
- [ ] **AC3 (Edge Case — Trùng lịch học):** Given lớp học phần được chọn có khung giờ trùng với một môn sinh viên đã đăng ký trong cùng học kỳ, When sinh viên nhấn "Đăng ký", Then hệ thống chặn đăng ký, hiển thị chi tiết ca học bị trùng và gợi ý các lớp học phần khác của cùng môn học còn chỗ trống (nếu có).
- [ ] **AC4 (Edge Case — Hết sĩ số):** Given lớp học phần đã đạt sĩ số tối đa, When sinh viên nhấn "Đăng ký", Then hệ thống không ghi nhận vào danh sách chính thức và hiển thị tùy chọn "Tham gia danh sách chờ (Waitlist)".
- [ ] **AC5 (Edge Case — Vượt quá giới hạn tín chỉ học kỳ):** Given tổng số tín chỉ đã đăng ký cộng với môn mới vượt quá mức trần quy định (vd: 24 tín chỉ/học kỳ), When sinh viên nhấn "Đăng ký", Then hệ thống từ chối và thông báo giới hạn tín chỉ tối đa cho phép.

#### Đánh giá chất lượng kết quả
- **(a) Đúng format Given-When-Then không?** **Có**, 5/5 AC tuân thủ chặt chẽ cấu trúc `Given [bối cảnh] When [hành động] Then [kết quả mong đợi]` ở dạng checkbox Markdown.
- **(b) Có bao phủ cả happy path và edge cases không?** **Có**, bao phủ đầy đủ 1 luồng chính (AC1) và 4 tình huống ngoại lệ quan trọng nhất trong nghiệp vụ đại học (tiên quyết, trùng lịch, hết chỗ, vượt tín chỉ).
- **(c) Có AC nào mơ hồ hoặc khó kiểm thử không?**
  - Hầu hết đều cụ thể và kiểm thử được. Tuy nhiên, ở **AC5** con số "24 tín chỉ" đang là giả định của AI (cần BA đối chiếu lại quy chế đào tạo ICTU xem sinh viên học lực Yếu/Trung bình bị giới hạn ở 14 hay 18 tín chỉ). Ngoài ra, chưa có AC cho trường hợp **2 sinh viên bấm đăng ký cùng lúc vào chỗ trống cuối cùng (race condition)** — BA nên bổ sung thêm.

---

### Câu 4. So sánh Atlassian Intelligence (Jira) và GitHub Copilot for Issues

| Tiêu chí | Atlassian Intelligence (Jira) | GitHub Copilot for Issues |
|---|---|---|
| **(a) Mức độ tích hợp với công cụ RM** | Tích hợp cực sâu vào hệ sinh thái Jira & Confluence: chuyển ngôn ngữ tự nhiên thành **JQL**, sinh mô tả/AC, gợi ý assignee từ lịch sử, tóm tắt comment và sinh **Sprint Insights**. | Tích hợp sâu với **codebase, Issue và Pull Request**: sinh issue từ mô tả ngắn, tóm tắt discussion, đặc biệt mạnh ở việc **Code Review đối chiếu Acceptance Criteria** của issue được mention trong PR. |
| **(b) Chất lượng đầu ra** | Mạnh về ngữ cảnh quản lý dự án, nghiệp vụ và truy vấn dữ liệu (JQL/Sprint Insights), rất hữu ích cho BA, PO và PM. | Mạnh về ngữ cảnh kỹ thuật (hiểu cấu trúc code, hàm, test trong repo), rất hữu ích cho Dev và Tech Lead khi chuyển đổi từ yêu cầu sang code. |
| **(c) Chi phí** | Bao gồm trong gói **Jira Cloud Premium** (~\$16/user/tháng) và Enterprise (không có trên gói Free/Standard). Với 12 người ≈ **\$192/tháng**. | GitHub Copilot Business **\$19/user/tháng** (hoặc Enterprise \$39/user/tháng). Nếu mua cho cả 12 người ≈ \$228/tháng (hoặc chỉ mua cho 5 Dev ≈ \$95/tháng). |

- **Nếu dự án TMS dùng Jira, có nên bật Atlassian Intelligence không?**
  - **Có nên cân nhắc bật nếu ngân sách cho phép gói Premium** (chênh lệch ~\$94/tháng so với Standard cho 12 người), vì TMS có nhiều stakeholder không rành JQL (Phòng Đào tạo, Ban Giám hiệu) sẽ hưởng lợi lớn từ tìm kiếm ngôn ngữ tự nhiên, tóm tắt thảo luận dài và AI Sprint Insights. Nếu ngân sách eo hẹp, có thể giữ gói Jira Standard và tự tích hợp LLM API qua Jira Automation với chi phí API chỉ vài USD/tháng.

---

### Câu 5. Prompt hoàn chỉnh theo khung RICE để tạo báo cáo tiến độ RE hàng tháng cho TMS

```markdown
### [R] Role (Vai trò)
Bạn là một Requirements Engineering Lead (RE Lead) giàu kinh nghiệm trong các dự án phát triển phần mềm theo mô hình Hybrid (Agile/Scrum + Upfront Planning) cho lĩnh vực giáo dục đại học.

### [I] Instructions (Hướng dẫn nhiệm vụ)
Hãy phân tích dữ liệu danh sách issues dạng JSON dưới đây của dự án TMS và lập một **Báo cáo tiến độ Quản lý Yêu cầu (RE) hàng tháng** ngắn gọn (tối đa 1 trang A4) gửi cho Product Owner và Ban Giám hiệu, bao gồm chính xác 4 phần:
1. **Tổng quan & % Hoàn thành theo NEED và FEAT:**
   - Tính tổng số UC và SUPL, số lượng ở từng trạng thái (`Backlog`, `In Analysis`, `Specified`, `In Development`, `In Review`, `Done`).
   - Lập bảng tính `% hoàn thành = (Số UC ở trạng thái Done / Tổng số UC) * 100%` phân nhóm theo từng `NEED ID` và từng `FEAT ID`.
2. **Phát hiện GAP & Top 3 Bottleneck (Điểm nghẽn):**
   - Chỉ ra chính xác 3 điểm nghẽn nghiêm trọng nhất dựa trên số ngày tồn đọng (`days_in_status`), nhãn `blocked`, thiếu `FEAT ID` hoặc quá tải `assignee`. Nêu rõ mã issue cụ thể làm dẫn chứng.
3. **Đánh giá rủi ro tiến độ tháng tới:**
   - Nhận định liệu các hạng mục `Must-have` thuộc Milestone hiện tại có nguy cơ trễ hạn hay không.
4. **Đề xuất 3 hành động cải thiện cụ thể cho tháng tiếp theo:**
   - Mỗi hành động phải nêu rõ: **Việc cần làm**, **Người phụ trách (BA/Dev/QA/PO)** và **Mục tiêu đo lường được**.

### [C] Context (Bối cảnh dự án)
- **Dự án:** TMS — Hệ thống Quản lý Đào tạo (ICTU), thời gian 12 tháng, team 12 người (3 BA, 5 Dev, 2 QA, 1 PO, 1 RE Lead).
- **Kỳ báo cáo:** Tháng [MM/YYYY] — Giai đoạn hiện tại: [Phase 1 — MVP].
- **Dữ liệu đầu vào (JSON):**
```json
[
  {
    "key": "TMS-7",
    "type": "Story",
    "need_id": "NEED-01",
    "feat_id": "FEAT-01",
    "moscow": "Must-have",
    "status": "Done",
    "assignee": "dev-a",
    "days_in_status": 2,
    "blocked": false
  }
]
```

### [E] Expected Output Format (Định dạng đầu ra)
- Trình bày bằng tiếng Việt chuyên nghiệp, định dạng Markdown rõ ràng (dùng bảng cho phần % hoàn thành, gạch đầu dòng in đậm cho Bottleneck và Hành động).
- Không bịa đặt số liệu ngoài JSON; nếu một trường bị thiếu (`null`), hãy liệt kê vào mục cảnh báo chất lượng dữ liệu.
```


---

# Mục 5.6 — Đáp án Câu hỏi củng cố

## A. Trắc nghiệm

| Câu | Đáp án | Giải thích ngắn gọn |
|---:|:---:|---|
| **Câu 1** | **c** | Status Tracking & Versioning là hoạt động Quản lý yêu cầu (RM); thu thập, phân tích, viết đặc tả thuộc Phát triển yêu cầu (RD). |
| **Câu 2** | **b** | BABOK v3.0 chia Requirements Life Cycle Management thành **5 nhiệm vụ**: Trace, Maintain, Prioritize, Assess Changes, Approve. |
| **Câu 3** | **b** | Quản lý yêu cầu (RDM) là Process Area bắt buộc để tổ chức đạt **CMMI Mức 2 (Managed)**. |
| **Câu 4** | **c** | **Jira** có Workflow Engine mạnh nhất, hỗ trợ đầy đủ Conditions, Validators và Post Functions cho mỗi transition. |
| **Câu 5** | **c** | JQL (Jira Query Language) dùng để truy vấn, lọc issues theo nhiều tiêu chí (status, assignee, custom fields, issue links...). |
| **Câu 6** | **b** | Theo quy tắc kinh nghiệm ở Section 5.1 (trang 6): **30–100 yêu cầu, 5–15 người** → công cụ RM nhẹ (**GitHub Issues hoặc Trello**). *(Nếu mở rộng > 100 yêu cầu hoặc > 15 người thì chuyển sang Jira/Azure DevOps).* |
| **Câu 7** | **c** | Trong GitHub Issues cơ bản, **Labels** được dùng để mô phỏng **Custom Fields** của Jira (Priority, MoSCoW, NEED ID, FURPS+...). |
| **Câu 8** | **a** | Theo Bảng 5.7, **Epic** trong Jira đại diện cho tầng **NEED** (Nhu cầu nghiệp vụ lớn, kéo dài nhiều sprint). |
| **Câu 9** | **b** | Atlassian Intelligence hỗ trợ AI-Generated Issue Description, Smart Assignee Suggestions, AI Summarization, AI-Powered Search (JQL) và Sprint Insights. |
| **Câu 10** | **b** | Trigger phổ biến nhất trong CI/CD để tự động cập nhật trạng thái UC là **khi Pull Request được merge và có mention UC issue** (vd: `Closes #12`). |

---

## B. Tự luận

### Câu 11. So sánh CMMI và BABOK trong cách tiếp cận Quản lý yêu cầu

| Khía cạnh | CMMI (CMMI-DEV v2.0 — Process Area RDM) | BABOK (v3.0 — Requirements Life Cycle Management) |
|---|---|---|
| **(a) Góc nhìn** | **Cấp độ tổ chức** — đánh giá và chuẩn hóa mức độ trưởng thành của quy trình toàn công ty ("What"). | **Cấp độ cá nhân BA** — hướng dẫn kỹ năng, nhiệm vụ và kỹ thuật thực hành cụ thể cho người làm BA ("How"). |
| **(b) 3 yêu cầu / nhiệm vụ chính về RM** | 1. Duy trì sự hiểu biết chung (single source of truth) giữa các bên liên quan.<br>2. Quản lý thay đổi yêu cầu (ghi nhận, phân tích tác động, phê duyệt, truyền đạt).<br>3. Duy trì traceability hai chiều và tính nhất quán giữa yêu cầu với kế hoạch/sản phẩm. | 1. **Trace Requirements:** Thiết lập và duy trì ma trận truy vết từ NEED đến giải pháp.<br>2. **Prioritize Requirements:** Sắp xếp ưu tiên (MoSCoW, Weighted Ranking...).<br>3. **Assess Requirements Changes & Approve:** Đánh giá tác động thay đổi và tổ chức phê duyệt chính thức. |
| **(c) Điểm mạnh** | Tạo khung chuẩn hóa minh bạch, có khả năng kiểm toán (audit) và đảm bảo tính nhất quán ở quy mô lớn. | Rất thực tiễn, cung cấp công cụ và kỹ thuật cụ thể (MoSCoW, Impact Analysis, RTM) giúp BA thực thi ngay. |
| **(c) Điểm yếu** | Không chỉ rõ "làm như thế nào" ở cấp thao tác hàng ngày; dễ gây nặng nề thủ tục nếu áp dụng máy móc cho team nhỏ. | Không phải khung đánh giá trưởng thành quy trình cấp tổ chức; thiếu tiêu chuẩn chứng nhận quy trình công ty. |

- **Lựa chọn cho dự án TMS (vai trò RE Lead):**
  - Tôi sẽ **kết hợp cả hai framework** vì chúng bổ trợ trực tiếp cho nhau: dùng **CMMI** để thiết lập **khung quản trị và kỷ luật quy trình** cho cả team 12 người (quy định single source of truth trên Jira/GitHub, chốt baseline theo Phase, quy trình CCB cho Change Request), và dùng **BABOK** để hướng dẫn **3 BA thực thi tác vụ hàng ngày** (kỹ thuật ưu tiên MoSCoW/Kano, xây dựng ma trận traceability, phân tích tác động thay đổi).

---

### Câu 12. Thiết lập Traceability `NEED → FEAT → UC → SUPL` trong **Jira**

- **(a) Cấu trúc Issue Types & Custom Fields:**
  - `NEED` → Issue Type **Epic** (kèm custom field `NEED ID`).
  - `FEAT` → Issue Type **Story** + label `feature` (kèm custom field `FEAT ID`, `Kano Category`).
  - `UC` → Issue Type **Story** + label `use-case` (kèm `FEAT ID`, `MoSCoW Priority`, `Acceptance Criteria`).
  - `SUPL` → Issue Type **Task** + label `non-functional` (kèm `FEAT ID`, `FURPS+ Type`).
- **(b) Cách liên kết giữa các mức:**
  1. `NEED → FEAT`: Gán `Epic Link` (hoặc `Parent`) của các FEAT Story trỏ về NEED Epic.
  2. `FEAT → UC`: Điền `FEAT ID` trên UC Story **và** tạo Issue Link kiểu **`relates to`** giữa UC và FEAT cha (đồng thời gán `Epic Link` về NEED tương ứng).
  3. `UC/FEAT → SUPL`: Tạo Issue Link **`relates to`** từ Task SUPL đến các Story UC và FEAT chịu ràng buộc.
  4. `UC → Code / Test Case`: Gắn mã issue (`TMS-7`) vào commit/PR và dùng plugin Xray liên kết **`is tested by`** tới Test Case.
- **(c) Cách tự động phát hiện GAP (UC không liên kết FEAT):**
  - Chạy JQL:
    ```jql
    project = TMS AND issuetype = Story AND (labels IS EMPTY OR labels != feature) AND "FEAT ID" IS EMPTY
    ```
  - Lưu thành Filter `GAP — Orphan UCs` và bật **Filter Subscription** tự động gửi email cho RE Lead mỗi sáng thứ Hai.
- **(d) Cách báo cáo Traceability cho Stakeholder:**
  - Dùng gadget **Two Dimensional Filter Statistics** trên Jira Dashboard (Hàng: `FEAT ID`, Cột: `Status`) để PO/Ban Giám hiệu thấy ngay tiến độ từng FEAT và số lượng UC thuộc mỗi FEAT. Nếu cần ma trận chi tiết toàn phần (NEED → FEAT → UC → Test), xuất báo cáo từ plugin **EazyBI** hoặc export CSV từ JQL Filter.

---

### Câu 13. Thiết kế Jira Workflow cho vòng đời yêu cầu (6 trạng thái)

#### Sơ đồ Workflow
```mermaid
flowchart LR
    P["1. Proposed"] -->|T1: Bắt đầu phân tích| A["2. In Analysis"]
    A -->|T2: Hoàn tất đặc tả| S["3. Specified"]
    S -->|T3: Bắt đầu code| D["4. In Development"]
    D -->|T4: Chuyển kiểm thử| R["5. In Review"]
    R -->|T5: Nghiệm thu đạt| DN["6. Done"]
    R -.->|T6: Phát hiện bug| D
```

#### Định nghĩa chi tiết từng Transition

| Transition | (a) Ai được phép (Condition) | (b) Validator (Điều kiện bắt buộc) | (c) Post Function (Hành động tự động) |
|---|---|---|---|
| **T1:** `Proposed → In Analysis` | BA, RE Lead, PO | Field `NEED ID` không được để trống. | Tự động gán `Assignee` là BA thực hiện chuyển trạng thái; gửi notification cho RE Lead. |
| **T2:** `In Analysis → Specified` | Nhóm `ba-team`, RE Lead | Các field `FEAT ID`, `MoSCoW Priority`, `Acceptance Criteria` không được để trống. | Tự động ghi nhận ngày `Specified Date`; gắn label `ready-for-dev`; thông báo cho Tech Lead. |
| **T3:** `Specified → In Development` | Developer, Tech Lead | `Assignee` phải thuộc nhóm `dev-team` và issue đã được đưa vào Sprint hiện tại. | Tự động gỡ label `ready-for-dev`, thêm label `in-progress`; ghi `Dev Start Date`. |
| **T4:** `In Development → In Review` | Developer | Phải có ít nhất 1 Pull Request liên kết (hoặc trường `PR Link` không trống) và trường `Staging Version` đã điền. | Tự động gán `Reviewer/QA` từ nhóm `qa-team`; gửi thông báo Slack/Email cho QA. |
| **T5:** `In Review → Done` | QA Lead, PO | Không còn Bug con (`is caused by`) ở trạng thái chưa đóng; tất cả checklist AC đã verified. | Tự động đặt `Resolution = Done`, ghi `Resolution Date`, gửi cập nhật tiến độ vào báo cáo Sprint. |
| **T6:** `In Review → In Development` | QA, Reviewer | Bắt buộc nhập `Comment` mô tả lỗi / lý do trả về. | Tự động trả `Assignee` về Developer thực hiện ban đầu; gắn label `rework`. |

---

### Câu 14. Viết 3 JQL Queries cho dự án TMS

```jql
-- a) UC (Story) đã được đặc tả (Specified) nhưng quá 10 ngày chưa chuyển sang Development
project = TMS AND issuetype = Story AND (labels IS EMPTY OR labels != feature) AND status = "Specified" AND statusCategoryChangedDate <= -10d

-- b) SUPL (Task) có FURPS+ Type chưa được điền
project = TMS AND issuetype = Task AND labels = non-functional AND "FURPS+ Type" IS EMPTY

-- c) FEAT (Story với label feature) không có UC con nào liên kết qua issue link "relates to"
project = TMS AND issuetype = Story AND labels = feature AND issueLinkType != "relates to"
```
*(Ghi chú cho câu c: Trong Jira Cloud mặc định không có toán tử `issueLinks IS EMPTY`, nhưng kết hợp `issueLinkType != "relates to"` hoặc dùng JQL nâng cao của ScriptRunner `NOT issueFunction in hasLinks("relates to")` sẽ lọc chính xác các FEAT chưa có liên kết UC nào).*

---

### Câu 15. Đề xuất chuyển đổi từ Excel sang công cụ RM chuyên dụng (Công ty 30 người, 200 yêu cầu)

*(Độ dài: ~360 từ)*

**Đề xuất chuyển đổi hệ thống Quản lý Yêu cầu từ Excel sang công cụ chuyên dụng**

**1. Phân tích vấn đề hiện tại với Excel**
Với quy mô 30 nhân sự và 200 yêu cầu, Excel đã vượt xa ngưỡng hiệu quả khuyến nghị (≤ 30 yêu cầu, ≤ 5 người) và đang tạo ra 4 rủi ro lớn cho công ty: (i) **xung đột phiên bản** khi nhiều BA, Dev, QA cùng chỉnh sửa, khó xác định đâu là "nguồn sự thật duy nhất"; (ii) **đứt gãy truy vết (traceability)** vì không thể liên kết tự động yêu cầu với mã nguồn Git, Pull Request và test case; (iii) **thiếu tự động hóa và kiểm soát quy trình**, mọi cập nhật trạng thái và báo cáo tiến độ đều thủ công, dễ lỗi thời; và (iv) **không có audit trail chống gian lận** để biết ai đã sửa yêu cầu nào, khi nào và vì sao.

**2. Đề xuất 2 phương án công cụ**
- **Phương án 1: Jira Cloud (Standard) + tích hợp Git**
  - *Ưu điểm:* Workflow Engine mạnh mẽ (Conditions, Validators, Post Functions), Custom Fields đầy đủ cho thuộc tính RE, Issue Links + JQL phát hiện GAP bán tự động, Dashboard & báo cáo định kỳ xuất sắc cho quản lý.
  - *Nhược điểm:* Chi phí khoảng \$8.15/user/tháng (~\$245/tháng cho 30 người); đòi hỏi thời gian cấu hình ban đầu và đào tạo nhẹ.
- **Phương án 2: Azure DevOps (Basic Plan)**
  - *Ưu điểm:* Nền tảng ALM toàn diện từ Boards (RM) đến Repos, Pipelines và Test Plans; tích hợp CI/CD và traceability tự động cực sâu; chi phí thấp hơn (\$6/user/tháng, miễn phí 5 user đầu ≈ \$150/tháng).
  - *Nhược điểm:* Đường cong học tập cao và phát huy hiệu quả nhất khi tổ chức dùng hệ sinh thái Microsoft (.NET/Azure).

**3. Khuyến nghị cuối cùng và lộ trình triển khai (3 bước)**
Tôi khuyến nghị chọn **Jira Cloud (Standard)** vì tính linh hoạt cao với mọi ngăn xếp công nghệ, hệ sinh thái plugin phong phú và khả năng báo cáo trực quan phù hợp nhất cho quy mô 30 người, 200 yêu cầu.

Lộ trình triển khai 3 bước trong 4 tuần:
1. **Bước 1 — Thiết kế & Cấu hình (Tuần 1):** Tạo dự án mẫu, ánh xạ tháp yêu cầu (Epic/Story/Task), thiết lập Custom Fields, Workflow RE Lifecycle và tích hợp Git.
2. **Bước 2 — Di chuyển dữ liệu & Chạy thử (Tuần 2–3):** Import 200 yêu cầu từ Excel qua CSV, thiết lập Issue Links và chạy thí điểm trên 1 nhóm dự án (5–7 người) để tinh chỉnh quy trình.
3. **Bước 3 — Đào tạo & Áp dụng toàn công ty (Tuần 4):** Tổ chức workshop 2 giờ cho BA/Dev/QA, ngừng cập nhật file Excel cũ (chỉ lưu làm bản archive) và kích hoạt Dashboard/Filter Subscription báo cáo hàng tuần.


---

# Mục 5.7 — Case Study: Dự án TMS — Thiết lập Hệ thống Quản lý Yêu cầu

## CS-5.1. Chọn công cụ và thiết lập cấu trúc

### a) Lựa chọn công cụ & Lý do
- **Công cụ được chọn:** **Jira Cloud (Standard)** tích hợp với **GitHub** cho quản lý mã nguồn.
- **Lý do lựa chọn (dựa trên tiêu chí Section 5.2):**
  1. *Quy mô & Mô hình:* TMS có 12 người, 3 NEED, 8 FEAT, 25 UC, 15 SUPL (tổng 51 yêu cầu ban đầu và tiếp tục mở rộng trong 12 tháng), vận hành theo **Hybrid** nên cần cả lập kế hoạch theo Phase/Release và theo dõi Sprint.
  2. *Workflow & Custom Fields:* Jira hỗ trợ Custom Fields chuẩn hóa (`NEED ID`, `FEAT ID`, `Kano`, `MoSCoW`, `FURPS+`, `Stakeholder`) và Workflow có Validators ngăn yêu cầu chưa đặc tả kỹ lọt sang Dev.
  3. *Traceability & Báo cáo:* Issue Links + JQL giúp kiểm tra GAP tức thì; Dashboard & Filter Subscription giúp PO (Trưởng phòng Đào tạo) và Ban Giám hiệu nắm tiến độ mà không cần hỏi BA hàng ngày.
  4. *Chi phí hợp lý:* ~\$98/tháng cho 12 người (Standard), thấp hơn nhiều so với chi phí phát sinh do sai sót yêu cầu.

### b) Thiết lập cấu trúc trên Jira
1. **Issue Types (Mapping tháp yêu cầu):**
   - `NEED` → **Epic**
   - `FEAT` → **Story** (label `feature`)
   - `UC` → **Story** (label `use-case`)
   - `SUPL` → **Task** (label `non-functional`)
   - `CR` → Custom Issue Type **Change Request**
2. **Custom Fields:** `NEED ID`, `FEAT ID`, `Kano Category`, `MoSCoW Priority`, `Stakeholder` (multi-select), `FURPS+ Type`, `Acceptance Criteria`.
3. **Board (6 cột):** `Proposed/Backlog` → `In Analysis` → `Specified` → `In Development` → `In Review` → `Done`.

---

## CS-5.2. Nhập toàn bộ yêu cầu vào công cụ (3 NEED, 8 FEAT, 10 UC, 5 SUPL)

### a) 3 NEED (Epic)
| Key | NEED ID | Tên Epic | Mục tiêu nghiệp vụ | MoSCoW | Stakeholder |
|---|---|---|---|---|---|
| `TMS-1` | `NEED-01` | Tự động hóa đăng ký môn học | Giảm thời gian đăng ký từ 5 ngày xuống < 1 ngày, sai sót < 0.1%. | Must-have | Sinh viên, Phòng Đào tạo |
| `TMS-2` | `NEED-02` | Minh bạch thông tin đào tạo | Tra cứu CTDT, lịch học, điểm số và tiến độ tốt nghiệp theo thời gian thực. | Must-have | Sinh viên, Giảng viên, Phụ huynh |
| `TMS-3` | `NEED-03` | Cảnh báo học vụ sớm | Phát hiện sớm sinh viên có nguy cơ rớt môn/cảnh báo học vụ để hỗ trợ kịp thời. | Should-have | Cố vấn học tập, Ban Giám hiệu |

### b) 8 FEAT (Story, label `feature`)
| Key | FEAT ID | Tên FEAT | Epic Link | Kano | MoSCoW | Stakeholder |
|---|---|---|---|---|---|---|
| `TMS-4` | `FEAT-01` | Đăng ký môn học trực tuyến | `NEED-01` | Performance | Must-have | Sinh viên, Phòng Đào tạo |
| `TMS-5` | `FEAT-02` | Xếp thời khóa biểu tự động | `NEED-01` | Performance | Must-have | Phòng Đào tạo, Giảng viên |
| `TMS-6` | `FEAT-03` | Quản lý danh mục môn học & học phần | `NEED-01` | Basic | Must-have | Phòng Đào tạo |
| `TMS-7` | `FEAT-04` | Đăng nhập & Phân quyền SSO | `NEED-01` | Basic | Must-have | Tất cả người dùng |
| `TMS-8` | `FEAT-05` | Tra cứu chương trình đào tạo & tín chỉ | `NEED-02` | Basic | Should-have | Sinh viên, Giảng viên |
| `TMS-9` | `FEAT-06` | Quản lý và công bố điểm số trực tuyến | `NEED-02` | Basic | Must-have | Giảng viên, Sinh viên |
| `TMS-10` | `FEAT-07` | Hệ thống cảnh báo học vụ tự động | `NEED-03` | Delighter | Should-have | Cố vấn học tập, Sinh viên |
| `TMS-11` | `FEAT-08` | Dashboard thống kê & báo cáo đào tạo | `NEED-03` | Performance | Could-have | Ban Giám hiệu, Phòng Đào tạo |

### c) 10 UC quan trọng nhất (Story, label `use-case`)
| Key | UC ID | Tên UC | FEAT ID | MoSCoW | Stakeholder | Acceptance Criteria (Tóm tắt) | Status |
|---|---|---|---|---|---|---|---|
| `TMS-12` | `UC-DK-01` | Sinh viên đăng ký môn học | `FEAT-01` | Must-have | Sinh viên | Kiểm tra tiên quyết, sĩ số, trùng lịch; gửi email < 5 phút. | In Development |
| `TMS-13` | `UC-DK-02` | Sinh viên hủy đăng ký môn học | `FEAT-01` | Must-have | Sinh viên | Chỉ hủy trong hạn; cộng trả sĩ số ngay lập tức. | Specified |
| `TMS-14` | `UC-DK-03` | Tham gia danh sách chờ (Waitlist) | `FEAT-01` | Should-have | Sinh viên | Tự động ghi nhận thứ tự chờ và thông báo khi có chỗ trống. | In Analysis |
| `TMS-15` | `UC-TKB-01` | Tự động xếp lịch học không xung đột | `FEAT-02` | Must-have | Phòng Đào tạo | Không trùng phòng, giảng viên, lớp sinh viên; xuất lịch PDF/ICS. | Specified |
| `TMS-16` | `UC-DM-01` | Mở lớp học phần cho học kỳ mới | `FEAT-03` | Must-have | Phòng Đào tạo | Nhập mã môn, sĩ số tối đa, giảng viên, phòng học hợp lệ. | Done |
| `TMS-17` | `UC-AUTH-01` | Đăng nhập SSO bằng email ICTU | `FEAT-04` | Must-have | Tất cả | Xác thực OAuth2/SSO; phân quyền đúng vai trò SV/GV/PĐT. | Done |
| `TMS-18` | `UC-CTDT-01` | Tra cứu khung CTDT & tín chỉ tích lũy | `FEAT-05` | Should-have | Sinh viên | Hiển thị môn đã đạt/chưa đạt, tổng tín chỉ và GPA chính xác. | In Analysis |
| `TMS-19` | `UC-DIEM-01` | Giảng viên nhập & khóa điểm học phần | `FEAT-06` | Must-have | Giảng viên | Import Excel hợp lệ; khóa điểm có log audit; SV xem ngay sau duyệt. | Specified |
| `TMS-20` | `UC-CB-01` | Tự động quét & gửi cảnh báo GPA thấp | `FEAT-07` | Should-have | Cố vấn học tập | Cuối kỳ tự động lọc SV GPA < 2.0 gửi email cho SV và CVHT. | Backlog |
| `TMS-21` | `UC-BC-01` | Xem báo cáo tỉ lệ đăng ký & kết quả học kỳ | `FEAT-08` | Could-have | Ban Giám hiệu | Biểu đồ theo khoa/ngành; xuất báo cáo Excel/PDF trong ≤ 5s. | Backlog |

### d) 5 SUPL (Task, label `non-functional`)
| Key | SUPL ID | Mô tả yêu cầu | FURPS+ | FEAT / UC liên quan | MoSCoW | Acceptance Criteria |
|---|---|---|---|---|---|---|
| `TMS-22` | `SUPL-P-01` | Phản hồi ≤ 2 giây với 5.000 CCU giờ cao điểm đăng ký | `P` | `FEAT-01`, `UC-DK-01` | Must-have | JMeter 5.000 CCU: avg ≤ 2s, p95 ≤ 3s. |
| `TMS-23` | `SUPL-R-01` | Độ sẵn sàng (Uptime) ≥ 99.9% trong suốt đợt đăng ký | `R` | `FEAT-01`, `UC-DK-01`, `UC-DK-02` | Must-have | Downtime tối đa < 10 phút/tuần đăng ký; có auto-failover. |
| `TMS-24` | `SUPL-F-01` | Bảo mật: Mã hóa TLS 1.3 & phân quyền RBAC nghiêm ngặt | `F` | `FEAT-04`, `FEAT-06`, `UC-AUTH-01`, `UC-DIEM-01` | Must-have | Pass OWASP ZAP scan không có lỗ hổng High/Critical. |
| `TMS-25` | `SUPL-U-01` | Khả năng sử dụng: Giao diện responsive hỗ trợ mobile | `U` | `FEAT-01`, `FEAT-05`, `UC-DK-01`, `UC-CTDT-01` | Should-have | Hiển thị chuẩn trên màn hình 360px–1920px; SV hoàn tất đăng ký ≤ 3 thao tác. |
| `TMS-26` | `SUPL-S-01` | Khả năng bảo trì: Ghi Audit Log mọi thao tác sửa điểm | `S` | `FEAT-06`, `UC-DIEM-01` | Must-have | Lưu đầy đủ user, timestamp, giá trị cũ → mới; lưu trữ tối thiểu 5 năm. |

---

## CS-5.3. Thiết lập Traceability & Kiểm tra GAP

### a–b) Sơ đồ liên kết Traceability
- **10/10 UC** đã gắn `Epic Link` (NEED), custom field `FEAT ID` và Issue Link `relates to` tới đúng FEAT cha (`TMS-4` → `TMS-11`).
- **5/5 SUPL** (`TMS-22` → `TMS-26`) đã gắn `FURPS+ Type` và Issue Link `relates to` tới đầy đủ các FEAT và UC liên quan như bảng trên.

### c–d) Kiểm tra GAP bằng JQL & Kết quả

```jql
-- Kiểm tra 1: Có UC nào chưa liên kết FEAT không?
project = TMS AND issuetype = Story AND labels = use-case AND ("FEAT ID" IS EMPTY OR issueLinkType != "relates to")

-- Kiểm tra 2: Có SUPL nào chưa liên kết UC không?
project = TMS AND issuetype = Task AND labels = non-functional AND issueLinkType != "relates to"
```

- **Kết quả kiểm tra:**
  - Truy vấn 1 trả về **0 issues** → 10/10 UC đều đã liên kết hợp lệ với FEAT cha.
  - Truy vấn 2 trả về **0 issues** → 5/5 SUPL đều đã liên kết với ít nhất 1 UC và 1 FEAT.
  - **Phát hiện GAP bổ sung:** Nếu kiểm tra ở mức độ phủ toàn diện (`SUPL` cho `FEAT-07`, `FEAT-08`), nhận thấy hiện chưa có SUPL về bảo vệ dữ liệu cá nhân (Privacy) cho dữ liệu cảnh báo học vụ → RE Lead ghi chú bổ sung ở Phase 3.

---

## CS-5.4. Thiết lập Dashboard và Báo cáo

### a) Dashboard “TMS — Executive & RE Dashboard”
1. **Bar Chart / Filter Statistics — Số UC theo Trạng thái:** Done (2), In Development (1), Specified (3), In Analysis (2), Backlog (2).
2. **Two Dimensional Filter — Số UC theo FEAT × Status:** Hàng = `FEAT-01..08`, Cột = 6 trạng thái vòng đời.
3. **Pie Chart — Tỉ lệ MoSCoW:** Must-have: 60% (6 UC), Should-have: 30% (3 UC), Could-have: 10% (1 UC).

### b) Filter & Subscription hàng tuần cho PO
- **Filter:** `TMS — PO Weekly Status`
  ```jql
  project = TMS AND issuetype = Story AND labels = use-case ORDER BY "MoSCoW Priority" ASC, status ASC
  ```
- **Subscription:** Gửi email tự động cho **PO (Trưởng phòng Đào tạo)** vào **08:00 sáng thứ Hai hàng tuần**.

### c) Mô tả những gì PO thấy và cách đánh giá sức khỏe dự án
- **PO sẽ thấy:** Tổng số UC đang ở từng trạng thái, tiến độ hoàn thành theo từng FEAT (đặc biệt nhóm `FEAT-01..04` thuộc Phase 1 MVP), và danh sách các UC `Must-have` đang chậm tiến độ.
- **Cách nhận biết dự án đi đúng hướng hay có vấn đề:**
  - *Đi đúng hướng:* Các UC `Must-have` dịch chuyển đều đặn sang `In Review` và `Done` mỗi sprint; không có UC nào tồn đọng quá 2 tuần ở `In Analysis` hoặc `Specified`; số lượng `blocked` bằng 0.
  - *Có vấn đề:* Tồn đọng lớn ở `In Analysis` (BA quá tải hoặc stakeholder chậm chốt nghiệp vụ), tồn đọng ở `In Review` (QA thiếu nhân lực hoặc nhiều bug), hoặc tỷ lệ hoàn thành `FEAT-01` (MVP) dưới kế hoạch trong khi nhóm lại đang làm UC `Could-have`.

---

## CS-5.5. Ứng dụng AI và Tự động hóa

### a) Thiết lập 1 Jira Automation Rule
- **Rule Name:** `Auto-move UC to In Review when PR Merged`
- **Trigger:** `Pull Request Merged` (từ GitHub for Jira).
- **Condition:** Issue Type là `Story` và Status hiện tại là `In Development`.
- **Action:**
  1. Transition issue sang **`In Review`**.
  2. Add Comment: `"PR đã được merge thành công. Chuyển sang In Review để QA kiểm thử theo Acceptance Criteria."`
  3. Send Notification cho QA Lead.

### b) Sinh Acceptance Criteria bằng LLM cho 1 UC mới & Đánh giá
- **UC mới đề xuất:** `UC-CB-02: Sinh viên đặt lịch hẹn tư vấn với Cố vấn học tập (CVHT)` (thuộc `FEAT-07`).
  - *User Story:* **Là một** sinh viên nhận cảnh báo học vụ, **tôi muốn** chọn khung giờ trống và đặt lịch hẹn tư vấn trực tiếp/online với Cố vấn học tập, **để** được hướng dẫn lập kế hoạch cải thiện kết quả học tập.
- **AC do LLM sinh ra:**
  - [ ] **AC1:** Given sinh viên đang xem lịch làm việc của CVHT, When sinh viên chọn một khung giờ còn trống và nhấn "Đặt lịch", Then hệ thống lưu lịch hẹn, đánh dấu khung giờ đó là "Đã đặt" và gửi email + thông báo in-app cho cả sinh viên và CVHT.
  - [ ] **AC2:** Given khung giờ đã có sinh viên khác đặt trước đó, When sinh viên nhấn "Đặt lịch", Then hệ thống thông báo khung giờ không còn khả dụng và tự động làm mới danh sách giờ trống.
  - [ ] **AC3:** Given lịch hẹn sắp diễn ra trong 24 giờ tới, When đến thời điểm nhắc lịch, Then hệ thống tự động gửi thông báo nhắc nhở cho cả hai bên.
  - [ ] **AC4:** Given sinh viên muốn hủy lịch hẹn trước thời gian hẹn ít nhất 4 giờ, When sinh viên nhấn "Hủy lịch", Then hệ thống hủy hẹn, mở lại khung giờ trống cho người khác và thông báo cho CVHT.
- **Đánh giá:** AC rất sát nghiệp vụ, đúng chuẩn Given-When-Then, kiểm thử được và có xử lý xung đột lịch (AC2) lẫn điều kiện hủy (AC4). BA chỉ cần bổ sung thêm giới hạn số lịch hẹn tối đa/tuần để tránh sinh viên spam đặt lịch.

### c) Phân loại tự động 5 SUPL mới theo FURPS+ và so sánh với phân loại thủ công

| STT | Mô tả SUPL mới (tự tạo) | AI phân loại | Thủ công phân loại | So sánh / Nhận xét |
|---:|---|---|---|---|
| 1 | Hệ thống sao lưu cơ sở dữ liệu tự động hàng ngày lúc 02:00 sáng và phục hồi (RTO) trong ≤ 30 phút. | `R` (Reliability) | `R` (Reliability) | **Khớp** — backup & recovery thuộc độ tin cậy. |
| 2 | Thời gian xuất bảng điểm PDF cho 1 lớp 100 sinh viên không vượt quá 3 giây. | `P` (Performance) | `P` (Performance) | **Khớp** — yêu cầu về tốc độ phản hồi. |
| 3 | Giao diện phải hỗ trợ chuyển đổi ngôn ngữ Tiếng Việt / Tiếng Anh và đạt chuẩn truy cập WCAG 2.1 AA. | `U` (Usability) | `U` (Usability) | **Khớp** — khả năng sử dụng & tiếp cận. |
| 4 | Hệ thống phải tích hợp đồng bộ dữ liệu thu học phí với Cổng thanh toán ngân hàng qua chuẩn REST API JSON. | `Interface (+)` | `Interface (+)` | **Khớp** — giao tiếp hệ thống ngoài thuộc nhóm `+` (Interface). |
| 5 | Mã nguồn backend phải viết bằng Java Spring Boot 3 và chạy trên Docker Container theo chuẩn hạ tầng ICTU. | `Supportability (S)` | `Implementation (+)` | **Lệch** — AI nhầm sang `Supportability`, thực tế quy định ngôn ngữ/framework là ràng buộc triển khai (**Implementation constraint** trong nhóm `+`). |

*Kết luận:* AI đạt độ chính xác **4/5 (80%)**, làm rất tốt các nhóm FURPS cơ bản nhưng đôi khi nhầm ranh giới giữa nhóm `S` và các ràng buộc `+` (Design/Implementation), nên vẫn cần BA review.

### d) Báo cáo ngắn (200–300 từ): Bài học rút ra khi dùng AI trong Quản lý Yêu cầu

*(Độ dài: ~255 từ)*

**Bài học rút ra khi ứng dụng AI trong Quản lý Yêu cầu**

Qua quá trình thực hành ứng dụng AI (Atlassian Intelligence, GitHub Copilot và LLM API) vào dự án TMS, có thể rút ra ba bài học cốt lõi về tiềm năng, giới hạn và nguyên tắc cẩn trọng.

Về **tiềm năng**, AI mang lại bước nhảy vọt về năng suất cho các tác vụ vận hành lặp đi lặp lại trong quản lý yêu cầu: sinh nhanh bản nháp Acceptance Criteria theo chuẩn Given-When-Then, tóm tắt các chuỗi bình luận dài thành quyết định rõ ràng, phân loại nhãn FURPS+/priority sơ bộ và chuyển đổi câu hỏi ngôn ngữ tự nhiên thành JQL. Nhờ đó, BA có thêm thời gian tập trung vào phân tích nghiệp vụ sâu và giao tiếp với stakeholder.

Về **giới hạn**, AI thiếu ngữ cảnh tổ chức ẩn (như quy chế đào tạo đặc thù của từng trường đại học), dễ đưa ra các con số giả định (hallucination) hoặc phân loại sai các trường hợp ranh giới (ví dụ nhầm giữa ràng buộc Implementation và Supportability). Ngoài ra, AI không chịu trách nhiệm pháp lý hay cam kết nghiệp vụ với khách hàng.

Do đó, **những điều cần cẩn trọng** khi triển khai là: (1) luôn giữ nguyên tắc **Cấp độ 2 (AI-Assisted — Human-in-the-loop)**, tuyệt đối không để AI tự động phê duyệt hay đóng yêu cầu mà không có BA/PO kiểm duyệt; (2) xây dựng prompt có cấu trúc rõ ràng (như khung RICE) kèm ngữ cảnh dự án; và (3) bảo mật dữ liệu yêu cầu nhạy cảm, không gửi thông tin bí mật lên các mô hình công cộng không có cam kết quyền riêng tư.


---

# Mục 5.8 — Bài tập thực hành

---

## Bài 1: Thiết lập hệ thống RM cho FoodGo trên GitHub

Toàn bộ mã nguồn cấu hình của repository `foodgo-requirements` đã được triển khai tại thư mục `d:\Thực Hàng\foodgo-requirements\`:

- **a) Repository & README:** `foodgo-requirements/README.md` mô tả đầy đủ cấu trúc RM, phân cấp yêu cầu, Kanban 5 cột và các rule tự động hóa.
- **b) 3 Issue Templates:**
  - `.github/ISSUE_TEMPLATE/feature-request.md`
  - `.github/ISSUE_TEMPLATE/user-story.md`
  - `.github/ISSUE_TEMPLATE/bug-report.md`
- **c) Bộ Labels đầy đủ:**
  - *Loại:* `feature`, `use-case`, `non-functional`, `bug`
  - *NEED:* `NEED-01` (Đặt món nhanh chóng), `NEED-02` (Giao hàng minh bạch & đúng giờ)
  - *Ưu tiên:* `P0-Critical`, `P1-High`, `P2-Medium`, `P3-Low`
  - *Trạng thái:* `needs-analysis`, `ready-for-dev`, `in-progress`, `blocked`
  - *FURPS+:* `FURPS-F`, `FURPS-U`, `FURPS-R`, `FURPS-P`, `FURPS-S`
- **d) 14 Issues (vượt yêu cầu tối thiểu 12 Issues: 2 NEED, 4 FEAT, 5 UC, 3 SUPL):**

| # | Loại | Mã | Tên Issue | Liên kết Traceability | Labels chính |
|---:|---|---|---|---|---|
| #1 | NEED | `NEED-01` | Đặt món ăn trực tuyến nhanh chóng (< 60 giây) | Epic gốc | `feature`, `NEED-01`, `P0-Critical` |
| #2 | NEED | `NEED-02` | Giao hàng minh bạch và đúng giờ | Epic gốc | `feature`, `NEED-02`, `P0-Critical` |
| #3 | FEAT | `FEAT-01` | Tìm kiếm nhà hàng & đặt món vào giỏ hàng | NEED-01 → Task list: `#7`, `#8` | `feature`, `NEED-01`, `P0-Critical` |
| #4 | FEAT | `FEAT-02` | Thanh toán trực tuyến đa phương thức | NEED-01 → Task list: `#9` | `feature`, `NEED-01`, `P0-Critical` |
| #5 | FEAT | `FEAT-03` | Theo dõi vị trí tài xế theo thời gian thực | NEED-02 → Task list: `#10` | `feature`, `NEED-02`, `P1-High` |
| #6 | FEAT | `FEAT-04` | Đánh giá nhà hàng & tài xế sau giao hàng | NEED-02 → Task list: `#11` | `feature`, `NEED-02`, `P2-Medium` |
| #7 | UC | `UC-ORD-01` | Khách hàng tìm kiếm món ăn theo vị trí & bộ lọc | `FEAT ID: FEAT-01` | `use-case`, `NEED-01`, `P0-Critical` |
| #8 | UC | `UC-ORD-02` | Khách hàng thêm món vào giỏ và xác nhận đơn | `FEAT ID: FEAT-01` | `use-case`, `NEED-01`, `P0-Critical` |
| #9 | UC | `UC-PAY-01` | Khách hàng thanh toán đơn qua ví MoMo / VNPay | `FEAT ID: FEAT-02` | `use-case`, `NEED-01`, `P0-Critical` |
| #10 | UC | `UC-TRK-01` | Khách hàng xem vị trí tài xế trên bản đồ GPS | `FEAT ID: FEAT-03` | `use-case`, `NEED-02`, `P1-High` |
| #11 | UC | `UC-REV-01` | Khách hàng chấm sao & bình luận đơn hàng | `FEAT ID: FEAT-04` | `use-case`, `NEED-02`, `P2-Medium` |
| #12 | SUPL | `SUPL-P-01` | Phản hồi tìm kiếm quán ăn ≤ 1.5s với 3.000 CCU | `FEAT-01`, `#7` | `non-functional`, `FURPS-P`, `P1-High` |
| #13 | SUPL | `SUPL-F-01` | Thanh toán đạt chuẩn mã hóa PCI-DSS & idempotency | `FEAT-02`, `#9` | `non-functional`, `FURPS-F`, `P0-Critical` |
| #14 | SUPL | `SUPL-R-01` | Cập nhật tọa độ GPS tài xế mỗi 5 giây, uptime 99.9% | `FEAT-03`, `#10` | `non-functional`, `FURPS-R`, `P1-High` |

- **e) GitHub Project Kanban (5 cột):** `Backlog` → `In Analysis` → `In Development` → `In Review` → `Done` (thêm toàn bộ 14 issues).
- **f) 2 Built-in Automation rules:**
  1. `Auto-add to project`: `is:issue label:use-case` → cột `Backlog`.
  2. `Item closed`: Issue đóng → cột `Done`.
- **g) GitHub Actions workflow “Check Traceability”:** Đã cài đặt tại `foodgo-requirements/.github/workflows/check-traceability.yml` (chạy 9h sáng thứ Hai hàng tuần phát hiện UC thiếu `FEAT ID`).

---

## Bài 2: Thiết lập hệ thống RM cho FoodGo trên Jira

- **a) Tạo Scrum Project:** Name `FoodGo — Requirement Management`, Key `FG`, Template `Scrum`.
- **b) 5 Custom Fields:** `NEED ID` (Select List), `FEAT ID` (Select List), `Kano` (Basic/Performance/Delighter), `MoSCoW` (Must/Should/Could/Won't), `FURPS+ Type` (F/U/R/P/S/Design/Implementation/Interface).
- **c) Nhập 14 issues như Bài 1:** 2 NEED (`Epic`: `FG-1`, `FG-2`), 4 FEAT (`Story` + label `feature`: `FG-3..6`), 5 UC (`Story` + label `use-case`: `FG-7..11`), 3 SUPL (`Task` + label `non-functional`: `FG-12..14`) điền đầy đủ 5 custom fields.
- **d) Issue Links:**
  - `FG-7, FG-8` (`relates to` → `FG-3`); `FG-9` (`relates to` → `FG-4`); `FG-10` (`relates to` → `FG-5`); `FG-11` (`relates to` → `FG-6`).
  - `FG-12` (`relates to` → `FG-3, FG-7`); `FG-13` (`relates to` → `FG-4, FG-9`); `FG-14` (`relates to` → `FG-5, FG-10`).
- **e) Workflow “RE Lifecycle” (6 trạng thái + 2 Validators):**
  - 6 trạng thái: `Backlog` → `In Analysis` → `Specified` → `In Development` → `In Review` → `Done`.
  - *Validator 1 (`In Analysis → Specified`):* Bắt buộc `FEAT ID`, `MoSCoW` và `Description` (chứa Acceptance Criteria) không rỗng.
  - *Validator 2 (`In Development → In Review`):* Bắt buộc có `Assignee` và liên kết Pull Request/Commit.
- **f) 3 JQL Queries phát hiện GAP:**
  ```jql
  -- 1. UC chưa liên kết FEAT ID
  project = FG AND issuetype = Story AND labels = use-case AND "FEAT ID" IS EMPTY

  -- 2. SUPL chưa phân loại FURPS+ Type
  project = FG AND issuetype = Task AND labels = non-functional AND "FURPS+ Type" IS EMPTY

  -- 3. UC Must-have chưa có người phụ trách (Assignee)
  project = FG AND issuetype = Story AND "MoSCoW" = "Must-have" AND assignee IS EMPTY
  ```
- **g) Dashboard (4 Gadgets):** (1) Two Dimensional Filter (`FEAT ID` × `Status`), (2) Pie Chart theo `MoSCoW`, (3) Filter Results (UC ở trạng thái `In Analysis`), (4) Sprint Burndown Chart.

### h) Báo cáo so sánh trải nghiệm: GitHub (Bài 1) vs Jira (Bài 2)

| Tiêu chí trải nghiệm | GitHub Issues & Projects (Bài 1) | Jira Cloud (Bài 2) |
|---|---|---|
| **Tốc độ & độ dễ thiết lập** | **Dễ và nhanh hơn nhiều** (~20 phút). Chỉ cần tạo repo, đẩy file Markdown template/YAML và kéo thả board. Không cần kiến thức quản trị phức tạp. | **Mất thời gian cấu hình hơn** (~60–90 phút). Phải thiết lập Project, Issue Types, Custom Fields, gắn vào Screens, cấu hình Workflow & Validators. |
| **Quản lý thuộc tính RE** | Hạn chế — phải mô phỏng bằng nhiều Labels dễ rối và dễ gán nhầm 2 mức ưu tiên cùng lúc. | **Vượt trội** — Custom Fields ràng buộc chặt kiểu dữ liệu (dropdown, multi-select), sạch sẽ và nhất quán. |
| **Kiểm soát quy trình (Workflow)** | Kéo thả tự do giữa các cột Kanban, không ngăn được UC chưa phân tích xong đi vào code. | **Rất mạnh** — Validators chặn cứng chuyển trạng thái nếu thiếu `FEAT ID` hoặc Acceptance Criteria. |
| **Traceability & Phát hiện GAP** | Dựa vào Task List + script GitHub Actions (`gh issue list` + regex) — đòi hỏi biết viết script/YAML. | Có sẵn Issue Links đa kiểu và ngôn ngữ truy vấn **JQL** trực quan, dễ lưu thành Filter Subscription gửi email định kỳ. |
| **Tích hợp Code & Chi phí** | **Tích hợp Git tự nhiên nhất**, hoàn toàn **miễn phí** cho cả private repo. | Tích hợp Git tốt qua plugin; **miễn phí cho ≤ 10 user** (đủ cho FoodGo 8 người), nhưng tốn phí \$8.15+/user khi mở rộng > 10 người. |

**Kết luận khuyến nghị cho FoodGo (Startup 8 người, Scrum, ngân sách hạn chế):**
- Nếu team ưu tiên **tốc độ triển khai, ít thao tác hành chính và tích hợp chặt với code**, **GitHub Issues & Projects** dễ thiết lập và phù hợp hơn ở giai đoạn MVP.
- Nếu FoodGo tăng quy mô lên > 15 người hoặc > 100 yêu cầu và cần báo cáo chuyên nghiệp cho nhà đầu tư, **Jira** rõ ràng mạnh hơn hẳn về quản lý yêu cầu (RM) và đáng để đầu tư sớm (tận dụng gói Free ≤ 10 user).

---

## Bài 3: CI/CD + AI Pipeline cho RM

### a) Sơ đồ luồng CI/CD + AI Pipeline

```mermaid
flowchart TD
    subgraph CI_CD["Luồng 1: CI/CD đồng bộ trạng thái RM"]
        A["Developer commit & push code<br/>(mention #issue)"] --> B["GitHub Actions: Chạy Automated Tests"]
        B -->|Pass| C["Comment 'Build passed' vào Issue<br/>+ Cập nhật label/status -> In Review"]
        B -->|Fail| D["Tự động tạo [BUG] Issue<br/>+ Gán Assignee (committer)<br/>+ Thêm label 'bug', 'P1-High'"]
    end

    subgraph AI_Triage["Luồng 2: AI Triage khi có Issue mới"]
        E["Tạo Issue mới (issues: opened)"] --> F["Gọi LLM API / Python Classifier<br/>(ai_issue_triage.py)"]
        F --> G["(a) Phân loại: feature/use-case/bug/non-functional<br/>(b) Gợi ý Priority: P0-P3<br/>(c) Gợi ý Assignee theo lịch sử"]
        G --> H["Tự động gắn Labels + Đăng Comment<br/>gợi ý để BA/Lead duyệt (AI-Assisted)"]
    end
```

### b–c) Triển khai (Implementation)
Toàn bộ mã nguồn chạy thật đã được tạo trong `d:\Thực Hàng\foodgo-requirements\`:
- **GitHub Actions Workflow:** `.github/workflows/ci-cd-ai-rm.yml` (kết hợp cả job `ci-test-and-sync-rm` khi `push` và job `ai-triage-issue` khi `issues: [opened]`, sử dụng `gh` CLI).
- **Script AI Triage (Python):** `scripts/ai_issue_triage.py` — tự động gọi **OpenAI API** nếu có `OPENAI_API_KEY`, hoặc chạy chế độ **mô phỏng AI offline** dựa trên từ khóa và lịch sử phân công `ISSUE_HISTORY` khi không có API key.
- **Unit Tests cho CI:** `tests/test_ai_triage.py` (3 test cases — đã chạy `python -m unittest` **PASS 3/3**).

### d) Kết quả chạy Demo thực tế với 3 Issue mẫu (`scripts/sample_issues.json`)

Kết quả thực thi lệnh `python scripts/ai_issue_triage.py --demo-file scripts/sample_issues.json`:

| Issue ID | Tiêu đề mẫu | Loại (Type) | Độ ưu tiên (Priority) | Assignee gợi ý | Lý do AI giải thích |
|---|---|---|---|---|---|
| `ISSUE-101` | `[BUG] Lỗi trừ tiền hai lần khi thanh toán ví MoMo lúc mạng chập chờn` | `bug` | `P0-Critical` | `@dev-payment-an` | Phát hiện lỗi crash/trừ tiền ở luồng thanh toán ví MoMo. |
| `ISSUE-102` | `[UC] UC-TRACK-01: Khách hàng theo dõi vị trí tài xế trên bản đồ GPS thời gian thực` | `use-case` | `P1-High` | `@dev-tracking-binh` | Dạng User Story về theo dõi GPS tài xế giao hàng. |
| `ISSUE-103` | `[SUPL] SUPL-P-01: Thời gian phản hồi tìm kiếm quán ăn <= 1.5 giây với 3.000 CCU` | `non-functional` | `P1-High` | `@qa-perf-dung` | Yêu cầu phi chức năng về hiệu năng tải cao (CCU/giây). |

---

## Bài 4 (Bài tập cá nhân): Phản biện và Tự đánh giá

### a) Phản biện quan điểm của CTO (250–350 từ)

*(Độ dài: ~315 từ)*

Quan điểm “code chạy là quan trọng nhất” hoàn toàn đúng về mục tiêu cuối cùng, nhưng lại bỏ qua một thực tế cốt lõi của kỹ nghệ yêu cầu: **code chạy đúng kỹ thuật nhưng sai yêu cầu hoặc thiếu kiểm soát thay đổi mới là nguyên nhân gây lãng phí lớn nhất**. Với một công ty phần mềm **30 người** (thường quản lý từ 150–300+ yêu cầu song song), GitHub Issues thuần túy đã vượt quá ngưỡng hiệu quả tối ưu (< 50 yêu cầu, 5–15 người) và bắt đầu tạo ra những “chi phí ẩn” đắt hơn nhiều so với tiền bản quyền Jira.

Thứ nhất, **Workflow có Validator không phải là “nice-to-have” mà là hàng rào chống làm lại (rework)**. Trên GitHub Issues, bất kỳ ai cũng có thể kéo một yêu cầu mơ hồ, chưa có Acceptance Criteria thẳng sang cột “In Development”. Chỉ cần 2–3 lập trình viên phải code lại một tuần vì hiểu sai yêu cầu, chi phí nhân sự mất đi đã gấp nhiều lần chi phí Jira Standard (~245 USD/tháng cho 30 người).

Thứ hai, **Custom Fields và JQL là nền tảng của Traceability**. Khi số lượng yêu cầu lên hàng trăm, việc mô phỏng mức ưu tiên MoSCoW, mã NEED/FEAT hay phân loại FURPS+ bằng GitHub Labels nhanh chóng trở nên lộn xộn và không thể kiểm tra GAP tự động một cách đáng tin cậy. Khi khách hàng hỏi “Yêu cầu này đã được test chưa?” hoặc khi một thay đổi phát sinh giữa dự án, đội ngũ sẽ mất hàng giờ rà soát thủ công.

Thứ ba, **Dashboard không phải để trang trí mà để quản trị rủi ro**. Ban lãnh đạo và khách hàng không đọc commit hay Pull Request; họ cần biểu đồ Burndown, tỉ lệ hoàn thành theo tính năng và cảnh báo điểm nghẽn theo thời gian thực.

Tóm lại, đầu tư vào Jira (kết hợp tích hợp GitHub cho mã nguồn) không phải là mua thêm thủ tục, mà là mua **tốc độ bền vững, khả năng truy vết và giảm thiểu rủi ro rework** cho đội ngũ 30 người.

---

### b) Bảng 5.10 — Tự đánh giá kỹ năng Chương 5 (Mẫu hoàn chỉnh)

| Kỹ năng | Mức độ (1–5) | Kế hoạch cải thiện |
|---|:---:|---|
| Phân biệt 7 hoạt động RM (Versioning, Baselining, Change Control...) | 4 | Ôn tập thêm kịch bản Change Control thực tế khi kết hợp CCB ở Chương 8. |
| So sánh công cụ RM theo tiêu chí (GitHub, Jira, Trello, Azure DevOps...) | 4 | Trải nghiệm thêm bản dùng thử của Azure DevOps và Linear để có đánh giá thực tế sâu hơn. |
| Thiết lập hệ thống RM trên GitHub (Templates, Labels, Projects, Actions) | 5 | Duy trì áp dụng vào các đồ án môn học tiếp theo. |
| Thiết lập hệ thống RM trên Jira (Custom Fields, Workflow, JQL, Dashboard) | 4 | Thực hành thêm cấu hình Post Functions nâng cao và tích hợp Jira với GitHub trên Jira Cloud. |
| Viết JQL queries để tìm kiếm và phát hiện GAP | 3 | Luyện viết thêm 10 câu JQL phức tạp kết hợp hàm ngày tháng (`startOfWeek()`, `statusCategoryChangedDate`) và `issueLinkType`. |
| Thiết lập traceability NEED → FEAT → UC → SUPL trong công cụ | 4 | Mở rộng thực hành liên kết thêm tầng Test Case (dùng Xray hoặc GitHub Test Report). |
| Tạo Dashboard và báo cáo tự động cho stakeholder | 3 | Thực hành cấu hình Filter Subscription và thiết kế biểu đồ Cumulative Flow Diagram trên Jira Cloud. |
| Tự động hóa RM với CI/CD pipeline (GitHub Actions / Jira Automation) | 4 | Thử nghiệm triển khai thực tế webhook giữa GitHub Actions và Jira REST API. |
| Dùng AI features trong công cụ RM (Atlassian Intelligence, Copilot, LLM API) | 2 | Đăng ký dùng thử Jira Premium / GitHub Copilot và gọi thật OpenAI/Anthropic API trong GitHub Actions (thay vì mô phỏng) trong 2 tuần tới. |
| Prompt engineering cho RM (sinh AC, tóm tắt discussion, phân loại issue) | 4 | Xây dựng thư viện prompt chuẩn theo khung RICE cho các tác vụ BA/RM và đánh giá chéo với nhóm. |
