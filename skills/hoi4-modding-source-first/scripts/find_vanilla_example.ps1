param(
    [Parameter(Mandatory = $true)]
    [string]$Pattern,

    [string]$Root,

    [string]$Subpath = "",

    [int]$MaxMatches = 30,

    [switch]$ShowContext,

    [int]$ContextLines = 2
)

if (-not $Root) {
    $detectScript = Join-Path $PSScriptRoot "detect_hoi4_root.ps1"
    if (Test-Path $detectScript) {
        $Root = & $detectScript
    }
}

if (-not $Root) {
    Write-Error "Cannot resolve HOI4 root. Provide -Root."
    exit 1
}

$target = if ($Subpath) { Join-Path $Root $Subpath } else { $Root }
if (-not (Test-Path $target)) {
    Write-Error "Target path does not exist: $target"
    exit 1
}

$rg = Get-Command rg -ErrorAction SilentlyContinue
if ($rg) {
    $hits = & rg -n --no-heading --color never --pcre2 $Pattern $target 2>$null | Select-Object -First $MaxMatches
} else {
    $hits = Get-ChildItem -Path $target -Recurse -File |
        Select-String -Pattern $Pattern |
        Select-Object -First $MaxMatches |
        ForEach-Object { "{0}:{1}:{2}" -f $_.Path, $_.LineNumber, $_.Line.TrimEnd() }
}

if (-not $hits -or $hits.Count -eq 0) {
    Write-Output "No matches for pattern: $Pattern"
    exit 0
}

Write-Output ("Pattern: " + $Pattern)
Write-Output ("Target:  " + $target)
Write-Output ""
Write-Output "Matches:"
$hits | ForEach-Object { $_ }

if (-not $ShowContext) {
    exit 0
}

Write-Output ""
Write-Output "Context:"
foreach ($h in $hits) {
    if ($h -notmatch "^(.*?):(\d+):(.*)$") { continue }
    $file = $Matches[1]
    $line = [int]$Matches[2]

    if (-not (Test-Path $file)) { continue }
    $content = Get-Content $file
    $start = [Math]::Max(1, $line - $ContextLines)
    $end = [Math]::Min($content.Count, $line + $ContextLines)

    Write-Output ("--- " + $file + ":" + $line + " ---")
    for ($i = $start; $i -le $end; $i++) {
        Write-Output ("{0,6}: {1}" -f $i, $content[$i - 1])
    }
}
