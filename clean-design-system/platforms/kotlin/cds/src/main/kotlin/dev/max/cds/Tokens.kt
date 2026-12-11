// GENERATO da scripts/generate.py a partire da tokens.json. Non modificare a mano.
// Fonte: Clean Design System v3, https://www.figma.com/design/MRBGmYjtBQ1SakMNC7Bjz2
// Nomi: variabile Figma in lowerCamelCase (text/high_em -> textHighEm), uguali alla code syntax Android.
@file:Suppress("MagicNumber")

package dev.max.cds

import androidx.compose.runtime.Immutable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp

/** Colori semantici del tema. Accesso: `CdsTheme.colors.textHighEm`. */
@Immutable
data class CdsColors(
    /** Figma `surface/special/l1-d0`, CSS `--surface-special-l1-d0` */
    val surfaceSpecialL1D0: Color,
    /** Figma `surface/special/l0-d1`, CSS `--surface-special-l0-d1` */
    val surfaceSpecialL0D1: Color,
    /** Figma `surface/special/l0-d2`, CSS `--surface-special-l0-d2` */
    val surfaceSpecialL0D2: Color,
    /** Figma `surface/special/l2-d3`, CSS `--surface-special-l2-d3` */
    val surfaceSpecialL2D3: Color,
    /** Figma `surface/special/l3-d4`, CSS `--surface-special-l3-d4` */
    val surfaceSpecialL3D4: Color,
    /** Figma `accent/high_em`, CSS `--accent-high-em` */
    val accentHighEm: Color,
    /** Figma `accent/high_em_hover`, CSS `--accent-high-em-hover` */
    val accentHighEmHover: Color,
    /** Figma `surface/glass`, CSS `--surface-glass` */
    val surfaceGlass: Color,
    /** Figma `success/high_em`, CSS `--success-high-em` */
    val successHighEm: Color,
    /** Figma `text/high_em`, CSS `--text-high-em` */
    val textHighEm: Color,
    /** Figma `text/med_em`, CSS `--text-med-em` */
    val textMedEm: Color,
    /** Figma `text/low_em`, CSS `--text-low-em` */
    val textLowEm: Color,
    /** Figma `accent/med_em`, CSS `--accent-med-em` */
    val accentMedEm: Color,
    /** Figma `text/on_accent`, CSS `--text-on-accent` */
    val textOnAccent: Color,
    /** Figma `border/low_em`, CSS `--border-low-em` */
    val borderLowEm: Color,
    /** Figma `border/med_em`, CSS `--border-med-em` */
    val borderMedEm: Color,
    /** Figma `border/focus`, CSS `--border-focus` */
    val borderFocus: Color,
    /** Figma `success/low_em`, CSS `--success-low-em` */
    val successLowEm: Color,
    /** Figma `success/med_em`, CSS `--success-med-em` */
    val successMedEm: Color,
    /** Figma `warning/low_em`, CSS `--warning-low-em` */
    val warningLowEm: Color,
    /** Figma `warning/med_em`, CSS `--warning-med-em` */
    val warningMedEm: Color,
    /** Figma `danger/low_em`, CSS `--danger-low-em` */
    val dangerLowEm: Color,
    /** Figma `danger/med_em`, CSS `--danger-med-em` */
    val dangerMedEm: Color,
    /** Figma `info/low_em`, CSS `--info-low-em` */
    val infoLowEm: Color,
    /** Figma `info/med_em`, CSS `--info-med-em` */
    val infoMedEm: Color,
    /** Figma `indigo/low_em`, CSS `--indigo-low-em` */
    val indigoLowEm: Color,
    /** Figma `indigo/med_em`, CSS `--indigo-med-em` */
    val indigoMedEm: Color,
    /** Figma `chart/1`, CSS `--chart-1` */
    val chart1: Color,
    /** Figma `chart/2`, CSS `--chart-2` */
    val chart2: Color,
    /** Figma `chart/3`, CSS `--chart-3` */
    val chart3: Color,
    /** Figma `chart/4`, CSS `--chart-4` */
    val chart4: Color,
    /** Figma `chart/5`, CSS `--chart-5` */
    val chart5: Color,
    /** Figma `chart/6`, CSS `--chart-6` */
    val chart6: Color,
    /** Figma `chart/grid`, CSS `--chart-grid` */
    val chartGrid: Color,
    /** Figma `surface/s0`, CSS `--surface-s0` */
    val surfaceS0: Color,
    /** Figma `surface/s1`, CSS `--surface-s1` */
    val surfaceS1: Color,
    /** Figma `surface/s2`, CSS `--surface-s2` */
    val surfaceS2: Color,
    /** Figma `surface/s3`, CSS `--surface-s3` */
    val surfaceS3: Color,
    /** Figma `surface/s4`, CSS `--surface-s4` */
    val surfaceS4: Color,
    /** Figma `surface/s5`, CSS `--surface-s5` */
    val surfaceS5: Color,
    /** Figma `border/high_em`, CSS `--border-high-em` */
    val borderHighEm: Color,
    /** Figma `accent/low_em`, CSS `--accent-low-em` */
    val accentLowEm: Color,
    /** Figma `warning/high_em`, CSS `--warning-high-em` */
    val warningHighEm: Color,
    /** Figma `danger/high_em`, CSS `--danger-high-em` */
    val dangerHighEm: Color,
    /** Figma `info/high_em`, CSS `--info-high-em` */
    val infoHighEm: Color,
    /** Figma `indigo/high_em`, CSS `--indigo-high-em` */
    val indigoHighEm: Color,
    /** Figma `text/inverse`, CSS `--text-inverse` */
    val textInverse: Color,
)

/** Tema light. */
val LightCdsColors: CdsColors = CdsColors(
    surfaceSpecialL1D0 = Color(0xFFF5F5F7), // #F5F5F7
    surfaceSpecialL0D1 = Color(0xFFFFFFFF), // #FFFFFF
    surfaceSpecialL0D2 = Color(0xFFFFFFFF), // #FFFFFF
    surfaceSpecialL2D3 = Color(0xFFE8E8ED), // #E8E8ED
    surfaceSpecialL3D4 = Color(0xFFDCDCE1), // #DCDCE1
    accentHighEm = Color(0xFF0071E3), // #0071E3
    accentHighEmHover = Color(0xFF0077ED), // #0077ED
    surfaceGlass = Color(0xFFFFFFFF).copy(alpha = 0.72f), // rgba(255, 255, 255, 0.72)
    successHighEm = Color(0xFF34C759), // #34C759
    textHighEm = Color(0xFF1D1D1F), // #1D1D1F
    textMedEm = Color(0xFF636366), // #636366
    textLowEm = Color(0xFFA1A1A6), // #A1A1A6
    accentMedEm = Color(0xFF0066CC), // #0066CC
    textOnAccent = Color(0xFFFFFFFF), // #FFFFFF
    borderLowEm = Color(0xFFD2D2D7), // #D2D2D7
    borderMedEm = Color(0xFFA1A1A6), // #A1A1A6
    borderFocus = Color(0xFF0071E3), // #0071E3
    successLowEm = Color(0xFFE3F5E7), // #E3F5E7
    successMedEm = Color(0xFF1E7B34), // #1E7B34
    warningLowEm = Color(0xFFFFF0DB), // #FFF0DB
    warningMedEm = Color(0xFFA34A00), // #A34A00
    dangerLowEm = Color(0xFFFFE8E6), // #FFE8E6
    dangerMedEm = Color(0xFFC4000F), // #C4000F
    infoLowEm = Color(0xFFE3EFFC), // #E3EFFC
    infoMedEm = Color(0xFF0066CC), // #0066CC
    indigoLowEm = Color(0xFFECECFB), // #ECECFB
    indigoMedEm = Color(0xFF4F4CC9), // #4F4CC9
    chart1 = Color(0xFF0071E3), // #0071E3
    chart2 = Color(0xFF5E5CE6), // #5E5CE6
    chart3 = Color(0xFF30B0C7), // #30B0C7
    chart4 = Color(0xFF34C759), // #34C759
    chart5 = Color(0xFFFF9500), // #FF9500
    chart6 = Color(0xFFFF2D55), // #FF2D55
    chartGrid = Color(0xFFE8E8ED), // #E8E8ED
    surfaceS0 = Color(0xFFFFFFFF), // #FFFFFF
    surfaceS1 = Color(0xFFF5F5F7), // #F5F5F7
    surfaceS2 = Color(0xFFE8E8ED), // #E8E8ED
    surfaceS3 = Color(0xFFDCDCE1), // #DCDCE1
    surfaceS4 = Color(0xFFD2D2D7), // #D2D2D7
    surfaceS5 = Color(0xFFAEAEB2), // #AEAEB2
    borderHighEm = Color(0xFF1D1D1F), // #1D1D1F
    accentLowEm = Color(0xFFE3EFFC), // #E3EFFC
    warningHighEm = Color(0xFFFF9500), // #FF9500
    dangerHighEm = Color(0xFFFF3B30), // #FF3B30
    infoHighEm = Color(0xFF0071E3), // #0071E3
    indigoHighEm = Color(0xFF5E5CE6), // #5E5CE6
    textInverse = Color(0xFFFFFFFF), // #FFFFFF
)

/** Tema dark. */
val DarkCdsColors: CdsColors = CdsColors(
    surfaceSpecialL1D0 = Color(0xFF000000), // #000000
    surfaceSpecialL0D1 = Color(0xFF1C1C1E), // #1C1C1E
    surfaceSpecialL0D2 = Color(0xFF2C2C2E), // #2C2C2E
    surfaceSpecialL2D3 = Color(0xFF3A3A3C), // #3A3A3C
    surfaceSpecialL3D4 = Color(0xFF48484A), // #48484A
    accentHighEm = Color(0xFF0071E3), // #0071E3
    accentHighEmHover = Color(0xFF147CE5), // #147CE5
    surfaceGlass = Color(0xFF1D1D1F).copy(alpha = 0.72f), // rgba(29, 29, 31, 0.72)
    successHighEm = Color(0xFF30D158), // #30D158
    textHighEm = Color(0xFFF5F5F7), // #F5F5F7
    textMedEm = Color(0xFFAEAEB2), // #AEAEB2
    textLowEm = Color(0xFF636366), // #636366
    accentMedEm = Color(0xFF3D9FFF), // #3D9FFF
    textOnAccent = Color(0xFFFFFFFF), // #FFFFFF
    borderLowEm = Color(0xFF38383A), // #38383A
    borderMedEm = Color(0xFF636366), // #636366
    borderFocus = Color(0xFF3D9FFF), // #3D9FFF
    successLowEm = Color(0xFF1F3A26), // #1F3A26
    successMedEm = Color(0xFF34D260), // #34D260
    warningLowEm = Color(0xFF42321A), // #42321A
    warningMedEm = Color(0xFFFFA424), // #FFA424
    dangerLowEm = Color(0xFF432424), // #432424
    dangerMedEm = Color(0xFFFF6E66), // #FF6E66
    infoLowEm = Color(0xFF172C43), // #172C43
    infoMedEm = Color(0xFF3D9FFF), // #3D9FFF
    indigoLowEm = Color(0xFF2A2945), // #2A2945
    indigoMedEm = Color(0xFF9592FF), // #9592FF
    chart1 = Color(0xFF3D9FFF), // #3D9FFF
    chart2 = Color(0xFF9592FF), // #9592FF
    chart3 = Color(0xFF5AC8DA), // #5AC8DA
    chart4 = Color(0xFF30D158), // #30D158
    chart5 = Color(0xFFFF9F0A), // #FF9F0A
    chart6 = Color(0xFFFF375F), // #FF375F
    chartGrid = Color(0xFF2C2C2E), // #2C2C2E
    surfaceS0 = Color(0xFF000000), // #000000
    surfaceS1 = Color(0xFF1C1C1E), // #1C1C1E
    surfaceS2 = Color(0xFF2C2C2E), // #2C2C2E
    surfaceS3 = Color(0xFF3A3A3C), // #3A3A3C
    surfaceS4 = Color(0xFF48484A), // #48484A
    surfaceS5 = Color(0xFF636366), // #636366
    borderHighEm = Color(0xFFF5F5F7), // #F5F5F7
    accentLowEm = Color(0xFF172C43), // #172C43
    warningHighEm = Color(0xFFFF9F0A), // #FF9F0A
    dangerHighEm = Color(0xFFFF6E66), // #FF6E66
    infoHighEm = Color(0xFF3D9FFF), // #3D9FFF
    indigoHighEm = Color(0xFF9592FF), // #9592FF
    textInverse = Color(0xFF1D1D1F), // #1D1D1F
)

/** Tema graphite. */
val GraphiteCdsColors: CdsColors = CdsColors(
    surfaceSpecialL1D0 = Color(0xFFF5F5F7), // #F5F5F7
    surfaceSpecialL0D1 = Color(0xFFFFFFFF), // #FFFFFF
    surfaceSpecialL0D2 = Color(0xFFFFFFFF), // #FFFFFF
    surfaceSpecialL2D3 = Color(0xFFE8E8ED), // #E8E8ED
    surfaceSpecialL3D4 = Color(0xFFDCDCE1), // #DCDCE1
    accentHighEm = Color(0xFF1D1D1F), // #1D1D1F
    accentHighEmHover = Color(0xFF48484A), // #48484A
    surfaceGlass = Color(0xFFFFFFFF).copy(alpha = 0.72f), // rgba(255, 255, 255, 0.72)
    successHighEm = Color(0xFF34C759), // #34C759
    textHighEm = Color(0xFF1D1D1F), // #1D1D1F
    textMedEm = Color(0xFF636366), // #636366
    textLowEm = Color(0xFFA1A1A6), // #A1A1A6
    accentMedEm = Color(0xFF1D1D1F), // #1D1D1F
    textOnAccent = Color(0xFFFFFFFF), // #FFFFFF
    borderLowEm = Color(0xFFD2D2D7), // #D2D2D7
    borderMedEm = Color(0xFFA1A1A6), // #A1A1A6
    borderFocus = Color(0xFF636366), // #636366
    successLowEm = Color(0xFFE3F5E7), // #E3F5E7
    successMedEm = Color(0xFF1E7B34), // #1E7B34
    warningLowEm = Color(0xFFFFF0DB), // #FFF0DB
    warningMedEm = Color(0xFFA34A00), // #A34A00
    dangerLowEm = Color(0xFFFFE8E6), // #FFE8E6
    dangerMedEm = Color(0xFFC4000F), // #C4000F
    infoLowEm = Color(0xFFE3EFFC), // #E3EFFC
    infoMedEm = Color(0xFF0066CC), // #0066CC
    indigoLowEm = Color(0xFFECECFB), // #ECECFB
    indigoMedEm = Color(0xFF4F4CC9), // #4F4CC9
    chart1 = Color(0xFF1D1D1F), // #1D1D1F
    chart2 = Color(0xFF5E5CE6), // #5E5CE6
    chart3 = Color(0xFF30B0C7), // #30B0C7
    chart4 = Color(0xFF34C759), // #34C759
    chart5 = Color(0xFFFF9500), // #FF9500
    chart6 = Color(0xFFFF2D55), // #FF2D55
    chartGrid = Color(0xFFE8E8ED), // #E8E8ED
    surfaceS0 = Color(0xFFFFFFFF), // #FFFFFF
    surfaceS1 = Color(0xFFF5F5F7), // #F5F5F7
    surfaceS2 = Color(0xFFE8E8ED), // #E8E8ED
    surfaceS3 = Color(0xFFDCDCE1), // #DCDCE1
    surfaceS4 = Color(0xFFD2D2D7), // #D2D2D7
    surfaceS5 = Color(0xFFAEAEB2), // #AEAEB2
    borderHighEm = Color(0xFF1D1D1F), // #1D1D1F
    accentLowEm = Color(0xFFE8E8ED), // #E8E8ED
    warningHighEm = Color(0xFFFF9500), // #FF9500
    dangerHighEm = Color(0xFFFF3B30), // #FF3B30
    infoHighEm = Color(0xFF0071E3), // #0071E3
    indigoHighEm = Color(0xFF5E5CE6), // #5E5CE6
    textInverse = Color(0xFFFFFFFF), // #FFFFFF
)

/** Tema midnight. */
val MidnightCdsColors: CdsColors = CdsColors(
    surfaceSpecialL1D0 = Color(0xFF000000), // #000000
    surfaceSpecialL0D1 = Color(0xFF1C1C1E), // #1C1C1E
    surfaceSpecialL0D2 = Color(0xFF2C2C2E), // #2C2C2E
    surfaceSpecialL2D3 = Color(0xFF3A3A3C), // #3A3A3C
    surfaceSpecialL3D4 = Color(0xFF48484A), // #48484A
    accentHighEm = Color(0xFFF5F5F7), // #F5F5F7
    accentHighEmHover = Color(0xFFAEAEB2), // #AEAEB2
    surfaceGlass = Color(0xFF1D1D1F).copy(alpha = 0.72f), // rgba(29, 29, 31, 0.72)
    successHighEm = Color(0xFF30D158), // #30D158
    textHighEm = Color(0xFFF5F5F7), // #F5F5F7
    textMedEm = Color(0xFFAEAEB2), // #AEAEB2
    textLowEm = Color(0xFF636366), // #636366
    accentMedEm = Color(0xFFF5F5F7), // #F5F5F7
    textOnAccent = Color(0xFF1D1D1F), // #1D1D1F
    borderLowEm = Color(0xFF38383A), // #38383A
    borderMedEm = Color(0xFF636366), // #636366
    borderFocus = Color(0xFFAEAEB2), // #AEAEB2
    successLowEm = Color(0xFF1F3A26), // #1F3A26
    successMedEm = Color(0xFF34D260), // #34D260
    warningLowEm = Color(0xFF42321A), // #42321A
    warningMedEm = Color(0xFFFFA424), // #FFA424
    dangerLowEm = Color(0xFF432424), // #432424
    dangerMedEm = Color(0xFFFF6E66), // #FF6E66
    infoLowEm = Color(0xFF172C43), // #172C43
    infoMedEm = Color(0xFF3D9FFF), // #3D9FFF
    indigoLowEm = Color(0xFF2A2945), // #2A2945
    indigoMedEm = Color(0xFF9592FF), // #9592FF
    chart1 = Color(0xFFF5F5F7), // #F5F5F7
    chart2 = Color(0xFF9592FF), // #9592FF
    chart3 = Color(0xFF5AC8DA), // #5AC8DA
    chart4 = Color(0xFF30D158), // #30D158
    chart5 = Color(0xFFFF9F0A), // #FF9F0A
    chart6 = Color(0xFFFF375F), // #FF375F
    chartGrid = Color(0xFF2C2C2E), // #2C2C2E
    surfaceS0 = Color(0xFF000000), // #000000
    surfaceS1 = Color(0xFF1C1C1E), // #1C1C1E
    surfaceS2 = Color(0xFF2C2C2E), // #2C2C2E
    surfaceS3 = Color(0xFF3A3A3C), // #3A3A3C
    surfaceS4 = Color(0xFF48484A), // #48484A
    surfaceS5 = Color(0xFF636366), // #636366
    borderHighEm = Color(0xFFF5F5F7), // #F5F5F7
    accentLowEm = Color(0xFF2C2C2E), // #2C2C2E
    warningHighEm = Color(0xFFFF9F0A), // #FF9F0A
    dangerHighEm = Color(0xFFFF6E66), // #FF6E66
    infoHighEm = Color(0xFF3D9FFF), // #3D9FFF
    indigoHighEm = Color(0xFF9592FF), // #9592FF
    textInverse = Color(0xFF1D1D1F), // #1D1D1F
)

/** Scala degli spazi. Accesso: `CdsTheme.spacing.space16`. */
@Immutable
data class CdsSpacing(
    val space2: Dp = 2.dp,
    val space4: Dp = 4.dp,
    val space8: Dp = 8.dp,
    val space12: Dp = 12.dp,
    val space16: Dp = 16.dp,
    val space20: Dp = 20.dp,
    val space24: Dp = 24.dp,
    val space32: Dp = 32.dp,
    val space40: Dp = 40.dp,
    val space48: Dp = 48.dp,
    val space64: Dp = 64.dp,
    val space80: Dp = 80.dp,
)

/** Scala dei raggi. 20 e 32 solo come risultato di un calcolo concentrico. Accesso: `CdsTheme.radius.xl`. */
@Immutable
data class CdsRadius(
    /** Figma `radius/none` */
    val none: Dp = 0.dp,
    /** Figma `radius/xs` */
    val xs: Dp = 4.dp,
    /** Figma `radius/sm` */
    val sm: Dp = 6.dp,
    /** Figma `radius/md` */
    val md: Dp = 8.dp,
    /** Figma `radius/lg` */
    val lg: Dp = 12.dp,
    /** Figma `radius/xl` */
    val xl: Dp = 16.dp,
    /** Figma `radius/2xl` */
    val xxl: Dp = 24.dp,
    /** Figma `radius/20` */
    val r20: Dp = 20.dp,
    /** Figma `radius/32` */
    val r32: Dp = 32.dp,
    /** Figma `radius/full` */
    val full: Dp = 9999.dp,
) {
    /** Valori della scala in ordine crescente, senza `full`. Usati per lo snap di [concentricRadius]. */
    val scale: List<Dp> get() = listOf(0.dp, 4.dp, 6.dp, 8.dp, 12.dp, 16.dp, 20.dp, 24.dp, 32.dp)
}

/** Altezze dei controlli: 28 compatto, 36 standard, 44 touch e campi. */
@Immutable
data class CdsControl(
    val sm: Dp = 28.dp,
    val md: Dp = 36.dp,
    val lg: Dp = 44.dp,
)

/** Specifica di uno stile di testo: dimensione e interlinea in sp, peso, tracking in em. */
@Immutable
data class CdsTextSpec(val size: Float, val lineHeight: Float, val weight: Int, val letterSpacingEm: Float, val mono: Boolean = false)

/** Stili di testo da tokens.json (textStyles) e tracking dalle classi .t-* di tokens.css. */
object CdsTextSpecs {
    /** Figma `Display/Hero`, CSS `.t-hero` */
    val hero: CdsTextSpec = CdsTextSpec(56f, 60f, 600, -0.03f)
    /** Figma `Title/Large`, CSS `.t-title-lg` */
    val titleLarge: CdsTextSpec = CdsTextSpec(34f, 41f, 700, -0.02f)
    /** Figma `Title/1`, CSS `.t-title-1` */
    val title1: CdsTextSpec = CdsTextSpec(28f, 34f, 600, -0.015f)
    /** Figma `Title/2`, CSS `.t-title-2` */
    val title2: CdsTextSpec = CdsTextSpec(22f, 28f, 600, -0.01f)
    /** Figma `Title/3`, CSS `.t-title-3` */
    val title3: CdsTextSpec = CdsTextSpec(20f, 25f, 600, -0.01f)
    /** Figma `Text/Headline`, CSS `.t-headline` */
    val headline: CdsTextSpec = CdsTextSpec(17f, 22f, 600, -0.005f)
    /** Figma `Text/Body`, CSS `.t-body` */
    val body: CdsTextSpec = CdsTextSpec(17f, 24f, 400, -0.005f)
    /** Figma `Text/Callout`, CSS `.t-callout` */
    val callout: CdsTextSpec = CdsTextSpec(16f, 21f, 400, -0.003f)
    /** Figma `Text/Subhead`, CSS `.t-subhead` */
    val subhead: CdsTextSpec = CdsTextSpec(15f, 20f, 400, -0.002f)
    /** Figma `Text/Subhead Emphasized`, CSS `.t-subhead-e` */
    val subheadEmphasized: CdsTextSpec = CdsTextSpec(15f, 20f, 500, -0.002f)
    /** Figma `Text/Footnote`, CSS `.t-footnote` */
    val footnote: CdsTextSpec = CdsTextSpec(13f, 18f, 400, 0f)
    /** Figma `Text/Footnote Emphasized`, CSS `.t-footnote-e` */
    val footnoteEmphasized: CdsTextSpec = CdsTextSpec(13f, 18f, 500, 0f)
    /** Figma `Text/Caption`, CSS `.t-caption` */
    val caption: CdsTextSpec = CdsTextSpec(12f, 16f, 500, 0f)
    /** Figma `Mono/Numeric`, CSS `.t-numeric` */
    val numeric: CdsTextSpec = CdsTextSpec(15f, 20f, 500, 0f, mono = true)
}

/** Corner smoothing di Figma (non applicabile con RoundedCornerShape). */
const val CdsCornerSmoothing: Float = 0.6f
