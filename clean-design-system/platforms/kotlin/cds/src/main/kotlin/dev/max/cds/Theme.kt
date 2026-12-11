package dev.max.cds

import androidx.compose.animation.core.CubicBezierEasing
import androidx.compose.animation.core.Easing
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.ColorScheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Shapes
import androidx.compose.material3.Typography
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.Immutable
import androidx.compose.runtime.ReadOnlyComposable
import androidx.compose.runtime.remember
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp

/** Modo del tema. System segue il sistema: Light o Dark. */
enum class CdsThemeMode { System, Light, Dark, Graphite, Midnight }

/** Curve e durate da tokens.css (--ease, --ease-out, --dur-*). */
object CdsMotion {
    /** --ease: pannelli e sheet. */
    val Ease: Easing = CubicBezierEasing(0.32f, 0.72f, 0f, 1f)
    /** --ease-out: hover, pressione, colori. */
    val EaseOut: Easing = CubicBezierEasing(0.23f, 1f, 0.32f, 1f)
    const val DurationFast: Int = 150
    const val DurationBase: Int = 250
    const val DurationSlow: Int = 350
    /** Scala dei bottoni premuti. */
    const val PressedScale: Float = 0.97f
}

/**
 * Elevazioni approssimate per Modifier.shadow (le ombre CSS a piu strati non hanno un equivalente esatto).
 * In scuro le ombre basse diventano un bordo sottile: vedi [CdsCard].
 */
@Immutable
data class CdsElevation(
    val level1: Dp = 2.dp,
    val level2: Dp = 4.dp,
    val level3: Dp = 8.dp,
    val level4: Dp = 16.dp,
    val level5: Dp = 24.dp,
    val level6: Dp = 32.dp,
)

val LocalCdsColors = staticCompositionLocalOf { LightCdsColors }
val LocalCdsSpacing = staticCompositionLocalOf { CdsSpacing() }
val LocalCdsRadius = staticCompositionLocalOf { CdsRadius() }
val LocalCdsControl = staticCompositionLocalOf { CdsControl() }
val LocalCdsElevation = staticCompositionLocalOf { CdsElevation() }
val LocalCdsTypography = staticCompositionLocalOf { CdsTypography.Default }
val LocalCdsIsDark = staticCompositionLocalOf { false }

/** Colori del modo indicato (System va risolto prima). */
fun cdsColorsFor(mode: CdsThemeMode, systemDark: Boolean = false): CdsColors = when (mode) {
    CdsThemeMode.System -> if (systemDark) DarkCdsColors else LightCdsColors
    CdsThemeMode.Light -> LightCdsColors
    CdsThemeMode.Dark -> DarkCdsColors
    CdsThemeMode.Graphite -> GraphiteCdsColors
    CdsThemeMode.Midnight -> MidnightCdsColors
}

/** True per Dark e Midnight (e System in scuro). */
fun CdsThemeMode.isDark(systemDark: Boolean): Boolean = when (this) {
    CdsThemeMode.System -> systemDark
    CdsThemeMode.Dark, CdsThemeMode.Midnight -> true
    CdsThemeMode.Light, CdsThemeMode.Graphite -> false
}

/** Mappa i token sul ColorScheme di Material 3, cosi anche i componenti Material seguono il tema. */
fun CdsColors.toMaterialColorScheme(dark: Boolean): ColorScheme {
    val scrim = Color(0xFF000000).copy(alpha = 0.32f)
    return if (dark) {
        darkColorScheme(
            primary = accentHighEm,
            onPrimary = textOnAccent,
            primaryContainer = accentLowEm,
            onPrimaryContainer = accentMedEm,
            inversePrimary = accentMedEm,
            secondary = textMedEm,
            onSecondary = surfaceSpecialL0D1,
            secondaryContainer = surfaceSpecialL2D3,
            onSecondaryContainer = textHighEm,
            tertiary = indigoHighEm,
            onTertiary = textOnAccent,
            tertiaryContainer = indigoLowEm,
            onTertiaryContainer = indigoMedEm,
            background = surfaceSpecialL1D0,
            onBackground = textHighEm,
            surface = surfaceSpecialL0D1,
            onSurface = textHighEm,
            surfaceVariant = surfaceSpecialL2D3,
            onSurfaceVariant = textMedEm,
            surfaceTint = surfaceSpecialL0D1,
            inverseSurface = textHighEm,
            inverseOnSurface = textInverse,
            error = dangerHighEm,
            onError = textOnAccent,
            errorContainer = dangerLowEm,
            onErrorContainer = dangerMedEm,
            outline = borderMedEm,
            outlineVariant = borderLowEm,
            scrim = scrim,
            surfaceBright = surfaceSpecialL0D2,
            surfaceContainer = surfaceSpecialL0D2,
            surfaceContainerHigh = surfaceSpecialL0D2,
            surfaceContainerHighest = surfaceSpecialL2D3,
            surfaceContainerLow = surfaceSpecialL0D1,
            surfaceContainerLowest = surfaceSpecialL1D0,
            surfaceDim = surfaceSpecialL1D0,
        )
    } else {
        lightColorScheme(
            primary = accentHighEm,
            onPrimary = textOnAccent,
            primaryContainer = accentLowEm,
            onPrimaryContainer = accentMedEm,
            inversePrimary = accentMedEm,
            secondary = textMedEm,
            onSecondary = surfaceSpecialL0D1,
            secondaryContainer = surfaceSpecialL2D3,
            onSecondaryContainer = textHighEm,
            tertiary = indigoHighEm,
            onTertiary = textOnAccent,
            tertiaryContainer = indigoLowEm,
            onTertiaryContainer = indigoMedEm,
            background = surfaceSpecialL1D0,
            onBackground = textHighEm,
            surface = surfaceSpecialL0D1,
            onSurface = textHighEm,
            surfaceVariant = surfaceSpecialL2D3,
            onSurfaceVariant = textMedEm,
            surfaceTint = surfaceSpecialL0D1,
            inverseSurface = textHighEm,
            inverseOnSurface = textInverse,
            error = dangerHighEm,
            onError = textOnAccent,
            errorContainer = dangerLowEm,
            onErrorContainer = dangerMedEm,
            outline = borderMedEm,
            outlineVariant = borderLowEm,
            scrim = scrim,
            surfaceBright = surfaceSpecialL0D2,
            surfaceContainer = surfaceSpecialL0D2,
            surfaceContainerHigh = surfaceSpecialL0D2,
            surfaceContainerHighest = surfaceSpecialL2D3,
            surfaceContainerLow = surfaceSpecialL0D1,
            surfaceContainerLowest = surfaceSpecialL0D1,
            surfaceDim = surfaceSpecialL1D0,
        )
    }
}

/** Mappa gli stili CDS sulla Typography di Material 3. */
fun CdsTypography.toMaterialTypography(): Typography = Typography(
    displayLarge = hero,
    displayMedium = titleLarge,
    displaySmall = title1,
    headlineLarge = titleLarge,
    headlineMedium = title1,
    headlineSmall = title2,
    titleLarge = title3,
    titleMedium = headline,
    titleSmall = subheadEmphasized,
    bodyLarge = body,
    bodyMedium = subhead,
    bodySmall = footnote,
    labelLarge = subheadEmphasized,
    labelMedium = footnoteEmphasized,
    labelSmall = caption,
)

/** Mappa i raggi CDS sulle Shapes di Material 3. */
fun CdsRadius.toMaterialShapes(): Shapes = Shapes(
    extraSmall = RoundedCornerShape(xs),
    small = RoundedCornerShape(md),
    medium = RoundedCornerShape(lg),
    large = RoundedCornerShape(xl),
    extraLarge = RoundedCornerShape(xxl),
)

/**
 * Tema Clean Design System. Avvolge MaterialTheme, quindi i componenti Material 3 usano gli stessi colori.
 *
 * @param mode System segue il sistema (isSystemInDarkTheme), gli altri forzano un tema.
 * @param useGeist false usa i font di sistema anche se Geist e in res/font.
 * @param colors per sovrascrivere i colori del modo (per esempio in un test).
 */
@Composable
fun CdsTheme(
    mode: CdsThemeMode = CdsThemeMode.System,
    useGeist: Boolean = true,
    colors: CdsColors? = null,
    content: @Composable () -> Unit,
) {
    val systemDark = isSystemInDarkTheme()
    val dark = mode.isDark(systemDark)
    val resolvedColors = colors ?: cdsColorsFor(mode, systemDark)
    val typography = rememberCdsTypography(useGeist)
    val radius = remember { CdsRadius() }
    val colorScheme = remember(resolvedColors, dark) { resolvedColors.toMaterialColorScheme(dark) }
    val materialTypography = remember(typography) { typography.toMaterialTypography() }
    val shapes = remember(radius) { radius.toMaterialShapes() }

    CompositionLocalProvider(
        LocalCdsColors provides resolvedColors,
        LocalCdsSpacing provides CdsSpacing(),
        LocalCdsRadius provides radius,
        LocalCdsControl provides CdsControl(),
        LocalCdsElevation provides CdsElevation(),
        LocalCdsTypography provides typography,
        LocalCdsIsDark provides dark,
    ) {
        MaterialTheme(
            colorScheme = colorScheme,
            typography = materialTypography,
            shapes = shapes,
            content = content,
        )
    }
}

/** Accesso ai token del tema corrente: `CdsTheme.colors.textHighEm`, `CdsTheme.spacing.space16`. */
object CdsTheme {
    val colors: CdsColors
        @Composable @ReadOnlyComposable get() = LocalCdsColors.current
    val spacing: CdsSpacing
        @Composable @ReadOnlyComposable get() = LocalCdsSpacing.current
    val radius: CdsRadius
        @Composable @ReadOnlyComposable get() = LocalCdsRadius.current
    val control: CdsControl
        @Composable @ReadOnlyComposable get() = LocalCdsControl.current
    val elevation: CdsElevation
        @Composable @ReadOnlyComposable get() = LocalCdsElevation.current
    val typography: CdsTypography
        @Composable @ReadOnlyComposable get() = LocalCdsTypography.current
    val isDark: Boolean
        @Composable @ReadOnlyComposable get() = LocalCdsIsDark.current
    val motion: CdsMotion get() = CdsMotion
}
