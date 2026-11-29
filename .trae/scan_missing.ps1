$base = "D:\mc\ide\EDNeko\src\main\java\net\augustus"
$files = Get-ChildItem $base -Recurse -Filter *.java
$existing = @{}
foreach ($f in $files) {
    $pkg = $f.FullName.Substring($base.Length + 1) -replace '\\', '.' -replace '\.java$', ''
    $existing[$pkg] = $true
}
$missing = @{}
foreach ($f in $files) {
    $c = Get-Content $f.FullName -Raw -Encoding UTF8
    $matches = [regex]::Matches($c, 'import\s+(net\.augustus\.[^;]+);')
    foreach ($m in $matches) {
        $cls = $m.Groups[1].Value
        if (-not $existing.ContainsKey($cls)) {
            if (-not $missing.ContainsKey($cls)) {
                $missing[$cls] = New-Object System.Collections.Generic.List[string]
            }
            $missing[$cls].Add($f.Name)
        }
    }
}
Write-Output "=== MISSING net.augustus classes referenced ==="
foreach ($k in ($missing.Keys | Sort-Object)) {
    Write-Output ("{0}  <<referenced by>> {1}" -f $k, ($missing[$k] -join ', '))
}