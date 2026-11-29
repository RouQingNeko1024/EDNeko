$dir = "D:\mc\ide\EDNeko\src\main\java\net\augustus\modules\modes\killaura\unoise3"
$deps = @('RotationUtil','PlayerUtil','TrajectoryPredictionUtil','EntityMovementPredictor','RotationOvershootController','RotationSilenceController','DynamicAimController','MathStatisticsUtil','EntityBoundsUtil','HitboxAngleUtil','RayTraceUtil','SimplexNoise','MoveUtil','VarianceNoiseSetting','NoiseLayerBuilder','NoiseLayerSetting','IntervalNoiseSetting','RandomizedRangeSettings','BooleanValue','DoubleValue','RangeSetting','StringValue','SettingGroup','SettingVisibilityCondition','DefaultRandomGenerator','DoubleSampleWindow','MutableDoubleRef','BoundedHistoryList','EntityMotionSnapshot','PlayerTickSnapshot','AntiSamplerGuard','PlayerInputPredictor','Vec2d','RandomNumberGenerator','GeneralizedNormalSampler','DeterministicRandomProvider','TimeHelper','TuplePair','StatisticalSampleBuffer','MC','ChatUtil','EntityCollidablePredicate','HitVecCandidate','MoveFixMode','Augustus','ClientManagers','EventMoveInput','MoveInputStage','RenderListener','RenderUtil','Module','UNoise3SettingContext')
$all = Get-ChildItem $dir -Filter *.java
foreach ($d in $deps) {
    Write-Output "===== $d ====="
    $methods = @{}
    foreach ($f in $all) {
        $content = Get-Content $f.FullName -Raw
        if ($content -match [regex]::Escape($d)) {
            $lines = Get-Content $f.FullName
            $ln = 0
            foreach ($line in $lines) {
                $ln++
                if ($line -match "$d\.(\w+)\s*\(") {
                    $m = $Matches[1]
                    $methods[$m] = $true
                    Write-Output ("  " + $f.Name + ":" + $ln + " " + $d + "." + $m + "(")
                }
            }
        }
    }
    Write-Output "  --- method list ---"
    $methods.Keys | Sort-Object | ForEach-Object { Write-Output "  $_()" }
}