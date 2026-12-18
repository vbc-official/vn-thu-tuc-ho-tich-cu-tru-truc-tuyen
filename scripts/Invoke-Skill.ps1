<#
.SYNOPSIS
PowerShell runner for standalone skill repository vn-thu-tuc-ho-tich-cu-tru-truc-tuyen.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/vn-thu-tuc-ho-tich-cu-tru-truc-tuyen'
)

$ErrorActionPreference = 'Stop'
$SkillId = '514'
$SkillSlug = 'vn-thu-tuc-ho-tich-cu-tru-truc-tuyen'
$RepoUrl = 'https://github.com/vbc-official/vn-thu-tuc-ho-tich-cu-tru-truc-tuyen.git'

$RequiredInputs = @(
    @{ Field = 'Thủ tục thực hiện'; Detail = 'Đăng ký tạm trú, thường trú, xác nhận thông tin cư trú hay trích lục hộ tịch.' },
    @{ Field = 'Giấy tờ chứng minh'; Detail = 'Hợp đồng thuê nhà, sổ đỏ hoặc văn bản đồng ý của chủ hộ qua VNeID.' }
)
$Checklist = @(
    'Đủ giấy tờ chứng minh chỗ ở hợp pháp và xác nhận chủ hộ',
    'Nộp hồ sơ DVC thành công và theo dõi hạn trả kết quả'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Hướng dẫn Thủ tục Hành chính Đăng ký Cư trú, Tạm trú và Hộ tịch Điện tử Liên thông'
            Category = 'Văn bản Hành chính NĐ 30/2020, Hợp đồng & Thủ tục Hành chính'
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
