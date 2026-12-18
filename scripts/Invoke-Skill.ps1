<#
.SYNOPSIS
PowerShell runner for standalone skill repository hr-foreign-worker-work-permit.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/hr-foreign-worker-work-permit'
)

$ErrorActionPreference = 'Stop'
$SkillId = '065'
$SkillSlug = 'hr-foreign-worker-work-permit'
$RepoUrl = 'https://github.com/vbc-official/hr-foreign-worker-work-permit.git'

$RequiredInputs = @(
    @{ Field = 'Vị trí công việc và hình thức làm việc'; Detail = 'Nhà quản lý, Giám đốc điều hành, Chuyên gia hay Lao động kỹ thuật; làm việc theo HĐLĐ hay di chuyển nội bộ.' },
    @{ Field = 'Bằng cấp và xác nhận kinh nghiệm'; Detail = 'Bằng đại học/chứng chỉ đào tạo và văn bản xác nhận kinh nghiệm làm việc tại nước ngoài (3 năm hoặc 5 năm tùy vị trí).' },
    @{ Field = 'Hồ sơ nhân thân và y tế'; Detail = 'Hộ chiếu còn hạn, Phiếu lý lịch tư pháp (nước ngoài hoặc Việt Nam cấp không quá 06 tháng), Giấy khám sức khỏe (không quá 12 tháng).' },
    @{ Field = 'Bằng chứng đăng tuyển lao động Việt Nam'; Detail = 'Thông báo tuyển dụng người Việt Nam vào vị trí dự kiến tuyển người nước ngoài trên Cổng thông tin việc làm theo quy định của Nghị định 70/2023/NĐ-CP.' }
)
$Checklist = @(
    'Lịch trình đếm ngược (Timeline) chuẩn hóa từng mốc 15 ngày từ đăng tuyển đến nhận Work Permit.',
    'Checklist hồ sơ cần hợp pháp hóa lãnh sự và dịch thuật công chứng gửi cho ứng viên nước ngoài.',
    'Hồ sơ Giải trình nhu cầu (Mẫu 01/PLI) và Hồ sơ đề nghị cấp GPLĐ (Mẫu 11/PLI).',
    'Thủ tục sau cấp phép: Ký HĐLĐ, gửi bản sao về Sở, đăng ký Thẻ tạm trú và báo tăng BHXH.'
)

$WorkflowSteps = @(
    @{ Step = 'Bước 1 - Đăng tuyển lao động Việt Nam và xin Chấp thuận nhu cầu'; Actions = @('Thực hiện thông báo tuyển dụng NLĐ Việt Nam vào vị trí dự kiến sử dụng NLĐ nước ngoài trên Cổng thông tin điện tử của Cục Việc làm hoặc Trung tâm dịch vụ việc làm cấp tỉnh trước ít nhất 15 ngày kể từ ngày dự kiến báo cáo giải trình.', 'Nộp Báo cáo giải trình nhu cầu sử dụng NLĐ nước ngoài (Mẫu 01/PLI hoặc 02/PLI) trước ít nhất 15 ngày kể từ ngày dự kiến sử dụng NLĐ nước ngoài.') },
    @{ Step = 'Bước 2 - Kiểm tra diện miễn hay phải cấp Giấy phép lao động'; Actions = @('Nếu thuộc diện miễn Work Permit (ví dụ: thành viên góp vốn từ 3 tỷ đồng trở lên, chủ tịch HĐQT/HĐTV góp vốn từ 3 tỷ, người nước ngoài kết hôn với công dân Việt Nam...): làm thủ tục xin Giấy xác nhận không thuộc diện cấp GPLĐ (hoặc báo cáo trước 03 ngày tùy trường hợp).', 'Nếu thuộc diện bắt buộc: đối chiếu chuẩn điều kiện Chuyên gia (đại học + >= 3 năm kinh nghiệm phù hợp), Lao động kỹ thuật (đào tạo >= 1 năm + >= 3 năm kinh nghiệm hoặc >= 5 năm kinh nghiệm).') },
    @{ Step = 'Bước 3 - Hợp pháp hóa lãnh sự và dịch thuật công chứng'; Actions = @('Hợp pháp hóa lãnh sự bằng cấp, giấy xác nhận kinh nghiệm, lý lịch tư pháp nước ngoài tại cơ quan ngoại giao có thẩm quyền (trừ trường hợp được miễn hợp pháp hóa theo điều ước quốc tế).', 'Dịch sang tiếng Việt và chứng thực tư pháp các tài liệu nước ngoài.') },
    @{ Step = 'Bước 4 - Nộp hồ sơ đề nghị cấp Giấy phép lao động (Mẫu 11/PLI)'; Actions = @('Nộp hồ sơ trước ít nhất 15 ngày kể từ ngày NLĐ nước ngoài dự kiến bắt đầu làm việc tại cơ quan có thẩm quyền (Sở Lao động cấp tỉnh).', 'Nhận kết quả Giấy phép lao động trong thời hạn 05 ngày làm việc kể từ ngày nhận đủ hồ sơ hợp lệ.') },
    @{ Step = 'Bước 5 - Ký HĐLĐ, nộp bản sao và xin Thẻ tạm trú (TRC)'; Actions = @('Nếu làm việc theo hình thức HĐLĐ: ký HĐLĐ bằng văn bản trước ngày dự kiến làm việc và gửi bản sao có chứng thực tới cơ quan đã cấp GPLĐ.', 'Phối hợp làm Thẻ tạm trú (ký hiệu LĐ1/LĐ2) và khai báo đóng BHXH/BHYT theo quy định.') }
)
$Rules = @(
    'Thời hạn tối đa của Giấy phép lao động = 02 năm (chỉ được gia hạn 01 lần với thời hạn tối đa thêm 02 năm).',
    'Mốc thời gian vàng: Đăng tuyển lao động Việt Nam (>= 15 ngày trước khi giải trình) -> Nộp giải trình nhu cầu (>= 15 ngày trước khi sử dụng) -> Nộp hồ sơ cấp GPLĐ (>= 15 ngày trước khi làm việc).',
    'Ký HĐLĐ với NLĐ nước ngoài không được vượt quá thời hạn ghi trên Giấy phép lao động.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thủ tục cấp Giấy phép lao động (Work Permit) và miễn giấy phép'
            Category = 'Nhân sự, Lao động, Lương & BHXH 2026'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
