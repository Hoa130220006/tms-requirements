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
