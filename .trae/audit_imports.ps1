$base = "D:\mc\ide\EDNeko\src\main\java\net\augustus"
$report = "D:\mc\ide\EDNeko\.trae\audit_report.txt"
Remove-Item -Path $report -ErrorAction SilentlyContinue
$files = Get-ChildItem -Path $base -Recurse -Filter "*.java"
$skip = "net.augustus.modules.modes.killaura.unoise3"
foreach ($f in $files) {
    $rel = $f.FullName.Substring($base.Length + 1)
    if ($rel.StartsWith($skip)) { continue }
    $imports = @()
    foreach ($line in (Get-Content $f.FullName -Encoding UTF8)) {
        $t = $line.Trim()
        if ($t -match '^import ([\w\.\*]+);') {
            $imports += $matches[1]
        }
    }
    $interesting = @()
    foreach ($imp in $imports) {
        if ($imp -like "net.augustus.*" -or ($imp -notlike "java.*" -and $imp -notlike "javax.*" -and $imp -notlike "net.minecraft.*" -and $imp -notlike "com.google.*" -and $imp -notlike "org.lwjgl.*" -and $imp -notlike "io.netty.*" -and $imp -notlike "org.apache.*")) {
            $interesting += $imp
        }
    }
    if ($interesting.Count -gt 0) {
        Add-Content -Path $report -Value ("### " + $rel) -Encoding UTF8
        Add-Content -Path $report -Value ("  " + ($interesting -join " | ")) -Encoding UTF8
    }
}