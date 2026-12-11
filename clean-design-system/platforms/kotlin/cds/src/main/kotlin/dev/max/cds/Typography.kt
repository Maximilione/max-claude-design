package dev.max.cds

import android.annotation.SuppressLint
import android.content.Context
import androidx.compose.runtime.Composable
import androidx.compose.runtime.Immutable
import androidx.compose.runtime.remember
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.LineHeightStyle
import androidx.compose.ui.unit.em
import androidx.compose.ui.unit.sp

/**
 * Stili di testo del sistema, uguali agli stili Figma e alle classi `.t-*` del CSS.
 * Accesso: `CdsTheme.typography.headline`.
 */
@Immutable
data class CdsTypography(
    val hero: TextStyle,
    val titleLarge: TextStyle,
    val title1: TextStyle,
    val title2: TextStyle,
    val title3: TextStyle,
    val headline: TextStyle,
    val body: TextStyle,
    val callout: TextStyle,
    val subhead: TextStyle,
    val subheadEmphasized: TextStyle,
    val footnote: TextStyle,
    val footnoteEmphasized: TextStyle,
    val caption: TextStyle,
    /** Geist Mono 15/20, cifre tabellari. */
    val numeric: TextStyle,
) {
    companion object {
        /** Tipografia con i font di sistema: da usare se Geist non e installato o in test. */
        val Default: CdsTypography = cdsTypography(FontFamily.Default, FontFamily.Monospace)
    }
}

/** Interlinea centrata e senza spazio extra, come in CSS. */
private val CssLineHeight = LineHeightStyle(
    alignment = LineHeightStyle.Alignment.Center,
    trim = LineHeightStyle.Trim.None,
)

private fun CdsTextSpec.toTextStyle(sans: FontFamily, mono: FontFamily): TextStyle = TextStyle(
    fontFamily = if (this.mono) mono else sans,
    fontWeight = FontWeight(weight),
    fontSize = size.sp,
    lineHeight = lineHeight.sp,
    letterSpacing = letterSpacingEm.em,
    // Mono/Numeric usa cifre tabellari, come font-variant-numeric: tabular-nums
    fontFeatureSettings = if (this.mono) "tnum" else null,
    lineHeightStyle = CssLineHeight,
)

/** Costruisce la tipografia con le famiglie indicate. */
fun cdsTypography(sans: FontFamily, mono: FontFamily): CdsTypography = CdsTypography(
    hero = CdsTextSpecs.hero.toTextStyle(sans, mono),
    titleLarge = CdsTextSpecs.titleLarge.toTextStyle(sans, mono),
    title1 = CdsTextSpecs.title1.toTextStyle(sans, mono),
    title2 = CdsTextSpecs.title2.toTextStyle(sans, mono),
    title3 = CdsTextSpecs.title3.toTextStyle(sans, mono),
    headline = CdsTextSpecs.headline.toTextStyle(sans, mono),
    body = CdsTextSpecs.body.toTextStyle(sans, mono),
    callout = CdsTextSpecs.callout.toTextStyle(sans, mono),
    subhead = CdsTextSpecs.subhead.toTextStyle(sans, mono),
    subheadEmphasized = CdsTextSpecs.subheadEmphasized.toTextStyle(sans, mono),
    footnote = CdsTextSpecs.footnote.toTextStyle(sans, mono),
    footnoteEmphasized = CdsTextSpecs.footnoteEmphasized.toTextStyle(sans, mono),
    caption = CdsTextSpecs.caption.toTextStyle(sans, mono),
    numeric = CdsTextSpecs.numeric.toTextStyle(sans, mono),
)

/**
 * Famiglie Geist e Geist Mono lette da res/font.
 *
 * File attesi (Geist, licenza OFL): geist_regular, geist_medium, geist_semibold,
 * geist_bold, geist_mono_medium. Possono stare nel modulo cds o nell'app.
 *
 * Fallback documentato: i file sono cercati per nome a runtime, quindi il modulo compila
 * anche senza font. Se geist_regular manca si usa FontFamily.Default; se manca
 * geist_mono_medium si usa FontFamily.Monospace. I pesi mancanti vengono sintetizzati.
 */
class CdsFonts(val sans: FontFamily, val mono: FontFamily, val geistLoaded: Boolean) {
    companion object {
        @SuppressLint("DiscouragedApi") // lookup per nome: il modulo compila anche senza i file
        fun load(context: Context): CdsFonts {
            val res = context.resources
            val pkg = context.packageName
            fun id(name: String): Int = res.getIdentifier(name, "font", pkg)

            val sansFonts = listOf(
                "geist_regular" to FontWeight.Normal,
                "geist_medium" to FontWeight.Medium,
                "geist_semibold" to FontWeight.SemiBold,
                "geist_bold" to FontWeight.Bold,
            ).mapNotNull { (name, weight) -> id(name).takeIf { it != 0 }?.let { Font(it, weight) } }
            val hasRegular = id("geist_regular") != 0
            val sans = if (hasRegular) FontFamily(sansFonts) else FontFamily.Default

            val monoId = id("geist_mono_medium")
            val mono = if (monoId != 0) FontFamily(Font(monoId, FontWeight.Medium)) else FontFamily.Monospace
            return CdsFonts(sans, mono, hasRegular)
        }
    }
}

/**
 * Tipografia del tema.
 * @param useGeist false forza i font di sistema ([CdsTypography.Default]).
 */
@Composable
fun rememberCdsTypography(useGeist: Boolean = true): CdsTypography {
    if (!useGeist) return CdsTypography.Default
    val context = LocalContext.current
    return remember(context) {
        val fonts = CdsFonts.load(context)
        if (fonts.geistLoaded || fonts.mono != FontFamily.Monospace) {
            cdsTypography(fonts.sans, fonts.mono)
        } else {
            CdsTypography.Default
        }
    }
}
