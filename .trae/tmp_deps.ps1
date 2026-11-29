$base = "D:\mc\client源码\openaugustus-main\src\main\java\net\augustus"
$deps = @(
 @{ n="Vec2d"; p="utils\math\Vec2d.java" },
 @{ n="MathStatisticsUtil"; p="utils\math\MathStatisticsUtil.java" },
 @{ n="DefaultRandomGenerator"; p="utils\math\DefaultRandomGenerator.java" },
 @{ n="RandomNumberGenerator"; p="utils\math\RandomNumberGenerator.java" },
 @{ n="DoubleSampleWindow"; p="utils\math\DoubleSampleWindow.java" },
 @{ n="MutableDoubleRef"; p="utils\math\MutableDoubleRef.java" },
 @{ n="GeneralizedNormalSampler"; p="utils\random\GeneralizedNormalSampler.java" },
 @{ n="TuplePair"; p="utils\TuplePair.java" },
 @{ n="BoundedHistoryList"; p="utils\BoundedHistoryList.java" },
 @{ n="AntiSamplerGuard"; p="utils\AntiSamplerGuard.java" },
 @{ n="ChatUtil"; p="utils\ChatUtil.java" },
 @{ n="MC"; p="utils\interfaces\MC.java" },
 @{ n="Rotation"; p="utils\rotation\Rotation.java" },
 @{ n="EntityBoundsUtil"; p="utils\rotation\EntityBoundsUtil.java" },
 @{ n="HitboxAngleUtil"; p="utils\rotation\HitboxAngleUtil.java" },
 @{ n="RayTraceUtil"; p="utils\rotation\RayTraceUtil.java" },
 @{ n="RotationSilenceController"; p="utils\rotation\RotationSilenceController.java" },
 @{ n="RotationOvershootController"; p="utils\rotation\RotationOvershootController.java" },
 @{ n="DynamicAimController"; p="utils\rotation\DynamicAimController.java" },
 @{ n="RotationUtil"; p="utils\rotation\RotationUtil.java" },
 @{ n="EntityMotionSnapshot"; p="utils\simulation\EntityMotionSnapshot.java" },
 @{ n="PlayerTickSnapshot"; p="utils\simulation\PlayerTickSnapshot.java" },
 @{ n="EntityMovementPredictor"; p="utils\simulation\EntityMovementPredictor.java" },
 @{ n="TrajectoryPredictionUtil"; p="utils\simulation\TrajectoryPredictionUtil.java" },
 @{ n="BooleanValue"; p="settings\BooleanValue.java" },
 @{ n="DoubleValue"; p="settings\DoubleValue.java" },
 @{ n="StringValue"; p="settings\StringValue.java" },
 @{ n="RangeSetting"; p="settings\RangeSetting.java" },
 @{ n="RandomizedRangeSettings"; p="settings\RandomizedRangeSettings.java" },
 @{ n="IntervalNoiseSetting"; p="settings\IntervalNoiseSetting.java" },
 @{ n="NoiseLayerBuilder"; p="settings\NoiseLayerBuilder.java" },
 @{ n="NoiseLayerSetting"; p="settings\NoiseLayerSetting.java" },
 @{ n="VarianceNoiseSetting"; p="settings\VarianceNoiseSetting.java" },
 @{ n="SettingGroup"; p="settings\SettingGroup.java" },
 @{ n="SettingVisibilityCondition"; p="settings\SettingVisibilityCondition.java" },
 @{ n="Module"; p="modules\Module.java" },
 @{ n="Augustus"; p="Augustus.java" },
 @{ n="ClientManagers"; p="ClientManagers.java" },
 @{ n="EventMoveInput"; p="events\EventMoveInput.java" },
 @{ n="MoveInputStage"; p="events\MoveInputStage.java" },
 @{ n="RenderListener"; p="events\listeners\RenderListener.java" },
 @{ n="RenderUtil"; p="render\RenderUtil.java" },
 @{ n="PlayerUtil"; p="utils\player\PlayerUtil.java" }
)
foreach ($d in $deps) {
  $f = Join-Path $base $d.p
  if (Test-Path $f) {
     $info = Get-Item $f
     $content = Get-Content $f -Raw
     $imports = ([regex]::Matches($content, '(?m)^import\s+(static\s+)?net\.augustus\.[\w\.]+\.\w+;') | ForEach-Object { $_.Value -replace '(?m)^import\s+(static\s+)?','' -replace ';','' })
     $imports = $imports | Sort-Object -Unique
     "### {0,-28} {1,6:N0} B  net.augustus导入:{2}" -f $d.n, $info.Length, $imports.Count
     foreach ($i in $imports) { "        -> $i" }
  } else { "### {0,-28} [缺失] {1}" -f $d.n, $d.p }
}