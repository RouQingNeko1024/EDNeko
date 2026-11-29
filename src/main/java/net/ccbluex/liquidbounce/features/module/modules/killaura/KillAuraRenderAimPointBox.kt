package net.ccbluex.liquidbounce.features.module.modules.killaura

import net.ccbluex.liquidbounce.features.module.Category
import net.ccbluex.liquidbounce.features.module.Module
import java.awt.Color

object KillAuraRenderAimPointBox : Module("KillAura-RenderAimPointBox", Category.KILLAURA, canBeEnabled = false, defaultState = true) {

    val renderPointBoxAim by boolean("RenderAimPointBox", false) { true }
    val aimPointStyle by choices("AimPointStyle", arrayOf("Box", "Circle", "Square", "SquareOutline"), "Box") { renderPointBoxAim }.subjective()
    val aimPointBoxColor by color("AimPointBoxColor", Color.CYAN) { renderPointBoxAim }.subjective()
    val aimPointBoxSize by float("AimPointBoxSize", 0.1f, 0f..0.2F) { renderPointBoxAim }.subjective()
    val aimPointGlow by boolean("AimPointGlow", true) { renderPointBoxAim }.subjective()
    val aimPointGlowIntensity by float("AimPointGlowIntensity", 5f, 1f..20f) { renderPointBoxAim && aimPointGlow }.subjective()
    val aimPointLine by boolean("AimPointLine", true) { renderPointBoxAim }.subjective()
    val aimPointLineColor by color("AimPointLineColor", Color.CYAN) { renderPointBoxAim && aimPointLine }.subjective()
    val aimPointLineWidth by float("AimPointLineWidth", 1f, 0.5f..5f) { renderPointBoxAim && aimPointLine }.subjective()

    // ==================== NekoNoise 调试渲染 ====================
    val renderNekoNoiseAim by boolean("RenderNekoNoiseAim", false) { true }
    val nekoNoisePointStyle by choices("NekoNoisePointStyle", arrayOf("Box", "Circle", "Square", "SquareOutline"), "Box") { renderNekoNoiseAim }.subjective()
    val nekoNoisePointSize by float("NekoNoisePointSize", 0.1f, 0f..0.2F) { renderNekoNoiseAim }.subjective()
    val drawPointA by boolean("PointA/Enabled", true) { renderNekoNoiseAim }
    val pointAColor by color("PointA/Color", Color.MAGENTA) { renderNekoNoiseAim && drawPointA }.subjective()
    val drawPointB by boolean("PointB/Enabled", true) { renderNekoNoiseAim }
    val pointBColor by color("PointB/Color", Color.YELLOW) { renderNekoNoiseAim && drawPointB }.subjective()
    val drawPointC by boolean("PointC/Enabled", true) { renderNekoNoiseAim }
    val pointCColor by color("PointC/Color", Color.GREEN) { renderNekoNoiseAim && drawPointC }.subjective()
    val drawRotationCurve by boolean("Curve/ShowRotationCurve", true) { renderNekoNoiseAim }.subjective()
    val rotationCurveColor by color("Curve/RotationCurveColor", Color.CYAN) { renderNekoNoiseAim && drawRotationCurve }.subjective()
    val drawPredictionCurve by boolean("Curve/ShowPredictionCurve", true) { renderNekoNoiseAim }.subjective()
    val predictionCurveColor by color("Curve/PredictionCurveColor", Color.ORANGE) { renderNekoNoiseAim && drawPredictionCurve }.subjective()
    val nekoNoiseCurveWidth by float("Curve/CurveWidth", 1.5f, 0.5f..5f) { renderNekoNoiseAim }.subjective()
}