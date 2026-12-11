package dev.max.cds

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.StrokeJoin
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.graphics.vector.PathBuilder
import androidx.compose.ui.graphics.vector.path
import androidx.compose.ui.unit.dp

/**
 * Icone minime a tratto 1.75 su griglia 24, nello stile Lucide (niente icone piene).
 * Servono ai componenti senza dipendere da material-icons. Per altre icone usa Lucide come ImageVector.
 * Il colore arriva dal tint di Icon.
 */
object CdsIcons {
    val Close: ImageVector by lazy {
        icon("Close") { line(18f, 6f, 6f, 18f); line(6f, 6f, 18f, 18f) }
    }
    val Check: ImageVector by lazy {
        icon("Check") { moveTo(20f, 6f); lineTo(9f, 17f); lineTo(4f, 12f) }
    }
    val ChevronLeft: ImageVector by lazy {
        icon("ChevronLeft") { moveTo(15f, 18f); lineTo(9f, 12f); lineTo(15f, 6f) }
    }
    val ChevronRight: ImageVector by lazy {
        icon("ChevronRight") { moveTo(9f, 18f); lineTo(15f, 12f); lineTo(9f, 6f) }
    }
    val Info: ImageVector by lazy {
        icon("Info") { circle(12f, 12f, 10f); line(12f, 16f, 12f, 12f); dot(12f, 8f) }
    }
    val CheckCircle: ImageVector by lazy {
        icon("CheckCircle") { circle(12f, 12f, 10f); moveTo(9f, 12f); lineTo(11f, 14f); lineTo(15f, 10f) }
    }
    val AlertCircle: ImageVector by lazy {
        icon("AlertCircle") { circle(12f, 12f, 10f); line(12f, 8f, 12f, 12f); dot(12f, 16f) }
    }
    val AlertTriangle: ImageVector by lazy {
        icon("AlertTriangle") {
            moveTo(12f, 3f); lineTo(22f, 20.5f); lineTo(2f, 20.5f); close()
            line(12f, 10f, 12f, 14f); dot(12f, 17.5f)
        }
    }
    val Home: ImageVector by lazy {
        icon("Home") {
            moveTo(3f, 10.5f); lineTo(12f, 3f); lineTo(21f, 10.5f); lineTo(21f, 21f)
            lineTo(15f, 21f); lineTo(15f, 14f); lineTo(9f, 14f); lineTo(9f, 21f); lineTo(3f, 21f); close()
        }
    }
    val Search: ImageVector by lazy {
        icon("Search") { circle(11f, 11f, 7f); line(21f, 21f, 16f, 16f) }
    }
    val User: ImageVector by lazy {
        icon("User") {
            circle(12f, 8f, 4f)
            moveTo(5f, 21f); curveTo(5f, 17f, 8f, 15f, 12f, 15f); curveTo(16f, 15f, 19f, 17f, 19f, 21f)
        }
    }
    val Chart: ImageVector by lazy {
        icon("Chart") { line(4f, 20f, 4f, 10f); line(12f, 20f, 12f, 4f); line(20f, 20f, 20f, 14f) }
    }
    val Plus: ImageVector by lazy {
        icon("Plus") { line(12f, 5f, 12f, 19f); line(5f, 12f, 19f, 12f) }
    }
    val Calendar: ImageVector by lazy {
        icon("Calendar") {
            moveTo(5f, 5f); lineTo(19f, 5f); lineTo(19f, 21f); lineTo(5f, 21f); close()
            line(16f, 3f, 16f, 7f); line(8f, 3f, 8f, 7f); line(5f, 10f, 19f, 10f)
        }
    }
}

private fun icon(name: String, block: PathBuilder.() -> Unit): ImageVector =
    ImageVector.Builder(
        name = name,
        defaultWidth = 24.dp,
        defaultHeight = 24.dp,
        viewportWidth = 24f,
        viewportHeight = 24f,
    ).path(
        fill = null,
        stroke = SolidColor(Color.Black),
        strokeLineWidth = 1.75f,
        strokeLineCap = StrokeCap.Round,
        strokeLineJoin = StrokeJoin.Round,
        pathBuilder = block,
    ).build()

private fun PathBuilder.line(x1: Float, y1: Float, x2: Float, y2: Float) {
    moveTo(x1, y1)
    lineTo(x2, y2)
}

/** Punto (come "h.01" in SVG): con il tratto arrotondato diventa un pallino. */
private fun PathBuilder.dot(x: Float, y: Float) {
    moveTo(x, y)
    lineTo(x + 0.01f, y)
}

private fun PathBuilder.circle(cx: Float, cy: Float, r: Float) {
    moveTo(cx + r, cy)
    arcTo(r, r, 0f, isMoreThanHalf = false, isPositiveArc = true, x1 = cx - r, y1 = cy)
    arcTo(r, r, 0f, isMoreThanHalf = false, isPositiveArc = true, x1 = cx + r, y1 = cy)
    close()
}
