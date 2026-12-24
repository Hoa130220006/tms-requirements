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
