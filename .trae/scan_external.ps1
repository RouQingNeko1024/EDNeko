$base = "D:\mc\ide\EDNeko\src\main\java\net\augustus"
$files = Get-ChildItem $base -Recurse -Filter *.java
foreach ($f in $files) {
    $c = Get-Content $f.FullName -Raw -Encoding UTF8
    $ext = @()
    $matches = [regex]::Matches($c, 'import\s+([^;]+);')
    foreach ($m in $matches) {
        $imp = $m.Groups[1].Value
        if ($imp -notmatch '^java\.' -and $imp -notmatch '^net\.minecraft' -and $imp -notmatch '^net\.augustus') {
            $ext += $imp
        }
    }
    if ($ext.Count -gt 0) {
        Write-Output ("{0} :: {1}" -f $f.FullName.Substring($base.Length + 1), ($ext -join ' | '))
    }
}