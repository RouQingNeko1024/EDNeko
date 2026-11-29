$base = "D:\mc\client源码\openaugustus-main\src\main\java\net\augustus"
$out = @()
$names = @('Vec2d','MathStatisticsUtil','DefaultRandomGenerator','RandomNumberGenerator','DoubleSampleWindow','MutableDoubleRef','GeneralizedNormalSampler','TuplePair','BoundedHistoryList','AntiSamplerGuard','ChatUtil','MC','Rotation','EntityBoundsUtil','HitboxAngleUtil','RayTraceUtil','RotationSilenceController','RotationOvershootController','DynamicAimController','RotationUtil','EntityMotionSnapshot','PlayerTickSnapshot','EntityMovementPredictor','TrajectoryPredictionUtil','BooleanValue','DoubleValue','StringValue','RangeSetting','RandomizedRangeSettings','IntervalNoiseSetting','NoiseLayerBuilder','NoiseLayerSetting','VarianceNoiseSetting','SettingGroup','SettingVisibilityCondition','Module','Augustus','ClientManagers','EventMoveInput','MoveInputStage','RenderListener','RenderUtil','PlayerUtil')
foreach ($n in $names) {
    $f = Get-ChildItem -Recurse -Path $base -Filter "$n.java" | Select-Object -First 1
    if ($f) {
        $c = Get-Content $f.FullName -Raw
        $il = ([regex]::Matches($c, '(?m)^import\s+net\.augustus\.[\w\.]+\.\w+;') | ForEach-Object { $_.Value.Trim() } | Sort-Object -Unique)
        $rel = $f.FullName.Substring($base.Length)
        $out += "### {0,-26} {1,6:N0}B deps={2}  {3}" -f $n, $f.Length, $il.Count, $rel
        foreach ($i in $il) { $out += "        $i" }
    } else { $out += "### $n MISSING" }
}
$out | Out-File -FilePath "D:\mc\ide\EDNeko\.trae\deps_report.txt" -Encoding utf8
Get-Content "D:\mc\ide\EDNeko\.trae\deps_report.txt"