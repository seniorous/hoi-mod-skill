param(
    [switch]$All
)

$appId = "394360"
$gameFolderName = "Hearts of Iron IV"
$libraries = New-Object System.Collections.Generic.List[string]

function Add-Library([string]$path) {
    if (-not [string]::IsNullOrWhiteSpace($path) -and -not $libraries.Contains($path)) {
        $libraries.Add($path)
    }
}

# Common Steam roots
Add-Library "C:\Program Files (x86)\Steam"
Add-Library "C:\Program Files\Steam"
Add-Library "D:\SteamLibrary"
Add-Library "E:\SteamLibrary"
Add-Library "F:\SteamLibrary"
Add-Library "G:\SteamLibrary"

# Steam root from registry
$steamReg = "HKCU:\Software\Valve\Steam"
if (Test-Path $steamReg) {
    $steamPath = (Get-ItemProperty $steamReg -ErrorAction SilentlyContinue).SteamPath
    if ($steamPath) {
        Add-Library ($steamPath -replace "/", "\")
    }
}

# Parse libraryfolders.vdf if present
$rootsSnapshot = @($libraries)
foreach ($root in $rootsSnapshot) {
    $vdf = $root.TrimEnd("\") + "\steamapps\libraryfolders.vdf"
    if (-not (Test-Path $vdf)) { continue }

    $raw = Get-Content -Raw $vdf
    $matches = [regex]::Matches($raw, '"path"\s+"([^"]+)"')
    foreach ($m in $matches) {
        $libPath = $m.Groups[1].Value -replace "\\\\", "\"
        Add-Library $libPath
    }
}

$results = New-Object System.Collections.Generic.List[string]
foreach ($lib in $libraries) {
    $base = $lib.TrimEnd("\")
    $gamePath = $base + "\steamapps\common\" + $gameFolderName
    $manifest = $base + "\steamapps\appmanifest_" + $appId + ".acf"

    if ((Test-Path $manifest) -and (Test-Path $gamePath)) {
        if (-not $results.Contains($gamePath)) {
            $results.Add($gamePath)
        }
    }
}

if ($results.Count -eq 0) {
    Write-Error "HOI4 install not found. Pass the game root manually."
    exit 1
}

if ($All) {
    $results | ForEach-Object { $_ }
} else {
    $results[0]
}
