package dev.max.cds

import androidx.compose.animation.animateColorAsState
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.tween
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.InteractionSource
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsFocusedAsState
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.RowScope
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.defaultMinSize
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.layout.wrapContentSize
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.selection.selectableGroup
import androidx.compose.foundation.selection.toggleable
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.Checkbox
import androidx.compose.material3.CheckboxColors
import androidx.compose.material3.CheckboxDefaults
import androidx.compose.material3.Icon
import androidx.compose.material3.Switch
import androidx.compose.material3.SwitchDefaults
import androidx.compose.material3.Text
import androidx.compose.material3.TriStateCheckbox
import androidx.compose.runtime.Composable
import androidx.compose.runtime.Immutable
import androidx.compose.runtime.ReadOnlyComposable
import androidx.compose.runtime.State
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.draw.scale
import androidx.compose.ui.draw.shadow
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.RoundRect
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.StrokeJoin
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.painter.Painter
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.semantics.ProgressBarRangeInfo
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.error
import androidx.compose.ui.semantics.progressBarRangeInfo
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.state.ToggleableState
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.VisualTransformation
import androidx.compose.ui.text.rememberTextMeasurer
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.text.drawText
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlin.math.floor
import kotlin.math.log10
import kotlin.math.min
import kotlin.math.pow
import kotlin.math.roundToInt

// ---------------------------------------------------------------------------------------------
// Toni e utilita
// ---------------------------------------------------------------------------------------------

/** Tono semantico condiviso da Tag, Feature Icon, Progress Bar. */
enum class CdsTone { Neutral, Accent, Info, Success, Warning, Danger, Indigo }

/** low = fondo tenue, med = testo e icone, high = pieno. */
@Immutable
data class CdsToneColors(val low: Color, val med: Color, val high: Color)

@Composable
@ReadOnlyComposable
fun cdsToneColors(tone: CdsTone): CdsToneColors {
    val c = CdsTheme.colors
    return when (tone) {
        CdsTone.Neutral -> CdsToneColors(c.surfaceSpecialL2D3, c.textHighEm, c.textMedEm)
        CdsTone.Accent -> CdsToneColors(c.accentLowEm, c.accentMedEm, c.accentHighEm)
        CdsTone.Info -> CdsToneColors(c.infoLowEm, c.infoMedEm, c.infoHighEm)
        CdsTone.Success -> CdsToneColors(c.successLowEm, c.successMedEm, c.successHighEm)
        CdsTone.Warning -> CdsToneColors(c.warningLowEm, c.warningMedEm, c.warningHighEm)
        CdsTone.Danger -> CdsToneColors(c.dangerLowEm, c.dangerMedEm, c.dangerHighEm)
        CdsTone.Indigo -> CdsToneColors(c.indigoLowEm, c.indigoMedEm, c.indigoHighEm)
    }
}

/** Scala 0.97 quando premuto, 150 ms con --ease-out. */
@Composable
private fun pressScale(source: InteractionSource, enabled: Boolean): State<Float> {
    val pressed by source.collectIsPressedAsState()
    return animateFloatAsState(
        targetValue = if (pressed && enabled) CdsMotion.PressedScale else 1f,
        animationSpec = tween(CdsMotion.DurationFast, easing = CdsMotion.EaseOut),
        label = "pressScale",
    )
}

private const val DisabledAlpha = 0.4f

// ---------------------------------------------------------------------------------------------
// Button, Icon Button, Toggle Button
// ---------------------------------------------------------------------------------------------

enum class CdsButtonStyle { Primary, Secondary, Plain, Destructive }

/** Sm 28, Md 36, Lg 44 di altezza. */
enum class CdsButtonSize { Sm, Md, Lg }

@Composable
private fun CdsButtonBase(
    onClick: () -> Unit,
    modifier: Modifier,
    style: CdsButtonStyle,
    size: CdsButtonSize,
    enabled: Boolean,
    iconOnly: Boolean,
    interactionSource: MutableInteractionSource?,
    content: @Composable RowScope.(contentColor: Color) -> Unit,
) {
    val c = CdsTheme.colors
    val control = CdsTheme.control
    val source = interactionSource ?: remember { MutableInteractionSource() }
    val pressed by source.collectIsPressedAsState()
    val scale by pressScale(source, enabled)
    val (bg, bgPressed, fg) = when (style) {
        CdsButtonStyle.Primary -> Triple(c.accentHighEm, c.accentHighEmHover, c.textOnAccent)
        CdsButtonStyle.Secondary -> Triple(c.surfaceSpecialL2D3, c.surfaceSpecialL3D4, c.accentMedEm)
        CdsButtonStyle.Plain -> Triple(Color.Transparent, c.surfaceSpecialL2D3, c.accentMedEm)
        CdsButtonStyle.Destructive -> Triple(c.dangerLowEm, c.dangerLowEm, c.dangerMedEm)
    }
    val container by animateColorAsState(
        targetValue = if (pressed && enabled) bgPressed else bg,
        animationSpec = tween(CdsMotion.DurationFast, easing = CdsMotion.EaseOut),
        label = "buttonBackground",
    )
    val height = when (size) {
        CdsButtonSize.Sm -> control.sm
        CdsButtonSize.Md -> control.md
        CdsButtonSize.Lg -> control.lg
    }
    val horizontalPadding = when (size) {
        CdsButtonSize.Sm -> 12.dp
        CdsButtonSize.Md -> 16.dp
        CdsButtonSize.Lg -> 20.dp
    }
    val gap = if (size == CdsButtonSize.Sm) 4.dp else 8.dp
    Row(
        modifier = modifier
            .graphicsLayer {
                scaleX = scale
                scaleY = scale
                alpha = if (enabled) 1f else DisabledAlpha
            }
            .height(height)
            .then(if (iconOnly) Modifier.width(height) else Modifier)
            .clip(CircleShape)
            .background(container)
            .clickable(
                interactionSource = source,
                indication = null,
                enabled = enabled,
                role = Role.Button,
                onClick = onClick,
            )
            .padding(horizontal = if (iconOnly) 0.dp else horizontalPadding),
        horizontalArrangement = Arrangement.spacedBy(gap, Alignment.CenterHorizontally),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        content(fg)
    }
}

@Composable
@ReadOnlyComposable
private fun buttonTextStyle(size: CdsButtonSize) = when (size) {
    CdsButtonSize.Sm -> CdsTheme.typography.footnoteEmphasized
    CdsButtonSize.Md -> CdsTheme.typography.subheadEmphasized
    CdsButtonSize.Lg -> CdsTheme.typography.headline
}

private fun buttonIconSize(size: CdsButtonSize): Dp = when (size) {
    CdsButtonSize.Sm -> 16.dp
    CdsButtonSize.Md -> 18.dp
    CdsButtonSize.Lg -> 20.dp
}

/** Bottone a pillola. Un solo Primary per vista. Testo con verbo ("Crea progetto"). */
@Composable
fun CdsButton(
    text: String,
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    style: CdsButtonStyle = CdsButtonStyle.Primary,
    size: CdsButtonSize = CdsButtonSize.Md,
    enabled: Boolean = true,
    leadingIcon: ImageVector? = null,
    interactionSource: MutableInteractionSource? = null,
) {
    CdsButtonBase(onClick, modifier, style, size, enabled, iconOnly = false, interactionSource) { fg ->
        if (leadingIcon != null) {
            Icon(leadingIcon, contentDescription = null, tint = fg, modifier = Modifier.size(buttonIconSize(size)))
        }
        Text(text, style = buttonTextStyle(size), color = fg, maxLines = 1, overflow = TextOverflow.Ellipsis)
    }
}

/** Bottone quadrato con sola icona. [contentDescription] obbligatorio. */
@Composable
fun CdsIconButton(
    icon: ImageVector,
    contentDescription: String,
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    style: CdsButtonStyle = CdsButtonStyle.Secondary,
    size: CdsButtonSize = CdsButtonSize.Md,
    enabled: Boolean = true,
    interactionSource: MutableInteractionSource? = null,
) {
    CdsButtonBase(onClick, modifier, style, size, enabled, iconOnly = true, interactionSource) { fg ->
        Icon(icon, contentDescription = contentDescription, tint = fg, modifier = Modifier.size(buttonIconSize(size) + 2.dp))
    }
}

/** Bottone che resta premuto: filtri e opzioni. */
@Composable
fun CdsToggleButton(
    text: String,
    pressed: Boolean,
    onPressedChange: (Boolean) -> Unit,
    modifier: Modifier = Modifier,
    small: Boolean = false,
    enabled: Boolean = true,
    leadingIcon: ImageVector? = null,
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    val source = remember { MutableInteractionSource() }
    val scale by pressScale(source, enabled)
    val bg = if (pressed) c.accentLowEm else c.surfaceSpecialL0D1
    val borderColor = if (pressed) c.accentHighEm else c.borderLowEm
    val fg = if (pressed) c.accentMedEm else c.textHighEm
    val iconTint = if (pressed) c.accentMedEm else c.textMedEm
    Row(
        modifier = modifier
            .graphicsLayer {
                scaleX = scale
                scaleY = scale
                alpha = if (enabled) 1f else DisabledAlpha
            }
            .height(if (small) CdsTheme.control.sm else CdsTheme.control.md)
            .clip(CircleShape)
            .background(bg)
            .border(1.dp, borderColor, CircleShape)
            .toggleable(
                value = pressed,
                interactionSource = source,
                indication = null,
                enabled = enabled,
                role = Role.Checkbox,
                onValueChange = onPressedChange,
            )
            .padding(horizontal = if (small) 12.dp else 16.dp),
        horizontalArrangement = Arrangement.spacedBy(6.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        if (leadingIcon != null) {
            Icon(leadingIcon, contentDescription = null, tint = iconTint, modifier = Modifier.size(16.dp))
        }
        Text(text, style = if (small) t.footnoteEmphasized else t.subheadEmphasized, color = fg, maxLines = 1)
    }
}

// ---------------------------------------------------------------------------------------------
// Tag, Chip, Avatar, Stat, Feature Icon
// ---------------------------------------------------------------------------------------------

/** Tag compatto. Accent usa i colori info, come .ui-tag--accent. [dot] per gli stati di flusso. */
@Composable
fun CdsTag(
    text: String,
    modifier: Modifier = Modifier,
    tone: CdsTone = CdsTone.Neutral,
    dot: Boolean = false,
) {
    val colors = cdsToneColors(if (tone == CdsTone.Accent) CdsTone.Info else tone)
    Row(
        modifier = modifier
            .clip(CdsShapes.xs)
            .background(colors.low)
            .padding(horizontal = 8.dp, vertical = 4.dp),
        horizontalArrangement = Arrangement.spacedBy(6.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        if (dot) Box(Modifier.size(6.dp).clip(CircleShape).background(colors.med))
        Text(text, style = CdsTheme.typography.caption, color = colors.med, maxLines = 1)
    }
}

/** Chip: filtro applicato o valore scelto, eliminabile con [onRemove]. */
@Composable
fun CdsChip(
    text: String,
    modifier: Modifier = Modifier,
    selected: Boolean = false,
    small: Boolean = false,
    onClick: (() -> Unit)? = null,
    onRemove: (() -> Unit)? = null,
    removeLabel: String = "Rimuovi $text",
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    val shape = if (small) CdsShapes.sm else CdsShapes.md
    val bg = if (selected) c.accentLowEm else c.surfaceSpecialL2D3
    val fg = if (selected) c.accentMedEm else c.textHighEm
    val startPad = if (small) 8.dp else 12.dp
    val endPad = when {
        onRemove == null -> startPad
        small -> 6.dp
        else -> 8.dp
    }
    Row(
        modifier = modifier
            .height(if (small) 28.dp else 32.dp)
            .clip(shape)
            .background(bg)
            .then(if (onClick != null) Modifier.clickable(role = Role.Button, onClick = onClick) else Modifier)
            .semantics { this.selected = selected }
            .padding(start = startPad, end = endPad),
        horizontalArrangement = Arrangement.spacedBy(6.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Text(text, style = if (small) t.footnoteEmphasized else t.subheadEmphasized, color = fg, maxLines = 1)
        if (onRemove != null) {
            Box(
                modifier = Modifier
                    .size(20.dp)
                    .clip(CircleShape)
                    .clickable(role = Role.Button, onClick = onRemove),
                contentAlignment = Alignment.Center,
            ) {
                Icon(
                    CdsIcons.Close,
                    contentDescription = removeLabel,
                    tint = fg.copy(alpha = 0.7f),
                    modifier = Modifier.size(14.dp),
                )
            }
        }
    }
}

/** Avatar a cerchio: 24, 32, 40 o 56. Iniziali o immagine. */
@Composable
fun CdsAvatar(
    initials: String,
    modifier: Modifier = Modifier,
    size: Dp = 32.dp,
    image: Painter? = null,
    contentDescription: String? = null,
) {
    val c = CdsTheme.colors
    val fontSize = (size.value * 0.4f).sp
    Box(
        modifier = modifier
            .size(size)
            .clip(CircleShape)
            .background(c.surfaceSpecialL3D4),
        contentAlignment = Alignment.Center,
    ) {
        if (image != null) {
            Image(image, contentDescription, Modifier.fillMaxSize(), contentScale = ContentScale.Crop)
        } else {
            Text(
                text = initials.take(2).uppercase(),
                style = CdsTheme.typography.footnoteEmphasized.copy(fontSize = fontSize, lineHeight = fontSize, letterSpacing = 0.sp),
                color = c.textHighEm,
                maxLines = 1,
            )
        }
    }
}

/** Valore e etichetta (Stat). */
@Composable
fun CdsStat(value: String, label: String, modifier: Modifier = Modifier) {
    Column(modifier, verticalArrangement = Arrangement.spacedBy(4.dp)) {
        Text(value, style = CdsTheme.typography.title2.copy(fontFeatureSettings = "tnum"), color = CdsTheme.colors.textHighEm)
        Text(label, style = CdsTheme.typography.footnote, color = CdsTheme.colors.textMedEm)
    }
}

/** Icona in riquadro tinto: 40 (raggio md) o 56 (raggio lg). */
@Composable
fun CdsFeatureIcon(
    icon: ImageVector,
    modifier: Modifier = Modifier,
    tone: CdsTone = CdsTone.Neutral,
    large: Boolean = false,
    contentDescription: String? = null,
) {
    val colors = cdsToneColors(tone)
    Box(
        modifier = modifier
            .size(if (large) 56.dp else 40.dp)
            .clip(if (large) CdsShapes.lg else CdsShapes.md)
            .background(colors.low),
        contentAlignment = Alignment.Center,
    ) {
        Icon(icon, contentDescription, tint = colors.med, modifier = Modifier.size(if (large) 28.dp else 20.dp))
    }
}

// ---------------------------------------------------------------------------------------------
// Card, Alert, Info Note
// ---------------------------------------------------------------------------------------------

/**
 * Card: piatta con bordo (default) o sollevata con ombra. Raggio xl, padding 20.
 * In scuro l'ombra bassa diventa un bordo sottile, come --elevation-1. Mai card dentro card.
 */
@Composable
fun CdsCard(
    modifier: Modifier = Modifier,
    raised: Boolean = false,
    contentPadding: Dp = 20.dp,
    verticalSpacing: Dp = 8.dp,
    onClick: (() -> Unit)? = null,
    content: @Composable ColumnScope.() -> Unit,
) {
    val c = CdsTheme.colors
    val shape = CdsShapes.xl
    val frame = when {
        !raised -> Modifier.border(1.dp, c.borderLowEm, shape)
        CdsTheme.isDark -> Modifier.border(1.dp, Color.White.copy(alpha = 0.04f), shape)
        else -> Modifier.shadow(CdsTheme.elevation.level1, shape)
    }
    Column(
        modifier = modifier
            .then(frame)
            .clip(shape)
            .background(c.surfaceSpecialL0D1)
            .then(if (onClick != null) Modifier.clickable(onClick = onClick) else Modifier)
            .padding(contentPadding),
        verticalArrangement = Arrangement.spacedBy(verticalSpacing),
        content = content,
    )
}

/** Intestazione tipica di una card: eyebrow, titolo (Title/3), testo. */
@Composable
fun CdsCardHeader(title: String, modifier: Modifier = Modifier, eyebrow: String? = null, body: String? = null) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    Column(modifier, verticalArrangement = Arrangement.spacedBy(4.dp)) {
        if (eyebrow != null) Text(eyebrow, style = t.footnoteEmphasized, color = c.textMedEm)
        Text(title, style = t.title3, color = c.textHighEm)
        if (body != null) Text(body, style = t.subhead, color = c.textMedEm)
    }
}

enum class CdsAlertTone { Info, Success, Warning, Danger }

/** Alert con fondo tenue del tono. Raggio lg, padding 16. */
@Composable
fun CdsAlert(
    title: String,
    modifier: Modifier = Modifier,
    body: String? = null,
    tone: CdsAlertTone = CdsAlertTone.Info,
    icon: ImageVector? = null,
    action: (@Composable () -> Unit)? = null,
) {
    val colors = cdsToneColors(
        when (tone) {
            CdsAlertTone.Info -> CdsTone.Info
            CdsAlertTone.Success -> CdsTone.Success
            CdsAlertTone.Warning -> CdsTone.Warning
            CdsAlertTone.Danger -> CdsTone.Danger
        },
    )
    val resolvedIcon = icon ?: when (tone) {
        CdsAlertTone.Info -> CdsIcons.Info
        CdsAlertTone.Success -> CdsIcons.CheckCircle
        CdsAlertTone.Warning -> CdsIcons.AlertTriangle
        CdsAlertTone.Danger -> CdsIcons.AlertCircle
    }
    val t = CdsTheme.typography
    Row(
        modifier = modifier
            .fillMaxWidth()
            .clip(CdsShapes.lg)
            .background(colors.low)
            .semantics(mergeDescendants = true) {}
            .padding(16.dp),
        horizontalArrangement = Arrangement.spacedBy(12.dp),
    ) {
        Icon(resolvedIcon, contentDescription = null, tint = colors.med, modifier = Modifier.size(20.dp))
        Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(2.dp)) {
            Text(title, style = t.subheadEmphasized, color = colors.med)
            if (body != null) Text(body, style = t.subhead, color = CdsTheme.colors.textHighEm)
            if (action != null) {
                Spacer(Modifier.height(6.dp))
                action()
            }
        }
    }
}

/** Nota breve in moduli e card, piu discreta di Alert. Raggio lg, padding 12. */
@Composable
fun CdsInfoNote(
    text: String,
    modifier: Modifier = Modifier,
    accent: Boolean = false,
    icon: ImageVector = CdsIcons.Info,
) {
    val c = CdsTheme.colors
    Row(
        modifier = modifier
            .clip(CdsShapes.lg)
            .background(if (accent) c.accentLowEm else c.surfaceSpecialL2D3)
            .padding(12.dp),
        horizontalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        Icon(
            icon,
            contentDescription = null,
            tint = if (accent) c.accentMedEm else c.textMedEm,
            modifier = Modifier.padding(top = 1.dp).size(16.dp),
        )
        Text(text, style = CdsTheme.typography.footnote, color = c.textHighEm, modifier = Modifier.weight(1f))
    }
}

// ---------------------------------------------------------------------------------------------
// Text Field
// ---------------------------------------------------------------------------------------------

/**
 * Campo di testo alto 44, stile filled: fondo l2-d3, al focus fondo l0-d1 e bordo border/focus.
 * Con [error] il bordo e il testo di aiuto diventano danger.
 */
@Composable
fun CdsTextField(
    value: String,
    onValueChange: (String) -> Unit,
    modifier: Modifier = Modifier,
    label: String? = null,
    placeholder: String? = null,
    helper: String? = null,
    error: String? = null,
    enabled: Boolean = true,
    singleLine: Boolean = true,
    leadingIcon: ImageVector? = null,
    keyboardOptions: KeyboardOptions = KeyboardOptions.Default,
    keyboardActions: KeyboardActions = KeyboardActions.Default,
    visualTransformation: VisualTransformation = VisualTransformation.None,
    interactionSource: MutableInteractionSource? = null,
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    val source = interactionSource ?: remember { MutableInteractionSource() }
    val focused by source.collectIsFocusedAsState()
    val errorMessage = error
    val isError = errorMessage != null
    val borderColor = when {
        isError -> c.dangerMedEm
        focused -> c.borderFocus
        else -> Color.Transparent
    }
    val fill = if (focused) c.surfaceSpecialL0D1 else c.surfaceSpecialL2D3
    val shape = CdsShapes.md
    Column(
        modifier = modifier.alpha(if (enabled) 1f else DisabledAlpha),
        verticalArrangement = Arrangement.spacedBy(6.dp),
    ) {
        if (label != null) Text(label, style = t.footnoteEmphasized, color = c.textMedEm)
        BasicTextField(
            value = value,
            onValueChange = onValueChange,
            modifier = Modifier
                .fillMaxWidth()
                .semantics {
                    if (errorMessage != null) this.error(errorMessage)
                    if (label != null) this.contentDescription = label
                },
            enabled = enabled,
            singleLine = singleLine,
            textStyle = t.body.copy(color = c.textHighEm),
            cursorBrush = SolidColor(c.accentHighEm),
            keyboardOptions = keyboardOptions,
            keyboardActions = keyboardActions,
            visualTransformation = visualTransformation,
            interactionSource = source,
            decorationBox = { innerTextField ->
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .heightIn(min = CdsTheme.control.lg)
                        .clip(shape)
                        .background(fill)
                        .border(1.5.dp, borderColor, shape)
                        .padding(horizontal = 12.dp, vertical = if (singleLine) 0.dp else 10.dp),
                    horizontalArrangement = Arrangement.spacedBy(8.dp),
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    if (leadingIcon != null) {
                        Icon(leadingIcon, contentDescription = null, tint = c.textMedEm, modifier = Modifier.size(18.dp))
                    }
                    Box(Modifier.weight(1f)) {
                        if (value.isEmpty() && placeholder != null) {
                            Text(placeholder, style = t.body, color = c.textMedEm, maxLines = 1)
                        }
                        innerTextField()
                    }
                }
            },
        )
        val help = errorMessage ?: helper
        if (help != null) {
            Text(help, style = t.footnote, color = if (isError) c.dangerMedEm else c.textMedEm)
        }
    }
}

// ---------------------------------------------------------------------------------------------
// Switch, Checkbox, Radio
// ---------------------------------------------------------------------------------------------

/**
 * Toggle: Switch di Material 3 con i colori dei token, verde (success/high_em) quando attivo.
 * [small] riduce la resa al 75% (circa 39x24) dentro un riquadro 40x24.
 */
@Composable
fun CdsSwitch(
    checked: Boolean,
    onCheckedChange: ((Boolean) -> Unit)?,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    small: Boolean = false,
) {
    val c = CdsTheme.colors
    val knob = Color.White
    val colors = SwitchDefaults.colors(
        checkedThumbColor = knob,
        checkedTrackColor = c.successHighEm,
        checkedBorderColor = Color.Transparent,
        checkedIconColor = Color.Transparent,
        uncheckedThumbColor = knob,
        uncheckedTrackColor = c.surfaceSpecialL3D4,
        uncheckedBorderColor = Color.Transparent,
        uncheckedIconColor = Color.Transparent,
        disabledCheckedThumbColor = knob,
        disabledCheckedTrackColor = c.successHighEm,
        disabledCheckedBorderColor = Color.Transparent,
        disabledCheckedIconColor = Color.Transparent,
        disabledUncheckedThumbColor = knob,
        disabledUncheckedTrackColor = c.surfaceSpecialL3D4,
        disabledUncheckedBorderColor = Color.Transparent,
        disabledUncheckedIconColor = Color.Transparent,
    )
    // thumbContent non nullo: il pomello resta 24 dp anche da spento, come su iOS
    val thumb: @Composable () -> Unit = {}
    if (small) {
        Box(modifier.size(40.dp, 24.dp).alpha(if (enabled) 1f else DisabledAlpha), contentAlignment = Alignment.Center) {
            Switch(
                checked = checked,
                onCheckedChange = onCheckedChange,
                modifier = Modifier.wrapContentSize(unbounded = true).scale(0.75f),
                thumbContent = thumb,
                enabled = enabled,
                colors = colors,
            )
        }
    } else {
        Switch(
            checked = checked,
            onCheckedChange = onCheckedChange,
            modifier = modifier.alpha(if (enabled) 1f else DisabledAlpha),
            thumbContent = thumb,
            enabled = enabled,
            colors = colors,
        )
    }
}

@Composable
private fun cdsCheckboxColors(): CheckboxColors {
    val c = CdsTheme.colors
    return CheckboxDefaults.colors(
        checkedColor = c.accentHighEm,
        uncheckedColor = c.borderMedEm,
        checkmarkColor = c.textOnAccent,
        disabledCheckedColor = c.accentHighEm.copy(alpha = DisabledAlpha),
        disabledUncheckedColor = c.borderMedEm.copy(alpha = DisabledAlpha),
        disabledIndeterminateColor = c.accentHighEm.copy(alpha = DisabledAlpha),
    )
}

/** Checkbox a due stati. Passa onCheckedChange = null se il click e gestito dalla riga. */
@Composable
fun CdsCheckbox(
    checked: Boolean,
    onCheckedChange: ((Boolean) -> Unit)?,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
) {
    Checkbox(
        checked = checked,
        onCheckedChange = onCheckedChange,
        modifier = modifier,
        enabled = enabled,
        colors = cdsCheckboxColors(),
    )
}

/** Checkbox a tre stati (Indeterminate in testa alle tabelle), con TriStateCheckbox. */
@Composable
fun CdsCheckbox(
    state: ToggleableState,
    onClick: (() -> Unit)?,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
) {
    TriStateCheckbox(
        state = state,
        onClick = onClick,
        modifier = modifier,
        enabled = enabled,
        colors = cdsCheckboxColors(),
    )
}

/** Radio pieno come .ui-radio: 22 (18 se small), selezionato accent/high_em con punto text/on_accent. */
@Composable
fun CdsRadio(
    selected: Boolean,
    onClick: (() -> Unit)?,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    small: Boolean = false,
) {
    val c = CdsTheme.colors
    val diameter = if (small) 18.dp else 22.dp
    val dot = if (small) 6.dp else 8.dp
    val fill by animateColorAsState(
        targetValue = if (selected) c.accentHighEm else c.surfaceSpecialL0D1,
        animationSpec = tween(CdsMotion.DurationFast, easing = CdsMotion.EaseOut),
        label = "radioFill",
    )
    val ring = c.borderMedEm
    val dotColor = c.textOnAccent
    Canvas(
        modifier = modifier
            .then(
                if (onClick != null) {
                    Modifier.selectable(selected = selected, enabled = enabled, role = Role.RadioButton, onClick = onClick)
                } else {
                    Modifier
                },
            )
            .alpha(if (enabled) 1f else DisabledAlpha)
            .size(diameter),
    ) {
        val r = this.size.minDimension / 2f
        drawCircle(fill, radius = r)
        if (selected) {
            drawCircle(dotColor, radius = dot.toPx() / 2f)
        } else {
            val stroke = 1.5.dp.toPx()
            drawCircle(ring, radius = r - stroke / 2f, style = Stroke(width = stroke))
        }
    }
}

// ---------------------------------------------------------------------------------------------
// Choice Field (Toggle Field, Checkbox Field, Radio Field), Radio Group, Radio Card
// ---------------------------------------------------------------------------------------------

/**
 * Etichetta e descrizione con un controllo. trailing = true: controllo a destra (impostazioni);
 * false: a sinistra (moduli). Il click di riga va messo nel [modifier] (vedi CdsSwitchField).
 */
@Composable
fun CdsChoiceField(
    label: String,
    modifier: Modifier = Modifier,
    description: String? = null,
    trailing: Boolean = false,
    enabled: Boolean = true,
    control: @Composable () -> Unit,
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    Row(
        modifier = modifier
            .alpha(if (enabled) 1f else DisabledAlpha)
            .padding(vertical = 4.dp),
        horizontalArrangement = Arrangement.spacedBy(12.dp),
        verticalAlignment = if (trailing) Alignment.CenterVertically else Alignment.Top,
    ) {
        if (!trailing) control()
        Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(2.dp)) {
            Text(label, style = t.callout, color = c.textHighEm)
            if (description != null) Text(description, style = t.footnote, color = c.textMedEm)
        }
        if (trailing) control()
    }
}

/** Toggle Field: tutta la riga attiva il toggle. */
@Composable
fun CdsSwitchField(
    label: String,
    checked: Boolean,
    onCheckedChange: (Boolean) -> Unit,
    modifier: Modifier = Modifier,
    description: String? = null,
    trailing: Boolean = true,
    enabled: Boolean = true,
) {
    CdsChoiceField(
        label = label,
        modifier = modifier.toggleable(value = checked, enabled = enabled, role = Role.Switch, onValueChange = onCheckedChange),
        description = description,
        trailing = trailing,
        enabled = enabled,
    ) {
        CdsSwitch(checked = checked, onCheckedChange = null, enabled = enabled)
    }
}

/** Checkbox Field: tutta la riga attiva la checkbox. */
@Composable
fun CdsCheckboxField(
    label: String,
    checked: Boolean,
    onCheckedChange: (Boolean) -> Unit,
    modifier: Modifier = Modifier,
    description: String? = null,
    trailing: Boolean = false,
    enabled: Boolean = true,
) {
    CdsChoiceField(
        label = label,
        modifier = modifier.toggleable(value = checked, enabled = enabled, role = Role.Checkbox, onValueChange = onCheckedChange),
        description = description,
        trailing = trailing,
        enabled = enabled,
    ) {
        CdsCheckbox(checked = checked, onCheckedChange = null, enabled = enabled)
    }
}

/** Radio Field: tutta la riga seleziona l'opzione. */
@Composable
fun CdsRadioField(
    label: String,
    selected: Boolean,
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    description: String? = null,
    enabled: Boolean = true,
) {
    CdsChoiceField(
        label = label,
        modifier = modifier.selectable(selected = selected, enabled = enabled, role = Role.RadioButton, onClick = onClick),
        description = description,
        trailing = false,
        enabled = enabled,
    ) {
        CdsRadio(selected = selected, onClick = null, enabled = enabled)
    }
}

/** Gruppo di 2-5 opzioni con legend. [row] le mette in riga con gap 24. */
@Composable
fun CdsRadioGroup(
    options: List<String>,
    selectedIndex: Int,
    onSelect: (Int) -> Unit,
    modifier: Modifier = Modifier,
    legend: String? = null,
    descriptions: List<String?> = emptyList(),
    row: Boolean = false,
    enabled: Boolean = true,
) {
    Column(modifier) {
        if (legend != null) {
            Text(
                legend,
                style = CdsTheme.typography.subheadEmphasized,
                color = CdsTheme.colors.textHighEm,
                modifier = Modifier.padding(bottom = 6.dp),
            )
        }
        val items: @Composable () -> Unit = {
            options.forEachIndexed { index, option ->
                CdsRadioField(
                    label = option,
                    selected = index == selectedIndex,
                    onClick = { onSelect(index) },
                    description = descriptions.getOrNull(index),
                    enabled = enabled,
                )
            }
        }
        if (row) {
            Row(Modifier.selectableGroup(), horizontalArrangement = Arrangement.spacedBy(24.dp)) { items() }
        } else {
            Column(Modifier.selectableGroup(), verticalArrangement = Arrangement.spacedBy(4.dp)) { items() }
        }
    }
}

/** Radio Card: scelte importanti (piani, modalita). Raggio lg, padding 16. */
@Composable
fun CdsRadioCard(
    title: String,
    selected: Boolean,
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    description: String? = null,
    value: String? = null,
    enabled: Boolean = true,
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    val shape = CdsShapes.lg
    Row(
        modifier = modifier
            .alpha(if (enabled) 1f else DisabledAlpha)
            .clip(shape)
            .background(if (selected) c.accentLowEm else c.surfaceSpecialL0D1)
            .border(if (selected) 2.dp else 1.dp, if (selected) c.accentHighEm else c.borderLowEm, shape)
            .selectable(selected = selected, enabled = enabled, role = Role.RadioButton, onClick = onClick)
            .padding(16.dp),
        horizontalArrangement = Arrangement.spacedBy(12.dp),
    ) {
        CdsRadio(selected = selected, onClick = null, enabled = enabled)
        Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(2.dp)) {
            Text(title, style = t.headline, color = c.textHighEm)
            if (description != null) Text(description, style = t.footnote, color = c.textMedEm)
        }
        if (value != null) {
            Text(value, style = t.headline, color = if (selected) c.accentMedEm else c.textHighEm)
        }
    }
}

// ---------------------------------------------------------------------------------------------
// List, List Row
// ---------------------------------------------------------------------------------------------

/** Contenitore delle righe: fondo l0-d1, bordo, raggio xl, righe a filo con clip. */
@Composable
fun CdsList(modifier: Modifier = Modifier, content: @Composable ColumnScope.() -> Unit) {
    val c = CdsTheme.colors
    val shape = CdsShapes.xl
    Column(
        modifier = modifier
            .clip(shape)
            .background(c.surfaceSpecialL0D1)
            .border(1.dp, c.borderLowEm, shape),
        content = content,
    )
}

/**
 * Riga di lista, alta almeno 44. [divider] disegna il separatore in alto (da 50 dp con icona):
 * passalo true per tutte le righe tranne la prima.
 */
@Composable
fun CdsListRow(
    title: String,
    modifier: Modifier = Modifier,
    subtitle: String? = null,
    leadingIcon: ImageVector? = null,
    trailingText: String? = null,
    trailing: (@Composable () -> Unit)? = null,
    divider: Boolean = false,
    onClick: (() -> Unit)? = null,
    showChevron: Boolean = onClick != null,
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    val dividerStart = if (leadingIcon != null) 50.dp else 16.dp
    Row(
        modifier = modifier
            .fillMaxWidth()
            .then(if (onClick != null) Modifier.clickable(onClick = onClick) else Modifier)
            .drawBehind {
                if (divider) {
                    drawLine(
                        color = c.borderLowEm,
                        start = Offset(dividerStart.toPx(), 0f),
                        end = Offset(size.width, 0f),
                        strokeWidth = 1.dp.toPx(),
                    )
                }
            }
            .heightIn(min = CdsTheme.control.lg)
            .padding(horizontal = 16.dp, vertical = 12.dp),
        horizontalArrangement = Arrangement.spacedBy(12.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        if (leadingIcon != null) {
            Icon(leadingIcon, contentDescription = null, tint = c.accentMedEm, modifier = Modifier.size(22.dp))
        }
        Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(2.dp)) {
            Text(title, style = t.body, color = c.textHighEm, maxLines = 1, overflow = TextOverflow.Ellipsis)
            if (subtitle != null) Text(subtitle, style = t.footnote, color = c.textMedEm)
        }
        if (trailingText != null) Text(trailingText, style = t.body, color = c.textMedEm, maxLines = 1)
        trailing?.invoke()
        if (showChevron) {
            Icon(CdsIcons.ChevronRight, contentDescription = null, tint = c.textLowEm, modifier = Modifier.size(18.dp))
        }
    }
}

// ---------------------------------------------------------------------------------------------
// Segmented Control, Progress Bar
// ---------------------------------------------------------------------------------------------

/** Segmented control: pillola l2-d3 con padding 2, segmento selezionato l0-d1. */
@Composable
fun CdsSegmented(
    options: List<String>,
    selectedIndex: Int,
    onSelect: (Int) -> Unit,
    modifier: Modifier = Modifier,
    fillWidth: Boolean = false,
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    val dark = CdsTheme.isDark
    Row(
        modifier = modifier
            .clip(CircleShape)
            .background(c.surfaceSpecialL2D3)
            .padding(2.dp)
            .selectableGroup(),
        horizontalArrangement = Arrangement.spacedBy(2.dp),
    ) {
        options.forEachIndexed { index, option ->
            val isSelected = index == selectedIndex
            Box(
                modifier = Modifier
                    .then(if (fillWidth) Modifier.weight(1f) else Modifier)
                    .height(28.dp)
                    .then(if (isSelected && !dark) Modifier.shadow(1.dp, CircleShape) else Modifier)
                    .clip(CircleShape)
                    .background(if (isSelected) c.surfaceSpecialL0D1 else Color.Transparent)
                    .selectable(selected = isSelected, role = Role.Tab, onClick = { onSelect(index) })
                    .padding(horizontal = 12.dp),
                contentAlignment = Alignment.Center,
            ) {
                Text(
                    option,
                    style = if (isSelected) t.subheadEmphasized else t.subhead,
                    color = if (isSelected) c.textHighEm else c.textMedEm,
                    maxLines = 1,
                )
            }
        }
    }
}

/** Barra di avanzamento alta 6 con percentuale in mono. [progress] da 0 a 1. */
@Composable
fun CdsProgressBar(
    progress: Float,
    modifier: Modifier = Modifier,
    tone: CdsTone = CdsTone.Accent,
    showPercent: Boolean = true,
) {
    val c = CdsTheme.colors
    val p = progress.coerceIn(0f, 1f)
    val fillColor = cdsToneColors(tone).high
    Row(
        modifier = modifier.semantics(mergeDescendants = true) {
            progressBarRangeInfo = ProgressBarRangeInfo(p, 0f..1f)
        },
        horizontalArrangement = Arrangement.spacedBy(10.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Box(
            Modifier
                .weight(1f)
                .height(6.dp)
                .clip(CircleShape)
                .background(c.surfaceSpecialL2D3),
        ) {
            Box(
                Modifier
                    .fillMaxHeight()
                    .fillMaxWidth(p)
                    .clip(CircleShape)
                    .background(fillColor),
            )
        }
        if (showPercent) {
            Text(
                "${(p * 100).roundToInt()}%",
                style = CdsTheme.typography.numeric.copy(fontSize = 13.sp, lineHeight = 18.sp),
                color = c.textMedEm,
                textAlign = TextAlign.End,
                modifier = Modifier.width(40.dp),
            )
        }
    }
}

// ---------------------------------------------------------------------------------------------
// Dashboard: KPI Card, Sparkline, Bar Chart
// ---------------------------------------------------------------------------------------------

enum class CdsTrend { Neutral, Up, Down }

/** Linea semplice su Canvas, tratto 2 con estremi arrotondati. */
@Composable
fun CdsSparkline(
    values: List<Float>,
    modifier: Modifier = Modifier,
    color: Color = CdsTheme.colors.chart1,
    strokeWidth: Dp = 2.dp,
) {
    Canvas(modifier) {
        if (values.size < 2) return@Canvas
        val sw = strokeWidth.toPx()
        val minV = values.min()
        val maxV = values.max()
        val span = (maxV - minV).takeIf { it > 0f } ?: 1f
        val w = size.width - sw
        val h = size.height - sw
        val path = Path()
        values.forEachIndexed { i, v ->
            val x = sw / 2f + w * i / (values.size - 1)
            val y = sw / 2f + h * (1f - (v - minV) / span)
            if (i == 0) path.moveTo(x, y) else path.lineTo(x, y)
        }
        drawPath(path, color, style = Stroke(width = sw, cap = StrokeCap.Round, join = StrokeJoin.Round))
    }
}

/** KPI Card: etichetta, valore grande in cifre tabellari, sparkline e variazione scritta. */
@Composable
fun CdsKpiCard(
    label: String,
    value: String,
    modifier: Modifier = Modifier,
    caption: String? = null,
    trend: CdsTrend = CdsTrend.Neutral,
    sparkline: List<Float> = emptyList(),
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    val sparkColor = when (trend) {
        CdsTrend.Neutral -> c.chart1
        CdsTrend.Up -> c.chart4
        CdsTrend.Down -> c.dangerHighEm
    }
    CdsCard(modifier) {
        Text(label, style = t.footnote, color = c.textMedEm)
        Row(
            Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.spacedBy(8.dp),
            verticalAlignment = Alignment.Bottom,
        ) {
            Text(
                value,
                style = t.title1.copy(fontFeatureSettings = "tnum"),
                color = c.textHighEm,
                maxLines = 1,
                softWrap = false,
            )
            if (sparkline.size >= 2) {
                Spacer(Modifier.weight(1f))
                CdsSparkline(sparkline, Modifier.size(76.dp, 32.dp), color = sparkColor)
            }
        }
        if (caption != null) Text(caption, style = t.caption, color = c.textMedEm)
    }
}

private fun niceCeil(v: Float): Float {
    if (v <= 0f) return 1f
    val base = 10f.pow(floor(log10(v)))
    val f = v / base
    val nice = when {
        f <= 1f -> 1f
        f <= 2f -> 2f
        f <= 5f -> 5f
        else -> 10f
    }
    return nice * base
}

private fun defaultTick(v: Float): String =
    if (v == floor(v)) v.toInt().toString() else ((v * 10f).roundToInt() / 10f).toString()

private fun DrawScope.drawTopRoundedBar(color: Color, left: Float, top: Float, width: Float, height: Float, radius: Float) {
    if (height <= 0f) return
    val r = min(radius, min(width / 2f, height))
    val path = Path().apply {
        addRoundRect(
            RoundRect(
                left = left,
                top = top,
                right = left + width,
                bottom = top + height,
                topLeftCornerRadius = CornerRadius(r),
                topRightCornerRadius = CornerRadius(r),
                bottomRightCornerRadius = CornerRadius.Zero,
                bottomLeftCornerRadius = CornerRadius.Zero,
            ),
        )
    }
    drawPath(path, color)
}

/**
 * Bar Chart Card: barre impilate chart/1 (serie A, sotto) e chart/2 (serie B, sopra),
 * griglia chart/grid a 0, meta e massimo, etichette 12 in text/med_em, raggio 6 solo in alto.
 */
@Composable
fun CdsBarChart(
    labels: List<String>,
    seriesA: List<Float>,
    modifier: Modifier = Modifier,
    seriesB: List<Float> = emptyList(),
    title: String? = null,
    subtitle: String? = null,
    legendA: String? = null,
    legendB: String? = null,
    maxValue: Float? = null,
    chartHeight: Dp = 180.dp,
    formatTick: (Float) -> String = ::defaultTick,
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    val measurer = rememberTextMeasurer()
    val labelStyle = t.caption.copy(color = c.textMedEm)
    val totals = labels.indices.map { seriesA.getOrElse(it) { 0f } + seriesB.getOrElse(it) { 0f } }
    val top = maxValue ?: niceCeil(totals.maxOrNull() ?: 0f)
    CdsCard(modifier, verticalSpacing = 16.dp) {
        if (title != null || legendA != null || legendB != null) {
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(2.dp)) {
                    if (title != null) Text(title, style = t.title3, color = c.textHighEm)
                    if (subtitle != null) Text(subtitle, style = t.footnote, color = c.textMedEm)
                }
                Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.CenterVertically) {
                    listOfNotNull(legendA?.let { it to c.chart1 }, legendB?.let { it to c.chart2 }).forEach { (name, color) ->
                        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                            Box(Modifier.size(8.dp).clip(CircleShape).background(color))
                            Text(name, style = t.caption, color = c.textMedEm)
                        }
                    }
                }
            }
        }
        val summary = labels.indices.joinToString { i -> "${labels[i]} ${formatTick(totals[i])}" }
        Canvas(
            Modifier
                .fillMaxWidth()
                .height(chartHeight)
                .semantics { contentDescription = (title?.let { "$it: " } ?: "") + summary },
        ) {
            val axisW = 24.dp.toPx()
            val labelH = 22.dp.toPx()
            val plotTop = 8.dp.toPx()
            val plotBottom = size.height - labelH
            val plotH = plotBottom - plotTop
            val grid = 1.dp.toPx()

            // Griglia e tacche
            listOf(top to plotTop, top / 2f to plotTop + plotH / 2f, 0f to plotBottom).forEach { (v, y) ->
                drawLine(c.chartGrid, Offset(axisW, y), Offset(size.width, y), strokeWidth = grid)
                val layout = measurer.measure(AnnotatedString(formatTick(v)), style = labelStyle)
                drawText(layout, topLeft = Offset(0f, (y - layout.size.height / 2f).coerceAtLeast(0f)))
            }

            val n = labels.size
            if (n == 0 || top <= 0f) return@Canvas
            val gap = 8.dp.toPx()
            val colW = ((size.width - axisW - gap * n) / n).coerceAtLeast(1f)
            val barW = min(28.dp.toPx(), colW)
            val radius = 6.dp.toPx()
            val stackGap = 2.dp.toPx()
            for (i in 0 until n) {
                val colX = axisW + gap + i * (colW + gap)
                val x = colX + (colW - barW) / 2f
                val a = seriesA.getOrElse(i) { 0f }.coerceAtLeast(0f)
                val b = seriesB.getOrElse(i) { 0f }.coerceAtLeast(0f)
                val hA = plotH * (a / top).coerceAtMost(1f)
                val hB = (plotH * (b / top)).coerceAtMost(plotH - hA)
                if (b > 0f && hB > 0f) {
                    drawRect(c.chart1, topLeft = Offset(x, plotBottom - hA), size = Size(barW, hA))
                    val bTop = plotBottom - hA - stackGap - hB
                    drawTopRoundedBar(c.chart2, x, bTop, barW, hB, radius)
                } else {
                    drawTopRoundedBar(c.chart1, x, plotBottom - hA, barW, hA, radius)
                }
                val layout = measurer.measure(AnnotatedString(labels[i]), style = labelStyle, maxLines = 1)
                drawText(layout, topLeft = Offset(colX + (colW - layout.size.width) / 2f, plotBottom + 6.dp.toPx()))
            }
        }
    }
}

// ---------------------------------------------------------------------------------------------
// Tab Bar (mobile)
// ---------------------------------------------------------------------------------------------

@Immutable
data class CdsTabItem(val label: String, val icon: ImageVector)

/**
 * Tab Bar fluttuante a pillola, 3-5 schede. Posizionala in basso al centro con un margine di 8
 * (per esempio Box(contentAlignment = BottomCenter) e navigationBarsPadding()).
 * Il fondo e surface/glass senza sfocatura: Compose non sfoca cio che sta dietro.
 */
@Composable
fun CdsTabBar(
    items: List<CdsTabItem>,
    selectedIndex: Int,
    onSelect: (Int) -> Unit,
    modifier: Modifier = Modifier,
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    val shape = CircleShape
    Row(
        modifier = modifier
            .shadow(CdsTheme.elevation.level3, shape)
            .clip(shape)
            .background(c.surfaceGlass)
            .border(1.dp, c.borderLowEm, shape)
            .padding(4.dp)
            .selectableGroup(),
    ) {
        items.forEachIndexed { index, item ->
            val isSelected = index == selectedIndex
            val fg = if (isSelected) c.accentMedEm else c.textHighEm
            Column(
                modifier = Modifier
                    .width(84.dp)
                    .clip(shape)
                    .background(if (isSelected) c.surfaceSpecialL2D3 else Color.Transparent)
                    .selectable(selected = isSelected, role = Role.Tab, onClick = { onSelect(index) })
                    .padding(vertical = 6.dp),
                horizontalAlignment = Alignment.CenterHorizontally,
                verticalArrangement = Arrangement.spacedBy(2.dp),
            ) {
                Icon(item.icon, contentDescription = null, tint = fg, modifier = Modifier.size(24.dp))
                Text(item.label, style = t.caption, color = fg, maxLines = 1)
            }
        }
    }
}

// ---------------------------------------------------------------------------------------------
// Table, Pagination
// ---------------------------------------------------------------------------------------------

@Immutable
data class CdsTableColumn(val title: String, val weight: Float = 1f, val numeric: Boolean = false)

/**
 * Tabella: intestazione alta 40 su l1-d0, righe alte 56, numeri a destra in mono,
 * riga selezionata accent/low_em, raggio xl con clip.
 * Usa LazyColumn: dagli un'altezza limitata (height o heightIn) se sta dentro uno scroll verticale.
 */
@Composable
fun CdsTable(
    columns: List<CdsTableColumn>,
    rows: List<List<String>>,
    modifier: Modifier = Modifier,
    title: String? = null,
    actions: (@Composable RowScope.() -> Unit)? = null,
    showSelection: Boolean = false,
    selectedRows: Set<Int> = emptySet(),
    onSelectionChange: (Set<Int>) -> Unit = {},
    footer: (@Composable () -> Unit)? = null,
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    val shape = CdsShapes.xl
    val line = c.borderLowEm
    Column(
        modifier = modifier
            .clip(shape)
            .background(c.surfaceSpecialL0D1)
            .border(1.dp, line, shape),
    ) {
        if (title != null || actions != null) {
            Row(
                Modifier
                    .fillMaxWidth()
                    .padding(start = 20.dp, end = 16.dp, top = 14.dp, bottom = 14.dp),
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                verticalAlignment = Alignment.CenterVertically,
            ) {
                if (title != null) {
                    Text(title, style = t.title3, color = c.textHighEm, modifier = Modifier.weight(1f))
                } else {
                    Spacer(Modifier.weight(1f))
                }
                actions?.invoke(this)
            }
        }
        LazyColumn(Modifier.weight(1f, fill = false)) {
            item(key = "header") {
                val allState = when {
                    selectedRows.isEmpty() -> ToggleableState.Off
                    selectedRows.size >= rows.size -> ToggleableState.On
                    else -> ToggleableState.Indeterminate
                }
                Row(
                    Modifier
                        .fillMaxWidth()
                        .height(40.dp)
                        .background(c.surfaceSpecialL1D0)
                        .drawBehind {
                            val sw = 1.dp.toPx()
                            drawLine(line, Offset(0f, sw / 2f), Offset(size.width, sw / 2f), sw)
                            drawLine(line, Offset(0f, size.height - sw / 2f), Offset(size.width, size.height - sw / 2f), sw)
                        }
                        .padding(horizontal = 16.dp),
                    horizontalArrangement = Arrangement.spacedBy(16.dp),
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    if (showSelection) {
                        Box(Modifier.width(28.dp), contentAlignment = Alignment.CenterStart) {
                            CdsCheckbox(
                                state = allState,
                                onClick = {
                                    onSelectionChange(if (allState == ToggleableState.On) emptySet() else rows.indices.toSet())
                                },
                            )
                        }
                    }
                    columns.forEach { col ->
                        Text(
                            col.title,
                            style = t.footnoteEmphasized,
                            color = c.textMedEm,
                            textAlign = if (col.numeric) TextAlign.End else TextAlign.Start,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis,
                            modifier = Modifier.weight(col.weight),
                        )
                    }
                }
            }
            itemsIndexed(rows) { index, row ->
                val isSelected = index in selectedRows
                val drawBottom = index < rows.lastIndex || footer != null
                Row(
                    Modifier
                        .fillMaxWidth()
                        .height(56.dp)
                        .background(if (isSelected) c.accentLowEm else Color.Transparent)
                        .then(
                            if (showSelection) {
                                Modifier.toggleable(value = isSelected, role = Role.Checkbox) { on ->
                                    onSelectionChange(if (on) selectedRows + index else selectedRows - index)
                                }
                            } else {
                                Modifier
                            },
                        )
                        .drawBehind {
                            if (drawBottom) {
                                val sw = 1.dp.toPx()
                                drawLine(line, Offset(0f, size.height - sw / 2f), Offset(size.width, size.height - sw / 2f), sw)
                            }
                        }
                        .padding(horizontal = 16.dp),
                    horizontalArrangement = Arrangement.spacedBy(16.dp),
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    if (showSelection) {
                        Box(Modifier.width(28.dp), contentAlignment = Alignment.CenterStart) {
                            CdsCheckbox(checked = isSelected, onCheckedChange = null)
                        }
                    }
                    columns.forEachIndexed { ci, col ->
                        Text(
                            row.getOrElse(ci) { "" },
                            style = if (col.numeric) t.numeric else t.subhead,
                            color = c.textHighEm,
                            textAlign = if (col.numeric) TextAlign.End else TextAlign.Start,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis,
                            modifier = Modifier.weight(col.weight),
                        )
                    }
                }
            }
        }
        footer?.invoke()
    }
}

/** Pagine da mostrare: 1, ..., p-1, p, p+1, ..., n (null = ellissi). */
internal fun cdsPageWindow(page: Int, count: Int): List<Int?> {
    if (count <= 7) return (1..count).toList()
    val out = mutableListOf<Int?>(1)
    val start = maxOf(2, page - 1)
    val end = minOf(count - 1, page + 1)
    if (start > 2) out.add(null)
    for (p in start..end) out.add(p)
    if (end < count - 1) out.add(null)
    out.add(count)
    return out
}

/** Paginazione: riepilogo a sinistra, frecce e pagine (32x32, raggio md) a destra. [page] parte da 1. */
@Composable
fun CdsPagination(
    page: Int,
    pageCount: Int,
    onPageChange: (Int) -> Unit,
    modifier: Modifier = Modifier,
    summary: String? = null,
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    Row(
        modifier = modifier
            .fillMaxWidth()
            .padding(start = 16.dp, end = 12.dp, top = 10.dp, bottom = 10.dp),
        horizontalArrangement = Arrangement.spacedBy(4.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        if (summary != null) {
            Text(summary, style = t.footnote, color = c.textMedEm, modifier = Modifier.weight(1f))
        } else {
            Spacer(Modifier.weight(1f))
        }
        PageArrow(CdsIcons.ChevronLeft, "Pagina precedente", enabled = page > 1) { onPageChange(page - 1) }
        cdsPageWindow(page, pageCount).forEach { p ->
            if (p == null) {
                Text("…", style = t.subhead, color = c.textMedEm, modifier = Modifier.padding(horizontal = 4.dp))
            } else {
                val current = p == page
                Box(
                    modifier = Modifier
                        .defaultMinSize(minWidth = 32.dp)
                        .height(32.dp)
                        .clip(CdsShapes.md)
                        .background(if (current) c.surfaceSpecialL2D3 else Color.Transparent)
                        .clickable(role = Role.Button, onClickLabel = "Vai a pagina $p") { onPageChange(p) }
                        .semantics { selected = current }
                        .padding(horizontal = 6.dp),
                    contentAlignment = Alignment.Center,
                ) {
                    Text(
                        p.toString(),
                        style = if (current) t.subheadEmphasized else t.subhead,
                        color = if (current) c.textHighEm else c.textMedEm,
                    )
                }
            }
        }
        PageArrow(CdsIcons.ChevronRight, "Pagina successiva", enabled = page < pageCount) { onPageChange(page + 1) }
    }
}

@Composable
private fun PageArrow(icon: ImageVector, label: String, enabled: Boolean, onClick: () -> Unit) {
    Box(
        modifier = Modifier
            .size(32.dp)
            .clip(CdsShapes.md)
            .clickable(enabled = enabled, role = Role.Button, onClick = onClick)
            .alpha(if (enabled) 1f else DisabledAlpha),
        contentAlignment = Alignment.Center,
    ) {
        Icon(icon, contentDescription = label, tint = CdsTheme.colors.textMedEm, modifier = Modifier.size(18.dp))
    }
}

// ---------------------------------------------------------------------------------------------
// Date Picker
// ---------------------------------------------------------------------------------------------

/**
 * Data semplice (mese 1-12), senza java.time: funziona da minSdk 24 senza desugaring.
 */
@Immutable
data class CdsDate(val year: Int, val month: Int, val day: Int) : Comparable<CdsDate> {
    override fun compareTo(other: CdsDate): Int =
        compareValuesBy(this, other, { it.year }, { it.month }, { it.day })

    companion object {
        fun today(): CdsDate {
            val cal = java.util.Calendar.getInstance()
            return CdsDate(
                cal.get(java.util.Calendar.YEAR),
                cal.get(java.util.Calendar.MONTH) + 1,
                cal.get(java.util.Calendar.DAY_OF_MONTH),
            )
        }

        fun isLeap(year: Int): Boolean = (year % 4 == 0 && year % 100 != 0) || year % 400 == 0

        fun daysInMonth(year: Int, month: Int): Int = when (month) {
            2 -> if (isLeap(year)) 29 else 28
            4, 6, 9, 11 -> 30
            else -> 31
        }

        /** Giorno della settimana con lunedi = 0 e domenica = 6 (algoritmo di Sakamoto). */
        fun dayOfWeekMondayFirst(year: Int, month: Int, day: Int): Int {
            val t = intArrayOf(0, 3, 2, 5, 0, 3, 5, 1, 4, 6, 2, 4)
            val y = if (month < 3) year - 1 else year
            val sundayFirst = (y + y / 4 - y / 100 + y / 400 + t[month - 1] + day) % 7
            return (sundayFirst + 6) % 7
        }
    }
}

/** Nomi italiani dei mesi. */
val CdsMonthNames: List<String> = listOf(
    "Gennaio", "Febbraio", "Marzo", "Aprile", "Maggio", "Giugno",
    "Luglio", "Agosto", "Settembre", "Ottobre", "Novembre", "Dicembre",
)

/** Iniziali dei giorni, settimana dal lunedi. */
val CdsWeekdayNames: List<String> = listOf("Lu", "Ma", "Me", "Gi", "Ve", "Sa", "Do")

/**
 * Date Picker: griglia del mese dal lunedi, giorni a cerchio da 40, intervallo con fondo accent/low_em.
 * Con [range] il primo tocco imposta l'inizio, il secondo la fine.
 * Contenitore: raggio xl (16), padding 12, superficie l0-d2 con elevation 3.
 */
@Composable
fun CdsDatePicker(
    start: CdsDate?,
    end: CdsDate?,
    onSelectionChange: (start: CdsDate?, end: CdsDate?) -> Unit,
    modifier: Modifier = Modifier,
    range: Boolean = true,
    today: CdsDate = remember { CdsDate.today() },
    isDisabled: (CdsDate) -> Boolean = { false },
    footer: (@Composable RowScope.() -> Unit)? = null,
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    val initial = start ?: today
    var shownYear by remember { mutableIntStateOf(initial.year) }
    var shownMonth by remember { mutableIntStateOf(initial.month) }
    val shape = CdsShapes.xl
    val cell = 40.dp
    val gridWidth = cell * 7

    fun onDayClick(date: CdsDate) {
        val s = start
        if (!range || s == null || end != null || date < s) {
            onSelectionChange(date, null)
        } else {
            onSelectionChange(s, date)
        }
    }

    Column(
        modifier = modifier
            .shadow(CdsTheme.elevation.level3, shape)
            .clip(shape)
            .background(c.surfaceSpecialL0D2)
            .padding(12.dp),
        verticalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        Row(
            Modifier
                .width(gridWidth)
                .padding(start = 8.dp),
            horizontalArrangement = Arrangement.spacedBy(4.dp),
            verticalAlignment = Alignment.CenterVertically,
        ) {
            Text(
                "${CdsMonthNames[shownMonth - 1]} $shownYear",
                style = t.headline,
                color = c.textHighEm,
                modifier = Modifier.weight(1f),
            )
            CdsIconButton(
                CdsIcons.ChevronLeft,
                contentDescription = "Mese precedente",
                onClick = {
                    if (shownMonth == 1) {
                        shownMonth = 12
                        shownYear -= 1
                    } else {
                        shownMonth -= 1
                    }
                },
                style = CdsButtonStyle.Plain,
                size = CdsButtonSize.Sm,
            )
            CdsIconButton(
                CdsIcons.ChevronRight,
                contentDescription = "Mese successivo",
                onClick = {
                    if (shownMonth == 12) {
                        shownMonth = 1
                        shownYear += 1
                    } else {
                        shownMonth += 1
                    }
                },
                style = CdsButtonStyle.Plain,
                size = CdsButtonSize.Sm,
            )
        }
        Column(verticalArrangement = Arrangement.spacedBy(2.dp)) {
            Row {
                CdsWeekdayNames.forEach { wd ->
                    Box(Modifier.size(cell, 24.dp), contentAlignment = Alignment.Center) {
                        Text(wd, style = t.caption, color = c.textMedEm)
                    }
                }
            }
            val first = CdsDate.dayOfWeekMondayFirst(shownYear, shownMonth, 1)
            val days = CdsDate.daysInMonth(shownYear, shownMonth)
            val weeks = (first + days + 6) / 7
            for (w in 0 until weeks) {
                Row {
                    for (d in 0 until 7) {
                        val n = w * 7 + d - first + 1
                        if (n in 1..days) {
                            val date = CdsDate(shownYear, shownMonth, n)
                            CdsDayCell(
                                date = date,
                                start = start,
                                end = end,
                                isToday = date == today,
                                disabled = isDisabled(date),
                                size = cell,
                                onClick = { onDayClick(date) },
                            )
                        } else {
                            Spacer(Modifier.size(cell))
                        }
                    }
                }
            }
        }
        if (footer != null) {
            Row(
                Modifier
                    .width(gridWidth)
                    .padding(top = 4.dp),
                horizontalArrangement = Arrangement.spacedBy(8.dp, Alignment.End),
                verticalAlignment = Alignment.CenterVertically,
                content = footer,
            )
        }
    }
}

@Composable
private fun CdsDayCell(
    date: CdsDate,
    start: CdsDate?,
    end: CdsDate?,
    isToday: Boolean,
    disabled: Boolean,
    size: Dp,
    onClick: () -> Unit,
) {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    val isStart = date == start
    val isEnd = date == end
    val isSelected = isStart || isEnd
    val hasRange = start != null && end != null && start != end
    val inRange = hasRange && date > start!! && date < end!!
    val band = c.accentLowEm
    val textColor = when {
        isSelected -> c.textOnAccent
        disabled -> c.textLowEm
        isToday -> c.accentMedEm
        else -> c.textHighEm
    }
    Box(
        modifier = Modifier
            .size(size)
            .drawBehind {
                when {
                    inRange -> drawRect(band)
                    hasRange && isStart -> drawRect(band, topLeft = Offset(this.size.width / 2f, 0f), size = Size(this.size.width / 2f, this.size.height))
                    hasRange && isEnd -> drawRect(band, topLeft = Offset.Zero, size = Size(this.size.width / 2f, this.size.height))
                }
            }
            .clip(CircleShape)
            .background(if (isSelected) c.accentHighEm else Color.Transparent)
            .clickable(enabled = !disabled, role = Role.Button, onClick = onClick)
            .semantics {
                selected = isSelected
                contentDescription = "${date.day} ${CdsMonthNames[date.month - 1]} ${date.year}"
            },
        contentAlignment = Alignment.Center,
    ) {
        Text(
            date.day.toString(),
            style = t.callout.copy(
                fontWeight = if (isSelected || isToday) FontWeight.SemiBold else FontWeight.Normal,
                fontFeatureSettings = "tnum",
                textDecoration = if (disabled) TextDecoration.LineThrough else TextDecoration.None,
            ),
            color = textColor,
        )
    }
}
