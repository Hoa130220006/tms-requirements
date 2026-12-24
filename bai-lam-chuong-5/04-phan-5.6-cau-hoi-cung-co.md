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
