<#
.SYNOPSIS
PowerShell runner for standalone skill repository str-saas-cogs-gross-margin-audit.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/str-saas-cogs-gross-margin-audit'
)

$ErrorActionPreference = 'Stop'
$SkillId = '390'
$SkillSlug = 'str-saas-cogs-gross-margin-audit'
$RepoUrl = 'https://github.com/vbc-official/str-saas-cogs-gross-margin-audit.git'

$RequiredInputs = @(
    @{ Field = 'Chart of Accounts & P&L'; Detail = 'Current general ledger expense categories and trailing 6-12 month P&L.' },
    @{ Field = 'Cloud & API Invoices'; Detail = 'AWS/GCP/Azure, LLM token/inference, database, CDN, and third-party data/SMS bills.' },
    @{ Field = 'Team Time Allocation'; Detail = 'Split of engineering vs DevOps, and support vs upsell/CS time.' },
    @{ Field = 'Onboarding & Services Data'; Detail = 'Costs of implementation specialists and amortization of capitalized software if any.' }
)
$Checklist = @(
    'Audited SaaS Chart of Accounts mapping (COGS vs R&D vs S&M vs G&A)',
    'Subscription vs Services Gross Margin bridge',
    'AI/Cloud variable cost per active customer analysis',
    '1-page GAAP-aligned COGS Classification Policy memo'
)

$WorkflowSteps = @(
    @{ Step = 'Audit Infrastructure and Variable Delivery Costs'; Actions = @('Tag production cloud hosting, CDN, LLM/AI API inference, payment gateway fees, and embedded third-party licenses as COGS.', 'Carve out staging/dev/test cloud environments used strictly for new feature development into R&D OpEx.') },
    @{ Step = 'Allocate Technical Operations and Support Labor'; Actions = @('Move Technical Support reps and Production SRE/DevOps time (based on documented role split) into COGS.', 'Keep product feature engineers in R&D and quota-carrying CSMs/Account Managers in S&M.') },
    @{ Step = 'Classify Implementation and Onboarding Costs'; Actions = @('Place mandatory customer onboarding labor and third-party implementation contractors into Services COGS.', 'Track Subscription Gross Margin separately from Services Gross Margin so low-margin onboarding does not obscure SaaS economics.') },
    @{ Step = 'Recalculate Subscription and Blended Gross Margin'; Actions = @('Compute Subscription Gross Margin = (Subscription Revenue - Subscription COGS) / Subscription Revenue.', 'Compute Blended Gross Margin and document any AI inference cost pressure by customer tier.') },
    @{ Step = 'Document Accounting Policy Memo'; Actions = @('Write a 1-page COGS allocation policy specifying exact % splits and GL account mappings for diligence.', 'Update accounting software rules so future bills code automatically.') }
)
$Rules = @(
    'SaaS Subscription Gross Margin % = (Subscription Revenue - Production Hosting - Third-Party Runtime APIs - Support/DevOps Labor - Payment Fees) / Subscription Revenue.',
    'Benchmark Targets: Pure-play SaaS >= 75-85%; AI-heavy SaaS >= 60-75%; Tech-enabled Services 40-60%.',
    'Never bury production AI token costs or AWS hosting inside G&A or R&D.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Separating SaaS COGS vs OpEx to Accurately Measure Gross Margin'
            Category = 'Startup, SaaS & Business Finance'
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
