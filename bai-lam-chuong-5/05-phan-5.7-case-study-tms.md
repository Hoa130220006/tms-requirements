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
