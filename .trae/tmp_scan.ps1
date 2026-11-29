$dir = "D:\mc\ide\EDNeko\src\main\java\net\augustus\modules\modes\killaura\unoise3"
$patterns = @('Augustus','ClientManagers','RenderUtil','ChatUtil','PlayerUtil','RotationUtil','EntityBoundsUtil','HitboxAngleUtil','RayTraceUtil','EntityMovementPredictor','TrajectoryPredictionUtil','DynamicAimController','RotationSilenceController','RotationOvershootController','EventMoveInput','MoveInputStage','RenderListener','BooleanValue','DoubleValue','StringValue','RangeSetting','RandomizedRangeSettings','IntervalNoiseSetting','NoiseLayerBuilder','NoiseLayerSetting','VarianceNoiseSetting','SettingGroup','SettingVisibilityCondition','AntiSamplerGuard','BoundedHistoryList','TuplePair','DefaultRandomGenerator','DoubleSampleWindow','MathStatisticsUtil','MutableDoubleRef','Vec2d','EntityMotionSnapshot','PlayerTickSnapshot','MathHelper','MovingObjectPosition','AxisAlignedBB','GlStateManager','GL11','Vec3','EntityLivingBase','EntityPlayerSP','Minecraft','MC')
Get-ChildItem $dir -Filter *.java | ForEach-Object {
    $content = Get-Content $_.FullName -Raw
    $hits = @()
    foreach ($p in $patterns) {
        $cnt = ([regex]::Matches($content, "\b$p\b")).Count
        if ($cnt -gt 0) { $hits += "$p=$cnt" }
    }
    if ($hits) { "{0}: {1}" -f $_.Name, ($hits -join ' ') } else { "{0}: (仅同包/java)" -f $_.Name }
}