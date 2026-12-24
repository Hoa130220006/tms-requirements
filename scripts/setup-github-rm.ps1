<#
.SYNOPSIS
    Tự động thiết lập Labels (21), Milestones (3) và Issues mẫu (10: 2 NEED, 3 FEAT, 3 UC, 2 SUPL)
    cho repository tms-requirements qua GitHub REST API (không cần cài gh CLI).
.EXAMPLE
    .\setup-github-rm.ps1 -Owner "your-github-username" -Repo "tms-requirements" -Token "ghp_xxxx"
#>
param(
    [Parameter(Mandatory = $true)][string]$Owner,
    [string]$Repo = "tms-requirements",
    [Parameter(Mandatory = $true)][string]$Token
)

$ErrorActionPreference = "Stop"
$BaseUrl = "https://api.github.com/repos/$Owner/$Repo"
$Headers = @{
    Authorization = "Bearer $Token"
    Accept        = "application/vnd.github+json"
    "X-GitHub-Api-Version" = "2022-11-28"
}

function Invoke-GH {
    param([string]$Method, [string]$Endpoint, [hashtable]$Body)
    $Uri = "$BaseUrl$Endpoint"
    $Json = if ($Body) { $Body | ConvertTo-Json -Depth 10 -Compress } else { $null }
    try {
        if ($Json) {
            return Invoke-RestMethod -Method $Method -Uri $Uri -Headers $Headers -Body ([System.Text.Encoding]::UTF8.GetBytes($Json)) -ContentType "application/json; charset=utf-8"
        } else {
            return Invoke-RestMethod -Method $Method -Uri $Uri -Headers $Headers
        }
    } catch {
        Write-Warning "API $Method $Endpoint lỗi: $($_.Exception.Message)"
        return $null
    }
}

Write-Host "=== 1. Tạo 21 Labels theo Bảng 5.5 ===" -ForegroundColor Cyan
$Labels = @(
    @{ name = "feature";        color = "0E8A16"; description = "FEAT — Tính năng sản phẩm" },
    @{ name = "use-case";       color = "1D76DB"; description = "UC — Ca sử dụng" },
    @{ name = "non-functional"; color = "F9D0C4"; description = "SUPL — Yêu cầu phi chức năng" },
    @{ name = "bug";            color = "D73A4A"; description = "Bug report" },
    @{ name = "change-request"; color = "B60205"; description = "CR — Yêu cầu thay đổi" },
    @{ name = "NEED-01";        color = "0B2E59"; description = "Tự động hóa đăng ký môn" },
    @{ name = "NEED-02";        color = "0B2E59"; description = "Minh bạch thông tin đào tạo" },
    @{ name = "NEED-03";        color = "0B2E59"; description = "Cảnh báo học vụ sớm" },
    @{ name = "P0-Critical";    color = "B60205"; description = "Must-have, blocker" },
    @{ name = "P1-High";        color = "D93F0B"; description = "Must-have (không blocker)" },
    @{ name = "P2-Medium";      color = "FBCA04"; description = "Should-have" },
    @{ name = "P3-Low";         color = "0E8A16"; description = "Could-have / Nice-to-have" },
    @{ name = "needs-analysis"; color = "5319E7"; description = "Cần BA phân tích" },
    @{ name = "ready-for-dev";  color = "006B75"; description = "Đã sẵn sàng để dev code" },
    @{ name = "in-progress";    color = "FBCA04"; description = "Đang được thực hiện" },
    @{ name = "blocked";        color = "D73A4A"; description = "Bị chặn bởi dependency" },
    @{ name = "FURPS-F";        color = "BFDADC"; description = "Functionality" },
    @{ name = "FURPS-U";        color = "BFDADC"; description = "Usability" },
    @{ name = "FURPS-R";        color = "BFDADC"; description = "Reliability" },
    @{ name = "FURPS-P";        color = "BFDADC"; description = "Performance" },
    @{ name = "FURPS-S";        color = "BFDADC"; description = "Supportability" }
)
foreach ($l in $Labels) {
    $res = Invoke-GH -Method "POST" -Endpoint "/labels" -Body $l
    if ($res) { Write-Host "  + Label: $($l.name)" }
}

Write-Host "`n=== 2. Tạo 3 Milestones theo Bảng 5.6 ===" -ForegroundColor Cyan
$MilestonesData = @(
    @{ title = "Phase 1 — MVP";      description = "Tháng 1-4: NEED-01 + FEAT-01, FEAT-02, FEAT-04. UC cốt lõi: Đăng ký môn, Xếp TKB, Đăng nhập." },
    @{ title = "Phase 2 — Enhanced"; description = "Tháng 5-8: NEED-02 + FEAT-03. UC mở rộng: Tra cứu CTDT, Xem lịch sử, Dashboard." },
    @{ title = "Phase 3 — Advanced"; description = "Tháng 9-12: NEED-03 + FEAT-05. UC nâng cao: Cảnh báo học vụ, Báo cáo phân tích, AI suggestions." }
)
$MsMap = @{}
foreach ($m in $MilestonesData) {
    $res = Invoke-GH -Method "POST" -Endpoint "/milestones" -Body $m
    if ($res) {
        $MsMap[$m.title] = $res.number
        Write-Host "  + Milestone #$($res.number): $($m.title)"
    }
}

Write-Host "`n=== 3. Tạo 10 Issues mẫu (2 NEED, 3 FEAT, 3 UC, 2 SUPL) ===" -ForegroundColor Cyan
$Issues = @(
    @{
        title = "[NEED] NEED-01: Tự động hóa đăng ký môn học"
        labels = @("feature", "NEED-01", "P0-Critical", "in-progress")
        milestone = $MsMap["Phase 1 — MVP"]
        body = "## Mô tả NEED`nTự động hóa quy trình đăng ký môn học, giảm thời gian xử lý từ 5 ngày xuống dưới 1 ngày và giảm tỉ lệ sai sót xuống dưới 0.1%.`n`n## Stakeholder`n- Sinh viên`n- Phòng Đào tạo"
    },
    @{
        title = "[NEED] NEED-02: Minh bạch thông tin đào tạo"
        labels = @("feature", "NEED-02", "P1-High", "needs-analysis")
        milestone = $MsMap["Phase 2 — Enhanced"]
        body = "## Mô tả NEED`nCung cấp cổng tra cứu chương trình đào tạo, tiến độ tích lũy tín chỉ và điểm số minh bạch, theo thời gian thực cho sinh viên và cố vấn học tập."
    },
    @{
        title = "[UC] UC-DK-01: Sinh viên đăng ký môn học"
        labels = @("use-case", "NEED-01", "P0-Critical", "in-progress")
        milestone = $MsMap["Phase 1 — MVP"]
        body = "## User Story`n**Là một** sinh viên,`n**tôi muốn** chọn môn học từ danh sách môn được mở và đăng ký,`n**để** hoàn thành việc đăng ký môn học cho học kỳ mà không cần đến phòng đào tạo.`n`n## FEAT liên quan`n- FEAT ID: FEAT-01 (Đăng ký môn học trực tuyến)`n`n## Acceptance Criteria`n- [ ] Sinh viên đã đăng nhập có thể xem danh sách môn được mở`n- [ ] Hệ thống tự động kiểm tra điều kiện tiên quyết`n- [ ] Hệ thống kiểm tra sĩ số còn trống và trùng lịch`n- [ ] Email xác nhận được gửi trong 5 phút sau khi đăng ký thành công"
    },
    @{
        title = "[UC] UC-DK-02: Sinh viên hủy đăng ký môn học"
        labels = @("use-case", "NEED-01", "P1-High", "ready-for-dev")
        milestone = $MsMap["Phase 1 — MVP"]
        body = "## User Story`n**Là một** sinh viên,`n**tôi muốn** hủy môn học đã đăng ký trong thời gian cho phép,`n**để** điều chỉnh kế hoạch học tập phù hợp.`n`n## FEAT liên quan`n- FEAT ID: FEAT-01 (Đăng ký môn học trực tuyến)`n`n## Acceptance Criteria`n- [ ] Chỉ cho phép hủy trong thời hạn quy định của học kỳ`n- [ ] Sĩ số lớp học phần được cộng trả lại ngay lập tức`n- [ ] Gửi thông báo xác nhận hủy môn"
    },
    @{
        title = "[UC] UC-CTDT-01: Tra cứu chương trình đào tạo và tiến độ tín chỉ"
        labels = @("use-case", "NEED-02", "P2-Medium", "needs-analysis")
        milestone = $MsMap["Phase 2 — Enhanced"]
        body = "## User Story`n**Là một** sinh viên,`n**tôi muốn** xem toàn bộ khung chương trình đào tạo và số tín chỉ đã tích lũy,`n**để** chủ động lập kế hoạch đăng ký môn cho các kỳ sau.`n`n## FEAT liên quan`n- FEAT ID: FEAT-03 (Tra cứu chương trình đào tạo)`n`n## Acceptance Criteria`n- [ ] Hiển thị danh sách học phần bắt buộc và tự chọn theo từng kỳ`n- [ ] Đánh dấu rõ môn đã đạt, đang học và chưa học`n- [ ] Tính đúng tổng số tín chỉ tích lũy và GPA"
    }
)

$Created = @{}
foreach ($iss in $Issues) {
    $res = Invoke-GH -Method "POST" -Endpoint "/issues" -Body $iss
    if ($res) {
        $Created[$iss.title] = $res.number
        Write-Host "  + Issue #$($res.number): $($iss.title)"
    }
}

$uc1 = $Created["[UC] UC-DK-01: Sinh viên đăng ký môn học"]
$uc2 = $Created["[UC] UC-DK-02: Sinh viên hủy đăng ký môn học"]
$uc3 = $Created["[UC] UC-CTDT-01: Tra cứu chương trình đào tạo và tiến độ tín chỉ"]

$FeatAndSupl = @(
    @{
        title = "[FEAT] FEAT-01: Đăng ký môn học trực tuyến"
        labels = @("feature", "NEED-01", "P0-Critical", "in-progress")
        milestone = $MsMap["Phase 1 — MVP"]
        body = "## NEED liên quan`n- NEED ID: NEED-01`n- Mô tả NEED: Tự động hóa đăng ký môn học`n`n## Mô tả FEAT`nCho phép sinh viên chọn môn từ danh sách mở, kiểm tra tiên quyết, sĩ số, trùng lịch tự động.`n`n## Các UC liên quan (Task List)`n- [ ] #$uc1 UC-DK-01: Sinh viên đăng ký môn học`n- [ ] #$uc2 UC-DK-02: Sinh viên hủy đăng ký môn học`n`n## Phân loại Kano`nPerformance"
    },
    @{
        title = "[FEAT] FEAT-02: Xếp thời khóa biểu tự động"
        labels = @("feature", "NEED-01", "P1-High", "ready-for-dev")
        milestone = $MsMap["Phase 1 — MVP"]
        body = "## NEED liên quan`n- NEED ID: NEED-01`n`n## Mô tả FEAT`nTự động sắp xếp lịch học và phòng học không xung đột dựa trên dữ liệu đăng ký.`n`n## Phân loại Kano`nPerformance"
    },
    @{
        title = "[FEAT] FEAT-03: Tra cứu chương trình đào tạo"
        labels = @("feature", "NEED-02", "P2-Medium", "needs-analysis")
        milestone = $MsMap["Phase 2 — Enhanced"]
        body = "## NEED liên quan`n- NEED ID: NEED-02`n`n## Mô tả FEAT`nCho phép sinh viên và giảng viên tra cứu khung CTDT, môn tiên quyết và tiến độ tốt nghiệp.`n`n## Các UC liên quan (Task List)`n- [ ] #$uc3 UC-CTDT-01: Tra cứu chương trình đào tạo`n`n## Phân loại Kano`nBasic"
    },
    @{
        title = "[SUPL] SUPL-P-01: Hiệu năng — Phản hồi <= 2s với 5.000 CCU"
        labels = @("non-functional", "FURPS-P", "NEED-01", "P0-Critical", "ready-for-dev")
        milestone = $MsMap["Phase 1 — MVP"]
        body = "## Loại SUPL`nPerformance (FURPS-P)`n`n## FEAT / UC liên quan`n- FEAT-01, FEAT-02`n- #$uc1 UC-DK-01`n`n## Mô tả`nHệ thống phải phản hồi <= 2 giây với tối đa 5.000 người dùng đồng thời trong giờ cao điểm đăng ký.`n`n## Acceptance Criteria`n- [ ] JMeter load test 5.000 CCU: avg <= 2s, p95 <= 3s"
    },
    @{
        title = "[SUPL] SUPL-R-01: Độ tin cậy — Uptime >= 99.9% trong đợt đăng ký"
        labels = @("non-functional", "FURPS-R", "NEED-01", "P1-High", "needs-analysis")
        milestone = $MsMap["Phase 1 — MVP"]
        body = "## Loại SUPL`nReliability (FURPS-R)`n`n## FEAT / UC liên quan`n- FEAT-01`n- #$uc1, #$uc2`n`n## Mô tả`nĐảm bảo hệ thống hoạt động ổn định >= 99.9% trong suốt 7 ngày mở cổng đăng ký môn học."
    }
)

foreach ($iss in $FeatAndSupl) {
    $res = Invoke-GH -Method "POST" -Endpoint "/issues" -Body $iss
    if ($res) { Write-Host "  + Issue #$($res.number): $($iss.title)" }
}

Write-Host "`nHoàn tất thiết lập hệ thống GitHub RM cho $Owner/$Repo!" -ForegroundColor Green
