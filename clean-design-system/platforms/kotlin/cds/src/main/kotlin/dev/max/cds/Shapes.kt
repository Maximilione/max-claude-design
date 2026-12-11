package dev.max.cds

import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.ui.graphics.RectangleShape
import androidx.compose.ui.graphics.Shape
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.coerceAtLeast
import androidx.compose.ui.unit.coerceAtMost
import androidx.compose.ui.unit.dp

/**
 * Forme pronte sulla scala dei raggi. Pillole e cerchi usano [full] (50%), mai numeri scritti a mano.
 * Nota: RoundedCornerShape non ha il corner smoothing 60% di Figma.
 */
object CdsShapes {
    val none: Shape = RectangleShape
    val xs: RoundedCornerShape = RoundedCornerShape(4.dp)
    val sm: RoundedCornerShape = RoundedCornerShape(6.dp)
    val md: RoundedCornerShape = RoundedCornerShape(8.dp)
    val lg: RoundedCornerShape = RoundedCornerShape(12.dp)
    val xl: RoundedCornerShape = RoundedCornerShape(16.dp)
    val xxl: RoundedCornerShape = RoundedCornerShape(24.dp)
    val r20: RoundedCornerShape = RoundedCornerShape(20.dp)
    val r32: RoundedCornerShape = RoundedCornerShape(32.dp)
    /** Pillola o cerchio. */
    val full: RoundedCornerShape = CircleShape

    /** Solo angoli in alto (bottom sheet). */
    fun top(radius: Dp): RoundedCornerShape = RoundedCornerShape(topStart = radius, topEnd = radius)
}

/** Raggio intero sopra questa soglia = pillola (radius/full vale 9999). */
private val PillThreshold = 999.dp

/** Forma per un raggio della scala; 9999 (full) diventa una pillola. */
fun Dp.toCdsShape(): Shape = when {
    this <= 0.dp -> RectangleShape
    this >= PillThreshold -> CircleShape
    else -> RoundedCornerShape(this)
}

/**
 * Raggio concentrico del figlio che tocca un angolo del genitore (reference/raggi.md).
 *
 * R_interno = max(0, R_esterno - P - B), poi:
 * - arrotondato per difetto al token piu vicino della scala (0, 4, 6, 8, 12, 16, 20, 24, 32), mai per eccesso;
 * - sotto 3 dp diventa 0;
 * - se il genitore e una pillola (full), anche il figlio e full (pillola dentro pillola).
 *
 * Se padding >= outer gli angoli sono indipendenti: la funzione restituisce 0, che e giusto solo per
 * contenuti a filo. Negli altri casi il figlio usa il raggio del proprio componente.
 *
 * Esempi: concentricRadius(16.dp, 8.dp) = 8.dp; concentricRadius(24.dp, 12.dp) = 12.dp;
 * concentricRadius(16.dp, 8.dp, 1.dp) = 6.dp (7 arrotondato per difetto); concentricRadius(12.dp, 10.dp) = 0.dp.
 *
 * @param snapToScale false restituisce il valore esatto (sempre con la soglia dei 3 dp).
 */
fun concentricRadius(outer: Dp, padding: Dp, border: Dp = 0.dp, snapToScale: Boolean = true): Dp {
    if (outer >= PillThreshold) return 9999.dp
    val raw = (outer - padding - border).coerceAtLeast(0.dp)
    if (raw < 3.dp) return 0.dp
    val inner = raw.coerceAtMost(outer)
    if (!snapToScale) return inner
    return CdsRadius().scale.lastOrNull { it <= inner } ?: 0.dp
}

/** Raggio esterno necessario per contenere un figlio di raggio [inner] con padding e bordo dati. */
fun outerRadiusFor(inner: Dp, padding: Dp, border: Dp = 0.dp): Dp = inner + padding + border
