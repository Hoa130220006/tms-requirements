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
