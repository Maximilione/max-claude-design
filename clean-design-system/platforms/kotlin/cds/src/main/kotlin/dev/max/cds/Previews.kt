package dev.max.cds

import android.content.res.Configuration
import androidx.compose.foundation.background
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.material3.Text
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp

/** Anteprime in chiaro e in scuro (System con uiMode notte). */
@Preview(name = "Light", showBackground = true, widthDp = 400, heightDp = 2000)
@Preview(name = "Dark", showBackground = true, widthDp = 400, heightDp = 2000, uiMode = Configuration.UI_MODE_NIGHT_YES)
annotation class CdsLightDarkPreviews

@CdsLightDarkPreviews
@Composable
private fun GalleryPreview() {
    CdsTheme { CdsGallery() }
}

@Preview(name = "Graphite", showBackground = true, widthDp = 400, heightDp = 2000)
@Composable
private fun GalleryGraphitePreview() {
    CdsTheme(mode = CdsThemeMode.Graphite) { CdsGallery() }
}

@Preview(name = "Midnight", showBackground = true, widthDp = 400, heightDp = 2000)
@Composable
private fun GalleryMidnightPreview() {
    CdsTheme(mode = CdsThemeMode.Midnight) { CdsGallery() }
}

@CdsLightDarkPreviews
@Composable
private fun DatePickerPreview() {
    CdsTheme {
        Box(Modifier.background(CdsTheme.colors.surfaceSpecialL1D0).padding(16.dp)) {
            var start by remember { mutableStateOf<CdsDate?>(CdsDate(2026, 12, 9)) }
            var end by remember { mutableStateOf<CdsDate?>(CdsDate(2026, 12, 16)) }
            CdsDatePicker(
                start = start,
                end = end,
                onSelectionChange = { s, e ->
                    start = s
                    end = e
                },
                today = CdsDate(2026, 12, 11),
                footer = {
                    CdsButton("Annulla", onClick = {}, style = CdsButtonStyle.Plain, size = CdsButtonSize.Sm)
                    CdsButton("Applica", onClick = {}, size = CdsButtonSize.Sm)
                },
            )
        }
    }
}

@Composable
private fun Section(title: String, content: @Composable ColumnScope.() -> Unit) {
    Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
        SectionTitle(title)
        content()
    }
}

@Composable
private fun SectionTitle(title: String) {
    Text(
        title,
        style = CdsTheme.typography.footnoteEmphasized,
        color = CdsTheme.colors.textMedEm,
    )
}

/** Galleria di tutti i componenti, usata dalle anteprime. */
@Composable
internal fun CdsGallery() {
    val c = CdsTheme.colors
    val t = CdsTheme.typography
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .background(c.surfaceSpecialL1D0)
            .verticalScroll(rememberScrollState())
            .padding(16.dp),
        verticalArrangement = Arrangement.spacedBy(24.dp),
    ) {
        Text("Panoramica", style = t.titleLarge, color = c.textHighEm)

        Section("Button") {
            Row(Modifier.horizontalScroll(rememberScrollState()), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                CdsButton("Crea progetto", onClick = {}, leadingIcon = CdsIcons.Plus)
                CdsButton("Esporta", onClick = {}, style = CdsButtonStyle.Secondary)
                CdsButton("Annulla", onClick = {}, style = CdsButtonStyle.Plain)
                CdsButton("Elimina", onClick = {}, style = CdsButtonStyle.Destructive)
            }
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.CenterVertically) {
                CdsButton("Piccolo", onClick = {}, size = CdsButtonSize.Sm, style = CdsButtonStyle.Secondary)
                CdsButton("Grande", onClick = {}, size = CdsButtonSize.Lg, style = CdsButtonStyle.Secondary)
                CdsButton("Disattivo", onClick = {}, enabled = false, style = CdsButtonStyle.Secondary)
                CdsIconButton(CdsIcons.Search, contentDescription = "Cerca", onClick = {})
            }
            var filter by remember { mutableStateOf(true) }
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                CdsToggleButton("Solo attivi", pressed = filter, onPressedChange = { filter = it })
                CdsToggleButton("Archiviati", pressed = !filter, onPressedChange = { filter = !it }, small = true)
            }
        }

        Section("Tag, Chip, Avatar, Feature Icon") {
            Row(Modifier.horizontalScroll(rememberScrollState()), horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                CdsTag("Bozza")
                CdsTag("In revisione", tone = CdsTone.Accent, dot = true)
                CdsTag("Pubblicato", tone = CdsTone.Success, dot = true)
                CdsTag("In ritardo", tone = CdsTone.Warning)
                CdsTag("Bloccato", tone = CdsTone.Danger)
                CdsTag("Nuovo", tone = CdsTone.Indigo)
            }
            var chips by remember { mutableStateOf(listOf("Milano", "Ferrara", "Bologna")) }
            Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                chips.forEachIndexed { i, chip ->
                    CdsChip(chip, selected = i == 0, onRemove = { chips = chips - chip })
                }
                CdsChip("Piccolo", small = true)
            }
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.CenterVertically) {
                CdsAvatar("ML", size = 24.dp)
                CdsAvatar("GR")
                CdsAvatar("AB", size = 40.dp)
                CdsAvatar("CD", size = 56.dp)
                CdsFeatureIcon(CdsIcons.Chart, tone = CdsTone.Accent)
                CdsFeatureIcon(CdsIcons.CheckCircle, tone = CdsTone.Success, large = true)
            }
        }

        Section("Card, Alert, Info Note") {
            CdsCard(Modifier.fillMaxWidth()) {
                CdsCardHeader(title = "Report mensile", eyebrow = "Dicembre", body = "Sintesi delle attivita del mese.")
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    CdsButton("Apri report", onClick = {}, size = CdsButtonSize.Sm)
                    CdsButton("Condividi", onClick = {}, size = CdsButtonSize.Sm, style = CdsButtonStyle.Secondary)
                }
            }
            CdsCard(Modifier.fillMaxWidth(), raised = true) {
                CdsStat(value = "1.284", label = "Visite oggi")
            }
            CdsAlert("Backup completato", body = "Tutti i file sono al sicuro.", tone = CdsAlertTone.Success)
            CdsAlert("Spazio quasi esaurito", body = "Libera spazio per continuare.", tone = CdsAlertTone.Warning)
            CdsAlert("Pagamento non riuscito", body = "Aggiorna il metodo di pagamento.", tone = CdsAlertTone.Danger)
            CdsInfoNote("Le modifiche si applicano dal prossimo ciclo.")
            CdsInfoNote("Puoi cambiare piano in ogni momento.", accent = true)
        }

        Section("Text Field") {
            var name by remember { mutableStateOf("") }
            var email by remember { mutableStateOf("mario@") }
            CdsTextField(name, { name = it }, label = "Nome", placeholder = "Mario Rossi", helper = "Come appare nei documenti.")
            CdsTextField(email, { email = it }, label = "Email", error = "Inserisci un indirizzo completo.")
            CdsTextField("", {}, placeholder = "Cerca", leadingIcon = CdsIcons.Search)
        }

        Section("Toggle, Checkbox, Radio") {
            var notify by remember { mutableStateOf(true) }
            var dark by remember { mutableStateOf(false) }
            var terms by remember { mutableStateOf(false) }
            var plan by remember { mutableIntStateOf(1) }
            CdsSwitchField("Notifiche", checked = notify, onCheckedChange = { notify = it }, description = "Avvisi per nuovi messaggi")
            CdsSwitchField("Modalita compatta", checked = dark, onCheckedChange = { dark = it })
            Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.CenterVertically) {
                CdsSwitch(checked = true, onCheckedChange = {}, small = true)
                CdsSwitch(checked = false, onCheckedChange = {}, enabled = false)
                CdsCheckbox(state = androidx.compose.ui.state.ToggleableState.Indeterminate, onClick = {})
                CdsRadio(selected = true, onClick = {})
                CdsRadio(selected = false, onClick = {}, small = true)
            }
            CdsCheckboxField("Accetto i termini", checked = terms, onCheckedChange = { terms = it }, description = "Obbligatorio per continuare")
            CdsRadioGroup(
                options = listOf("Mensile", "Annuale", "A vita"),
                selectedIndex = plan,
                onSelect = { plan = it },
                legend = "Fatturazione",
            )
            CdsRadioCard("Base", selected = plan == 0, onClick = { plan = 0 }, description = "Per iniziare", value = "0 €")
            CdsRadioCard("Pro", selected = plan == 1, onClick = { plan = 1 }, description = "Per i team", value = "12 €")
        }

        Section("List") {
            CdsList(Modifier.fillMaxWidth()) {
                CdsListRow("Profilo", leadingIcon = CdsIcons.User, onClick = {})
                CdsListRow("Calendario", leadingIcon = CdsIcons.Calendar, trailingText = "3", divider = true, onClick = {})
                CdsListRow("Ricerca", subtitle = "Ultima ricerca ieri", leadingIcon = CdsIcons.Search, divider = true, onClick = {})
            }
        }

        Section("Segmented, Progress") {
            var seg by remember { mutableIntStateOf(0) }
            CdsSegmented(listOf("Giorno", "Settimana", "Mese"), selectedIndex = seg, onSelect = { seg = it })
            CdsProgressBar(0.62f)
            CdsProgressBar(1f, tone = CdsTone.Success)
            CdsProgressBar(0.18f, tone = CdsTone.Danger)
        }

        Section("Dashboard") {
            Row(horizontalArrangement = Arrangement.spacedBy(16.dp)) {
                CdsKpiCard(
                    label = "Ricavi",
                    value = "48.200 €",
                    modifier = Modifier.weight(1f),
                    caption = "+12% sul mese",
                    trend = CdsTrend.Up,
                    sparkline = listOf(3f, 4f, 3.5f, 5f, 6f, 5.5f, 7f),
                )
                CdsKpiCard(
                    label = "Resi",
                    value = "37",
                    modifier = Modifier.weight(1f),
                    caption = "-4% sul mese",
                    trend = CdsTrend.Down,
                    sparkline = listOf(7f, 6f, 6.5f, 5f, 4f, 4.5f, 3f),
                )
            }
            CdsBarChart(
                labels = listOf("Lu", "Ma", "Me", "Gi", "Ve", "Sa", "Do"),
                seriesA = listOf(12f, 18f, 9f, 22f, 16f, 6f, 4f),
                seriesB = listOf(6f, 4f, 8f, 5f, 9f, 3f, 2f),
                modifier = Modifier.fillMaxWidth(),
                title = "Ordini",
                subtitle = "Ultimi 7 giorni",
                legendA = "Online",
                legendB = "Negozio",
            )
        }

        Section("Table") {
            var selected by remember { mutableStateOf(setOf(1)) }
            var page by remember { mutableIntStateOf(1) }
            CdsTable(
                columns = listOf(
                    CdsTableColumn("Cliente", weight = 2f),
                    CdsTableColumn("Ore", numeric = true),
                    CdsTableColumn("Importo", weight = 1.4f, numeric = true),
                ),
                rows = listOf(
                    listOf("Rossi Srl", "32 h", "2.400 €"),
                    listOf("Bianchi Spa", "18 h", "1.350 €"),
                    listOf("Verdi & C.", "7 h", "525 €"),
                ),
                modifier = Modifier
                    .fillMaxWidth()
                    .heightIn(max = 420.dp),
                title = "Progetti",
                actions = { CdsButton("Esporta", onClick = {}, size = CdsButtonSize.Sm, style = CdsButtonStyle.Secondary) },
                showSelection = true,
                selectedRows = selected,
                onSelectionChange = { selected = it },
                footer = {
                    CdsPagination(page = page, pageCount = 12, onPageChange = { page = it }, summary = "1-3 di 36")
                },
            )
        }

        Section("Tab Bar") {
            var tab by remember { mutableIntStateOf(0) }
            Box(Modifier.fillMaxWidth(), contentAlignment = Alignment.Center) {
                CdsTabBar(
                    items = listOf(
                        CdsTabItem("Home", CdsIcons.Home),
                        CdsTabItem("Cerca", CdsIcons.Search),
                        CdsTabItem("Profilo", CdsIcons.User),
                    ),
                    selectedIndex = tab,
                    onSelect = { tab = it },
                )
            }
        }

        Section("Raggi concentrici") {
            // Card xl (16) con padding 8: il figlio all'angolo ha raggio 8
            val outer = CdsTheme.radius.xl
            val pad = CdsTheme.spacing.space8
            Box(
                Modifier
                    .width(220.dp)
                    .background(c.surfaceSpecialL0D1, outer.toCdsShape())
                    .padding(pad),
            ) {
                Box(
                    Modifier
                        .fillMaxWidth()
                        .background(c.accentLowEm, concentricRadius(outer, pad).toCdsShape())
                        .padding(12.dp),
                ) {
                    Text("Raggio interno 8", style = t.footnote, color = c.accentMedEm)
                }
            }
        }
    }
}
