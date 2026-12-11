// Clean Design System: token per Swift e SwiftUI.
// FILE GENERATO da scripts/generate.py a partire da tokens.json e tokens.css.
// Non modificarlo a mano: cambia i token e rilancia `python3 scripts/generate.py`.
// Fonte: https://www.figma.com/design/MRBGmYjtBQ1SakMNC7Bjz2 (versione token 3).

import SwiftUI

// MARK: - Colore grezzo

/// Colore sRGB grezzo, indipendente da SwiftUI, UIKit e AppKit.
public struct CDSRGBA: Hashable, Sendable {
    public let red: Double
    public let green: Double
    public let blue: Double
    public let alpha: Double

    public init(red: Double, green: Double, blue: Double, alpha: Double = 1) {
        self.red = red
        self.green = green
        self.blue = blue
        self.alpha = alpha
    }

    /// `CDSRGBA(hex: 0x1D1D1F)` oppure `CDSRGBA(hex: 0xFFFFFF, alpha: 0.72)`.
    public init(hex: UInt32, alpha: Double = 1) {
        self.red = Double((hex >> 16) & 0xFF) / 255
        self.green = Double((hex >> 8) & 0xFF) / 255
        self.blue = Double(hex & 0xFF) / 255
        self.alpha = alpha
    }

    /// Colore SwiftUI statico (non cambia con il tema).
    public var color: Color {
        Color(.sRGB, red: red, green: green, blue: blue, opacity: alpha)
    }
}

// MARK: - Palette grezza (valori esatti dei quattro temi)

/// Valori grezzi di un tema. Una proprietà per ogni variabile della collezione Figma "Color".
public struct CDSRawPalette: Hashable, Sendable {
    /// Figma `accent/high_em`
    public var accentHighEm: CDSRGBA
    /// Figma `accent/high_em_hover`
    public var accentHighEmHover: CDSRGBA
    /// Figma `accent/low_em`
    public var accentLowEm: CDSRGBA
    /// Figma `accent/med_em`
    public var accentMedEm: CDSRGBA
    /// Figma `border/focus`
    public var borderFocus: CDSRGBA
    /// Figma `border/high_em`
    public var borderHighEm: CDSRGBA
    /// Figma `border/low_em`
    public var borderLowEm: CDSRGBA
    /// Figma `border/med_em`
    public var borderMedEm: CDSRGBA
    /// Figma `chart/1`
    public var chart1: CDSRGBA
    /// Figma `chart/2`
    public var chart2: CDSRGBA
    /// Figma `chart/3`
    public var chart3: CDSRGBA
    /// Figma `chart/4`
    public var chart4: CDSRGBA
    /// Figma `chart/5`
    public var chart5: CDSRGBA
    /// Figma `chart/6`
    public var chart6: CDSRGBA
    /// Figma `chart/grid`
    public var chartGrid: CDSRGBA
    /// Figma `danger/high_em`
    public var dangerHighEm: CDSRGBA
    /// Figma `danger/low_em`
    public var dangerLowEm: CDSRGBA
    /// Figma `danger/med_em`
    public var dangerMedEm: CDSRGBA
    /// Figma `indigo/high_em`
    public var indigoHighEm: CDSRGBA
    /// Figma `indigo/low_em`
    public var indigoLowEm: CDSRGBA
    /// Figma `indigo/med_em`
    public var indigoMedEm: CDSRGBA
    /// Figma `info/high_em`
    public var infoHighEm: CDSRGBA
    /// Figma `info/low_em`
    public var infoLowEm: CDSRGBA
    /// Figma `info/med_em`
    public var infoMedEm: CDSRGBA
    /// Figma `success/high_em`
    public var successHighEm: CDSRGBA
    /// Figma `success/low_em`
    public var successLowEm: CDSRGBA
    /// Figma `success/med_em`
    public var successMedEm: CDSRGBA
    /// Figma `surface/glass`
    public var surfaceGlass: CDSRGBA
    /// Figma `surface/s0`
    public var surfaceS0: CDSRGBA
    /// Figma `surface/s1`
    public var surfaceS1: CDSRGBA
    /// Figma `surface/s2`
    public var surfaceS2: CDSRGBA
    /// Figma `surface/s3`
    public var surfaceS3: CDSRGBA
    /// Figma `surface/s4`
    public var surfaceS4: CDSRGBA
    /// Figma `surface/s5`
    public var surfaceS5: CDSRGBA
    /// Figma `surface/special/l0-d1`
    public var surfaceSpecialL0D1: CDSRGBA
    /// Figma `surface/special/l0-d2`
    public var surfaceSpecialL0D2: CDSRGBA
    /// Figma `surface/special/l1-d0`
    public var surfaceSpecialL1D0: CDSRGBA
    /// Figma `surface/special/l2-d3`
    public var surfaceSpecialL2D3: CDSRGBA
    /// Figma `surface/special/l3-d4`
    public var surfaceSpecialL3D4: CDSRGBA
    /// Figma `text/high_em`
    public var textHighEm: CDSRGBA
    /// Figma `text/inverse`
    public var textInverse: CDSRGBA
    /// Figma `text/low_em`
    public var textLowEm: CDSRGBA
    /// Figma `text/med_em`
    public var textMedEm: CDSRGBA
    /// Figma `text/on_accent`
    public var textOnAccent: CDSRGBA
    /// Figma `warning/high_em`
    public var warningHighEm: CDSRGBA
    /// Figma `warning/low_em`
    public var warningLowEm: CDSRGBA
    /// Figma `warning/med_em`
    public var warningMedEm: CDSRGBA

    public init(
        accentHighEm: CDSRGBA,
        accentHighEmHover: CDSRGBA,
        accentLowEm: CDSRGBA,
        accentMedEm: CDSRGBA,
        borderFocus: CDSRGBA,
        borderHighEm: CDSRGBA,
        borderLowEm: CDSRGBA,
        borderMedEm: CDSRGBA,
        chart1: CDSRGBA,
        chart2: CDSRGBA,
        chart3: CDSRGBA,
        chart4: CDSRGBA,
        chart5: CDSRGBA,
        chart6: CDSRGBA,
        chartGrid: CDSRGBA,
        dangerHighEm: CDSRGBA,
        dangerLowEm: CDSRGBA,
        dangerMedEm: CDSRGBA,
        indigoHighEm: CDSRGBA,
        indigoLowEm: CDSRGBA,
        indigoMedEm: CDSRGBA,
        infoHighEm: CDSRGBA,
        infoLowEm: CDSRGBA,
        infoMedEm: CDSRGBA,
        successHighEm: CDSRGBA,
        successLowEm: CDSRGBA,
        successMedEm: CDSRGBA,
        surfaceGlass: CDSRGBA,
        surfaceS0: CDSRGBA,
        surfaceS1: CDSRGBA,
        surfaceS2: CDSRGBA,
        surfaceS3: CDSRGBA,
        surfaceS4: CDSRGBA,
        surfaceS5: CDSRGBA,
        surfaceSpecialL0D1: CDSRGBA,
        surfaceSpecialL0D2: CDSRGBA,
        surfaceSpecialL1D0: CDSRGBA,
        surfaceSpecialL2D3: CDSRGBA,
        surfaceSpecialL3D4: CDSRGBA,
        textHighEm: CDSRGBA,
        textInverse: CDSRGBA,
        textLowEm: CDSRGBA,
        textMedEm: CDSRGBA,
        textOnAccent: CDSRGBA,
        warningHighEm: CDSRGBA,
        warningLowEm: CDSRGBA,
        warningMedEm: CDSRGBA
    ) {
        self.accentHighEm = accentHighEm
        self.accentHighEmHover = accentHighEmHover
        self.accentLowEm = accentLowEm
        self.accentMedEm = accentMedEm
        self.borderFocus = borderFocus
        self.borderHighEm = borderHighEm
        self.borderLowEm = borderLowEm
        self.borderMedEm = borderMedEm
        self.chart1 = chart1
        self.chart2 = chart2
        self.chart3 = chart3
        self.chart4 = chart4
        self.chart5 = chart5
        self.chart6 = chart6
        self.chartGrid = chartGrid
        self.dangerHighEm = dangerHighEm
        self.dangerLowEm = dangerLowEm
        self.dangerMedEm = dangerMedEm
        self.indigoHighEm = indigoHighEm
        self.indigoLowEm = indigoLowEm
        self.indigoMedEm = indigoMedEm
        self.infoHighEm = infoHighEm
        self.infoLowEm = infoLowEm
        self.infoMedEm = infoMedEm
        self.successHighEm = successHighEm
        self.successLowEm = successLowEm
        self.successMedEm = successMedEm
        self.surfaceGlass = surfaceGlass
        self.surfaceS0 = surfaceS0
        self.surfaceS1 = surfaceS1
        self.surfaceS2 = surfaceS2
        self.surfaceS3 = surfaceS3
        self.surfaceS4 = surfaceS4
        self.surfaceS5 = surfaceS5
        self.surfaceSpecialL0D1 = surfaceSpecialL0D1
        self.surfaceSpecialL0D2 = surfaceSpecialL0D2
        self.surfaceSpecialL1D0 = surfaceSpecialL1D0
        self.surfaceSpecialL2D3 = surfaceSpecialL2D3
        self.surfaceSpecialL3D4 = surfaceSpecialL3D4
        self.textHighEm = textHighEm
        self.textInverse = textInverse
        self.textLowEm = textLowEm
        self.textMedEm = textMedEm
        self.textOnAccent = textOnAccent
        self.warningHighEm = warningHighEm
        self.warningLowEm = warningLowEm
        self.warningMedEm = warningMedEm
    }
}

public extension CDSRawPalette {
    /// Tema light.
    static let light = CDSRawPalette(
        accentHighEm: CDSRGBA(hex: 0x0071E3), // #0071E3
        accentHighEmHover: CDSRGBA(hex: 0x0077ED), // #0077ED
        accentLowEm: CDSRGBA(hex: 0xE3EFFC), // #E3EFFC
        accentMedEm: CDSRGBA(hex: 0x0066CC), // #0066CC
        borderFocus: CDSRGBA(hex: 0x0071E3), // #0071E3
        borderHighEm: CDSRGBA(hex: 0x1D1D1F), // #1D1D1F
        borderLowEm: CDSRGBA(hex: 0xD2D2D7), // #D2D2D7
        borderMedEm: CDSRGBA(hex: 0xA1A1A6), // #A1A1A6
        chart1: CDSRGBA(hex: 0x0071E3), // #0071E3
        chart2: CDSRGBA(hex: 0x5E5CE6), // #5E5CE6
        chart3: CDSRGBA(hex: 0x30B0C7), // #30B0C7
        chart4: CDSRGBA(hex: 0x34C759), // #34C759
        chart5: CDSRGBA(hex: 0xFF9500), // #FF9500
        chart6: CDSRGBA(hex: 0xFF2D55), // #FF2D55
        chartGrid: CDSRGBA(hex: 0xE8E8ED), // #E8E8ED
        dangerHighEm: CDSRGBA(hex: 0xFF3B30), // #FF3B30
        dangerLowEm: CDSRGBA(hex: 0xFFE8E6), // #FFE8E6
        dangerMedEm: CDSRGBA(hex: 0xC4000F), // #C4000F
        indigoHighEm: CDSRGBA(hex: 0x5E5CE6), // #5E5CE6
        indigoLowEm: CDSRGBA(hex: 0xECECFB), // #ECECFB
        indigoMedEm: CDSRGBA(hex: 0x4F4CC9), // #4F4CC9
        infoHighEm: CDSRGBA(hex: 0x0071E3), // #0071E3
        infoLowEm: CDSRGBA(hex: 0xE3EFFC), // #E3EFFC
        infoMedEm: CDSRGBA(hex: 0x0066CC), // #0066CC
        successHighEm: CDSRGBA(hex: 0x34C759), // #34C759
        successLowEm: CDSRGBA(hex: 0xE3F5E7), // #E3F5E7
        successMedEm: CDSRGBA(hex: 0x1E7B34), // #1E7B34
        surfaceGlass: CDSRGBA(hex: 0xFFFFFF, alpha: 0.72), // rgba(255, 255, 255, 0.72)
        surfaceS0: CDSRGBA(hex: 0xFFFFFF), // #FFFFFF
        surfaceS1: CDSRGBA(hex: 0xF5F5F7), // #F5F5F7
        surfaceS2: CDSRGBA(hex: 0xE8E8ED), // #E8E8ED
        surfaceS3: CDSRGBA(hex: 0xDCDCE1), // #DCDCE1
        surfaceS4: CDSRGBA(hex: 0xD2D2D7), // #D2D2D7
        surfaceS5: CDSRGBA(hex: 0xAEAEB2), // #AEAEB2
        surfaceSpecialL0D1: CDSRGBA(hex: 0xFFFFFF), // #FFFFFF
        surfaceSpecialL0D2: CDSRGBA(hex: 0xFFFFFF), // #FFFFFF
        surfaceSpecialL1D0: CDSRGBA(hex: 0xF5F5F7), // #F5F5F7
        surfaceSpecialL2D3: CDSRGBA(hex: 0xE8E8ED), // #E8E8ED
        surfaceSpecialL3D4: CDSRGBA(hex: 0xDCDCE1), // #DCDCE1
        textHighEm: CDSRGBA(hex: 0x1D1D1F), // #1D1D1F
        textInverse: CDSRGBA(hex: 0xFFFFFF), // #FFFFFF
        textLowEm: CDSRGBA(hex: 0xA1A1A6), // #A1A1A6
        textMedEm: CDSRGBA(hex: 0x636366), // #636366
        textOnAccent: CDSRGBA(hex: 0xFFFFFF), // #FFFFFF
        warningHighEm: CDSRGBA(hex: 0xFF9500), // #FF9500
        warningLowEm: CDSRGBA(hex: 0xFFF0DB), // #FFF0DB
        warningMedEm: CDSRGBA(hex: 0xA34A00) // #A34A00
    )

    /// Tema dark.
    static let dark = CDSRawPalette(
        accentHighEm: CDSRGBA(hex: 0x0071E3), // #0071E3
        accentHighEmHover: CDSRGBA(hex: 0x147CE5), // #147CE5
        accentLowEm: CDSRGBA(hex: 0x172C43), // #172C43
        accentMedEm: CDSRGBA(hex: 0x3D9FFF), // #3D9FFF
        borderFocus: CDSRGBA(hex: 0x3D9FFF), // #3D9FFF
        borderHighEm: CDSRGBA(hex: 0xF5F5F7), // #F5F5F7
        borderLowEm: CDSRGBA(hex: 0x38383A), // #38383A
        borderMedEm: CDSRGBA(hex: 0x636366), // #636366
        chart1: CDSRGBA(hex: 0x3D9FFF), // #3D9FFF
        chart2: CDSRGBA(hex: 0x9592FF), // #9592FF
        chart3: CDSRGBA(hex: 0x5AC8DA), // #5AC8DA
        chart4: CDSRGBA(hex: 0x30D158), // #30D158
        chart5: CDSRGBA(hex: 0xFF9F0A), // #FF9F0A
        chart6: CDSRGBA(hex: 0xFF375F), // #FF375F
        chartGrid: CDSRGBA(hex: 0x2C2C2E), // #2C2C2E
        dangerHighEm: CDSRGBA(hex: 0xFF6E66), // #FF6E66
        dangerLowEm: CDSRGBA(hex: 0x432424), // #432424
        dangerMedEm: CDSRGBA(hex: 0xFF6E66), // #FF6E66
        indigoHighEm: CDSRGBA(hex: 0x9592FF), // #9592FF
        indigoLowEm: CDSRGBA(hex: 0x2A2945), // #2A2945
        indigoMedEm: CDSRGBA(hex: 0x9592FF), // #9592FF
        infoHighEm: CDSRGBA(hex: 0x3D9FFF), // #3D9FFF
        infoLowEm: CDSRGBA(hex: 0x172C43), // #172C43
        infoMedEm: CDSRGBA(hex: 0x3D9FFF), // #3D9FFF
        successHighEm: CDSRGBA(hex: 0x30D158), // #30D158
        successLowEm: CDSRGBA(hex: 0x1F3A26), // #1F3A26
        successMedEm: CDSRGBA(hex: 0x34D260), // #34D260
        surfaceGlass: CDSRGBA(hex: 0x1D1D1F, alpha: 0.72), // rgba(29, 29, 31, 0.72)
        surfaceS0: CDSRGBA(hex: 0x000000), // #000000
        surfaceS1: CDSRGBA(hex: 0x1C1C1E), // #1C1C1E
        surfaceS2: CDSRGBA(hex: 0x2C2C2E), // #2C2C2E
        surfaceS3: CDSRGBA(hex: 0x3A3A3C), // #3A3A3C
        surfaceS4: CDSRGBA(hex: 0x48484A), // #48484A
        surfaceS5: CDSRGBA(hex: 0x636366), // #636366
        surfaceSpecialL0D1: CDSRGBA(hex: 0x1C1C1E), // #1C1C1E
        surfaceSpecialL0D2: CDSRGBA(hex: 0x2C2C2E), // #2C2C2E
        surfaceSpecialL1D0: CDSRGBA(hex: 0x000000), // #000000
        surfaceSpecialL2D3: CDSRGBA(hex: 0x3A3A3C), // #3A3A3C
        surfaceSpecialL3D4: CDSRGBA(hex: 0x48484A), // #48484A
        textHighEm: CDSRGBA(hex: 0xF5F5F7), // #F5F5F7
        textInverse: CDSRGBA(hex: 0x1D1D1F), // #1D1D1F
        textLowEm: CDSRGBA(hex: 0x636366), // #636366
        textMedEm: CDSRGBA(hex: 0xAEAEB2), // #AEAEB2
        textOnAccent: CDSRGBA(hex: 0xFFFFFF), // #FFFFFF
        warningHighEm: CDSRGBA(hex: 0xFF9F0A), // #FF9F0A
        warningLowEm: CDSRGBA(hex: 0x42321A), // #42321A
        warningMedEm: CDSRGBA(hex: 0xFFA424) // #FFA424
    )

    /// Tema graphite.
    static let graphite = CDSRawPalette(
        accentHighEm: CDSRGBA(hex: 0x1D1D1F), // #1D1D1F
        accentHighEmHover: CDSRGBA(hex: 0x48484A), // #48484A
        accentLowEm: CDSRGBA(hex: 0xE8E8ED), // #E8E8ED
        accentMedEm: CDSRGBA(hex: 0x1D1D1F), // #1D1D1F
        borderFocus: CDSRGBA(hex: 0x636366), // #636366
        borderHighEm: CDSRGBA(hex: 0x1D1D1F), // #1D1D1F
        borderLowEm: CDSRGBA(hex: 0xD2D2D7), // #D2D2D7
        borderMedEm: CDSRGBA(hex: 0xA1A1A6), // #A1A1A6
        chart1: CDSRGBA(hex: 0x1D1D1F), // #1D1D1F
        chart2: CDSRGBA(hex: 0x5E5CE6), // #5E5CE6
        chart3: CDSRGBA(hex: 0x30B0C7), // #30B0C7
        chart4: CDSRGBA(hex: 0x34C759), // #34C759
        chart5: CDSRGBA(hex: 0xFF9500), // #FF9500
        chart6: CDSRGBA(hex: 0xFF2D55), // #FF2D55
        chartGrid: CDSRGBA(hex: 0xE8E8ED), // #E8E8ED
        dangerHighEm: CDSRGBA(hex: 0xFF3B30), // #FF3B30
        dangerLowEm: CDSRGBA(hex: 0xFFE8E6), // #FFE8E6
        dangerMedEm: CDSRGBA(hex: 0xC4000F), // #C4000F
        indigoHighEm: CDSRGBA(hex: 0x5E5CE6), // #5E5CE6
        indigoLowEm: CDSRGBA(hex: 0xECECFB), // #ECECFB
        indigoMedEm: CDSRGBA(hex: 0x4F4CC9), // #4F4CC9
        infoHighEm: CDSRGBA(hex: 0x0071E3), // #0071E3
        infoLowEm: CDSRGBA(hex: 0xE3EFFC), // #E3EFFC
        infoMedEm: CDSRGBA(hex: 0x0066CC), // #0066CC
        successHighEm: CDSRGBA(hex: 0x34C759), // #34C759
        successLowEm: CDSRGBA(hex: 0xE3F5E7), // #E3F5E7
        successMedEm: CDSRGBA(hex: 0x1E7B34), // #1E7B34
        surfaceGlass: CDSRGBA(hex: 0xFFFFFF, alpha: 0.72), // rgba(255, 255, 255, 0.72)
        surfaceS0: CDSRGBA(hex: 0xFFFFFF), // #FFFFFF
        surfaceS1: CDSRGBA(hex: 0xF5F5F7), // #F5F5F7
        surfaceS2: CDSRGBA(hex: 0xE8E8ED), // #E8E8ED
        surfaceS3: CDSRGBA(hex: 0xDCDCE1), // #DCDCE1
        surfaceS4: CDSRGBA(hex: 0xD2D2D7), // #D2D2D7
        surfaceS5: CDSRGBA(hex: 0xAEAEB2), // #AEAEB2
        surfaceSpecialL0D1: CDSRGBA(hex: 0xFFFFFF), // #FFFFFF
        surfaceSpecialL0D2: CDSRGBA(hex: 0xFFFFFF), // #FFFFFF
        surfaceSpecialL1D0: CDSRGBA(hex: 0xF5F5F7), // #F5F5F7
        surfaceSpecialL2D3: CDSRGBA(hex: 0xE8E8ED), // #E8E8ED
        surfaceSpecialL3D4: CDSRGBA(hex: 0xDCDCE1), // #DCDCE1
        textHighEm: CDSRGBA(hex: 0x1D1D1F), // #1D1D1F
        textInverse: CDSRGBA(hex: 0xFFFFFF), // #FFFFFF
        textLowEm: CDSRGBA(hex: 0xA1A1A6), // #A1A1A6
        textMedEm: CDSRGBA(hex: 0x636366), // #636366
        textOnAccent: CDSRGBA(hex: 0xFFFFFF), // #FFFFFF
        warningHighEm: CDSRGBA(hex: 0xFF9500), // #FF9500
        warningLowEm: CDSRGBA(hex: 0xFFF0DB), // #FFF0DB
        warningMedEm: CDSRGBA(hex: 0xA34A00) // #A34A00
    )

    /// Tema midnight.
    static let midnight = CDSRawPalette(
        accentHighEm: CDSRGBA(hex: 0xF5F5F7), // #F5F5F7
        accentHighEmHover: CDSRGBA(hex: 0xAEAEB2), // #AEAEB2
        accentLowEm: CDSRGBA(hex: 0x2C2C2E), // #2C2C2E
        accentMedEm: CDSRGBA(hex: 0xF5F5F7), // #F5F5F7
        borderFocus: CDSRGBA(hex: 0xAEAEB2), // #AEAEB2
        borderHighEm: CDSRGBA(hex: 0xF5F5F7), // #F5F5F7
        borderLowEm: CDSRGBA(hex: 0x38383A), // #38383A
        borderMedEm: CDSRGBA(hex: 0x636366), // #636366
        chart1: CDSRGBA(hex: 0xF5F5F7), // #F5F5F7
        chart2: CDSRGBA(hex: 0x9592FF), // #9592FF
        chart3: CDSRGBA(hex: 0x5AC8DA), // #5AC8DA
        chart4: CDSRGBA(hex: 0x30D158), // #30D158
        chart5: CDSRGBA(hex: 0xFF9F0A), // #FF9F0A
        chart6: CDSRGBA(hex: 0xFF375F), // #FF375F
        chartGrid: CDSRGBA(hex: 0x2C2C2E), // #2C2C2E
        dangerHighEm: CDSRGBA(hex: 0xFF6E66), // #FF6E66
        dangerLowEm: CDSRGBA(hex: 0x432424), // #432424
        dangerMedEm: CDSRGBA(hex: 0xFF6E66), // #FF6E66
        indigoHighEm: CDSRGBA(hex: 0x9592FF), // #9592FF
        indigoLowEm: CDSRGBA(hex: 0x2A2945), // #2A2945
        indigoMedEm: CDSRGBA(hex: 0x9592FF), // #9592FF
        infoHighEm: CDSRGBA(hex: 0x3D9FFF), // #3D9FFF
        infoLowEm: CDSRGBA(hex: 0x172C43), // #172C43
        infoMedEm: CDSRGBA(hex: 0x3D9FFF), // #3D9FFF
        successHighEm: CDSRGBA(hex: 0x30D158), // #30D158
        successLowEm: CDSRGBA(hex: 0x1F3A26), // #1F3A26
        successMedEm: CDSRGBA(hex: 0x34D260), // #34D260
        surfaceGlass: CDSRGBA(hex: 0x1D1D1F, alpha: 0.72), // rgba(29, 29, 31, 0.72)
        surfaceS0: CDSRGBA(hex: 0x000000), // #000000
        surfaceS1: CDSRGBA(hex: 0x1C1C1E), // #1C1C1E
        surfaceS2: CDSRGBA(hex: 0x2C2C2E), // #2C2C2E
        surfaceS3: CDSRGBA(hex: 0x3A3A3C), // #3A3A3C
        surfaceS4: CDSRGBA(hex: 0x48484A), // #48484A
        surfaceS5: CDSRGBA(hex: 0x636366), // #636366
        surfaceSpecialL0D1: CDSRGBA(hex: 0x1C1C1E), // #1C1C1E
        surfaceSpecialL0D2: CDSRGBA(hex: 0x2C2C2E), // #2C2C2E
        surfaceSpecialL1D0: CDSRGBA(hex: 0x000000), // #000000
        surfaceSpecialL2D3: CDSRGBA(hex: 0x3A3A3C), // #3A3A3C
        surfaceSpecialL3D4: CDSRGBA(hex: 0x48484A), // #48484A
        textHighEm: CDSRGBA(hex: 0xF5F5F7), // #F5F5F7
        textInverse: CDSRGBA(hex: 0x1D1D1F), // #1D1D1F
        textLowEm: CDSRGBA(hex: 0x636366), // #636366
        textMedEm: CDSRGBA(hex: 0xAEAEB2), // #AEAEB2
        textOnAccent: CDSRGBA(hex: 0x1D1D1F), // #1D1D1F
        warningHighEm: CDSRGBA(hex: 0xFF9F0A), // #FF9F0A
        warningLowEm: CDSRGBA(hex: 0x42321A), // #42321A
        warningMedEm: CDSRGBA(hex: 0xFFA424) // #FFA424
    )
}

// MARK: - Palette SwiftUI

/// Tutti i colori di un tema come `Color` SwiftUI.
/// Leggila nei componenti con `@Environment(\.cdsPalette)`: così graphite e midnight funzionano.
public struct CDSPalette {
    /// Schema colore forzato dal tema. `nil` significa: segue il sistema (light o dark).
    public let colorScheme: ColorScheme?
    /// Figma `accent/high_em`
    public let accentHighEm: Color
    /// Figma `accent/high_em_hover`
    public let accentHighEmHover: Color
    /// Figma `accent/low_em`
    public let accentLowEm: Color
    /// Figma `accent/med_em`
    public let accentMedEm: Color
    /// Figma `border/focus`
    public let borderFocus: Color
    /// Figma `border/high_em`
    public let borderHighEm: Color
    /// Figma `border/low_em`
    public let borderLowEm: Color
    /// Figma `border/med_em`
    public let borderMedEm: Color
    /// Figma `chart/1`
    public let chart1: Color
    /// Figma `chart/2`
    public let chart2: Color
    /// Figma `chart/3`
    public let chart3: Color
    /// Figma `chart/4`
    public let chart4: Color
    /// Figma `chart/5`
    public let chart5: Color
    /// Figma `chart/6`
    public let chart6: Color
    /// Figma `chart/grid`
    public let chartGrid: Color
    /// Figma `danger/high_em`
    public let dangerHighEm: Color
    /// Figma `danger/low_em`
    public let dangerLowEm: Color
    /// Figma `danger/med_em`
    public let dangerMedEm: Color
    /// Figma `indigo/high_em`
    public let indigoHighEm: Color
    /// Figma `indigo/low_em`
    public let indigoLowEm: Color
    /// Figma `indigo/med_em`
    public let indigoMedEm: Color
    /// Figma `info/high_em`
    public let infoHighEm: Color
    /// Figma `info/low_em`
    public let infoLowEm: Color
    /// Figma `info/med_em`
    public let infoMedEm: Color
    /// Figma `success/high_em`
    public let successHighEm: Color
    /// Figma `success/low_em`
    public let successLowEm: Color
    /// Figma `success/med_em`
    public let successMedEm: Color
    /// Figma `surface/glass`
    public let surfaceGlass: Color
    /// Figma `surface/s0`
    public let surfaceS0: Color
    /// Figma `surface/s1`
    public let surfaceS1: Color
    /// Figma `surface/s2`
    public let surfaceS2: Color
    /// Figma `surface/s3`
    public let surfaceS3: Color
    /// Figma `surface/s4`
    public let surfaceS4: Color
    /// Figma `surface/s5`
    public let surfaceS5: Color
    /// Figma `surface/special/l0-d1`
    public let surfaceSpecialL0D1: Color
    /// Figma `surface/special/l0-d2`
    public let surfaceSpecialL0D2: Color
    /// Figma `surface/special/l1-d0`
    public let surfaceSpecialL1D0: Color
    /// Figma `surface/special/l2-d3`
    public let surfaceSpecialL2D3: Color
    /// Figma `surface/special/l3-d4`
    public let surfaceSpecialL3D4: Color
    /// Figma `text/high_em`
    public let textHighEm: Color
    /// Figma `text/inverse`
    public let textInverse: Color
    /// Figma `text/low_em`
    public let textLowEm: Color
    /// Figma `text/med_em`
    public let textMedEm: Color
    /// Figma `text/on_accent`
    public let textOnAccent: Color
    /// Figma `warning/high_em`
    public let warningHighEm: Color
    /// Figma `warning/low_em`
    public let warningLowEm: Color
    /// Figma `warning/med_em`
    public let warningMedEm: Color

    /// Palette statica da un tema grezzo.
    public init(_ raw: CDSRawPalette, colorScheme: ColorScheme?) {
        self.colorScheme = colorScheme
        self.accentHighEm = raw.accentHighEm.color
        self.accentHighEmHover = raw.accentHighEmHover.color
        self.accentLowEm = raw.accentLowEm.color
        self.accentMedEm = raw.accentMedEm.color
        self.borderFocus = raw.borderFocus.color
        self.borderHighEm = raw.borderHighEm.color
        self.borderLowEm = raw.borderLowEm.color
        self.borderMedEm = raw.borderMedEm.color
        self.chart1 = raw.chart1.color
        self.chart2 = raw.chart2.color
        self.chart3 = raw.chart3.color
        self.chart4 = raw.chart4.color
        self.chart5 = raw.chart5.color
        self.chart6 = raw.chart6.color
        self.chartGrid = raw.chartGrid.color
        self.dangerHighEm = raw.dangerHighEm.color
        self.dangerLowEm = raw.dangerLowEm.color
        self.dangerMedEm = raw.dangerMedEm.color
        self.indigoHighEm = raw.indigoHighEm.color
        self.indigoLowEm = raw.indigoLowEm.color
        self.indigoMedEm = raw.indigoMedEm.color
        self.infoHighEm = raw.infoHighEm.color
        self.infoLowEm = raw.infoLowEm.color
        self.infoMedEm = raw.infoMedEm.color
        self.successHighEm = raw.successHighEm.color
        self.successLowEm = raw.successLowEm.color
        self.successMedEm = raw.successMedEm.color
        self.surfaceGlass = raw.surfaceGlass.color
        self.surfaceS0 = raw.surfaceS0.color
        self.surfaceS1 = raw.surfaceS1.color
        self.surfaceS2 = raw.surfaceS2.color
        self.surfaceS3 = raw.surfaceS3.color
        self.surfaceS4 = raw.surfaceS4.color
        self.surfaceS5 = raw.surfaceS5.color
        self.surfaceSpecialL0D1 = raw.surfaceSpecialL0D1.color
        self.surfaceSpecialL0D2 = raw.surfaceSpecialL0D2.color
        self.surfaceSpecialL1D0 = raw.surfaceSpecialL1D0.color
        self.surfaceSpecialL2D3 = raw.surfaceSpecialL2D3.color
        self.surfaceSpecialL3D4 = raw.surfaceSpecialL3D4.color
        self.textHighEm = raw.textHighEm.color
        self.textInverse = raw.textInverse.color
        self.textLowEm = raw.textLowEm.color
        self.textMedEm = raw.textMedEm.color
        self.textOnAccent = raw.textOnAccent.color
        self.warningHighEm = raw.warningHighEm.color
        self.warningLowEm = raw.warningLowEm.color
        self.warningMedEm = raw.warningMedEm.color
    }

    /// Palette dinamica: ogni colore si risolve in base all'aspetto del sistema.
    public init(light: CDSRawPalette, dark: CDSRawPalette) {
        self.colorScheme = nil
        self.accentHighEm = Color.cdsDynamic(light: light.accentHighEm, dark: dark.accentHighEm)
        self.accentHighEmHover = Color.cdsDynamic(light: light.accentHighEmHover, dark: dark.accentHighEmHover)
        self.accentLowEm = Color.cdsDynamic(light: light.accentLowEm, dark: dark.accentLowEm)
        self.accentMedEm = Color.cdsDynamic(light: light.accentMedEm, dark: dark.accentMedEm)
        self.borderFocus = Color.cdsDynamic(light: light.borderFocus, dark: dark.borderFocus)
        self.borderHighEm = Color.cdsDynamic(light: light.borderHighEm, dark: dark.borderHighEm)
        self.borderLowEm = Color.cdsDynamic(light: light.borderLowEm, dark: dark.borderLowEm)
        self.borderMedEm = Color.cdsDynamic(light: light.borderMedEm, dark: dark.borderMedEm)
        self.chart1 = Color.cdsDynamic(light: light.chart1, dark: dark.chart1)
        self.chart2 = Color.cdsDynamic(light: light.chart2, dark: dark.chart2)
        self.chart3 = Color.cdsDynamic(light: light.chart3, dark: dark.chart3)
        self.chart4 = Color.cdsDynamic(light: light.chart4, dark: dark.chart4)
        self.chart5 = Color.cdsDynamic(light: light.chart5, dark: dark.chart5)
        self.chart6 = Color.cdsDynamic(light: light.chart6, dark: dark.chart6)
        self.chartGrid = Color.cdsDynamic(light: light.chartGrid, dark: dark.chartGrid)
        self.dangerHighEm = Color.cdsDynamic(light: light.dangerHighEm, dark: dark.dangerHighEm)
        self.dangerLowEm = Color.cdsDynamic(light: light.dangerLowEm, dark: dark.dangerLowEm)
        self.dangerMedEm = Color.cdsDynamic(light: light.dangerMedEm, dark: dark.dangerMedEm)
        self.indigoHighEm = Color.cdsDynamic(light: light.indigoHighEm, dark: dark.indigoHighEm)
        self.indigoLowEm = Color.cdsDynamic(light: light.indigoLowEm, dark: dark.indigoLowEm)
        self.indigoMedEm = Color.cdsDynamic(light: light.indigoMedEm, dark: dark.indigoMedEm)
        self.infoHighEm = Color.cdsDynamic(light: light.infoHighEm, dark: dark.infoHighEm)
        self.infoLowEm = Color.cdsDynamic(light: light.infoLowEm, dark: dark.infoLowEm)
        self.infoMedEm = Color.cdsDynamic(light: light.infoMedEm, dark: dark.infoMedEm)
        self.successHighEm = Color.cdsDynamic(light: light.successHighEm, dark: dark.successHighEm)
        self.successLowEm = Color.cdsDynamic(light: light.successLowEm, dark: dark.successLowEm)
        self.successMedEm = Color.cdsDynamic(light: light.successMedEm, dark: dark.successMedEm)
        self.surfaceGlass = Color.cdsDynamic(light: light.surfaceGlass, dark: dark.surfaceGlass)
        self.surfaceS0 = Color.cdsDynamic(light: light.surfaceS0, dark: dark.surfaceS0)
        self.surfaceS1 = Color.cdsDynamic(light: light.surfaceS1, dark: dark.surfaceS1)
        self.surfaceS2 = Color.cdsDynamic(light: light.surfaceS2, dark: dark.surfaceS2)
        self.surfaceS3 = Color.cdsDynamic(light: light.surfaceS3, dark: dark.surfaceS3)
        self.surfaceS4 = Color.cdsDynamic(light: light.surfaceS4, dark: dark.surfaceS4)
        self.surfaceS5 = Color.cdsDynamic(light: light.surfaceS5, dark: dark.surfaceS5)
        self.surfaceSpecialL0D1 = Color.cdsDynamic(light: light.surfaceSpecialL0D1, dark: dark.surfaceSpecialL0D1)
        self.surfaceSpecialL0D2 = Color.cdsDynamic(light: light.surfaceSpecialL0D2, dark: dark.surfaceSpecialL0D2)
        self.surfaceSpecialL1D0 = Color.cdsDynamic(light: light.surfaceSpecialL1D0, dark: dark.surfaceSpecialL1D0)
        self.surfaceSpecialL2D3 = Color.cdsDynamic(light: light.surfaceSpecialL2D3, dark: dark.surfaceSpecialL2D3)
        self.surfaceSpecialL3D4 = Color.cdsDynamic(light: light.surfaceSpecialL3D4, dark: dark.surfaceSpecialL3D4)
        self.textHighEm = Color.cdsDynamic(light: light.textHighEm, dark: dark.textHighEm)
        self.textInverse = Color.cdsDynamic(light: light.textInverse, dark: dark.textInverse)
        self.textLowEm = Color.cdsDynamic(light: light.textLowEm, dark: dark.textLowEm)
        self.textMedEm = Color.cdsDynamic(light: light.textMedEm, dark: dark.textMedEm)
        self.textOnAccent = Color.cdsDynamic(light: light.textOnAccent, dark: dark.textOnAccent)
        self.warningHighEm = Color.cdsDynamic(light: light.warningHighEm, dark: dark.warningHighEm)
        self.warningLowEm = Color.cdsDynamic(light: light.warningLowEm, dark: dark.warningLowEm)
        self.warningMedEm = Color.cdsDynamic(light: light.warningMedEm, dark: dark.warningMedEm)
    }
}

public extension CDSPalette {
    /// Segue il sistema: light in chiaro, dark in scuro.
    static let system = CDSPalette(light: .light, dark: .dark)
    static let light = CDSPalette(CDSRawPalette.light, colorScheme: .light)
    static let dark = CDSPalette(CDSRawPalette.dark, colorScheme: .dark)
    static let graphite = CDSPalette(CDSRawPalette.graphite, colorScheme: .light)
    static let midnight = CDSPalette(CDSRawPalette.midnight, colorScheme: .dark)
}

// MARK: - CDSColor (code syntax iOS delle variabili Figma)

/// Colori dinamici light/dark del sistema. Esempio: `CDSColor.textHighEm`.
/// Per graphite e midnight usa `@Environment(\.cdsPalette)`.
public enum CDSColor {
    /// Figma `accent/high_em`. Light #0071E3, dark #0071E3.
    public static var accentHighEm: Color { CDSPalette.system.accentHighEm }
    /// Figma `accent/high_em_hover`. Light #0077ED, dark #147CE5.
    public static var accentHighEmHover: Color { CDSPalette.system.accentHighEmHover }
    /// Figma `accent/low_em`. Light #E3EFFC, dark #172C43.
    public static var accentLowEm: Color { CDSPalette.system.accentLowEm }
    /// Figma `accent/med_em`. Light #0066CC, dark #3D9FFF.
    public static var accentMedEm: Color { CDSPalette.system.accentMedEm }
    /// Figma `border/focus`. Light #0071E3, dark #3D9FFF.
    public static var borderFocus: Color { CDSPalette.system.borderFocus }
    /// Figma `border/high_em`. Light #1D1D1F, dark #F5F5F7.
    public static var borderHighEm: Color { CDSPalette.system.borderHighEm }
    /// Figma `border/low_em`. Light #D2D2D7, dark #38383A.
    public static var borderLowEm: Color { CDSPalette.system.borderLowEm }
    /// Figma `border/med_em`. Light #A1A1A6, dark #636366.
    public static var borderMedEm: Color { CDSPalette.system.borderMedEm }
    /// Figma `chart/1`. Light #0071E3, dark #3D9FFF.
    public static var chart1: Color { CDSPalette.system.chart1 }
    /// Figma `chart/2`. Light #5E5CE6, dark #9592FF.
    public static var chart2: Color { CDSPalette.system.chart2 }
    /// Figma `chart/3`. Light #30B0C7, dark #5AC8DA.
    public static var chart3: Color { CDSPalette.system.chart3 }
    /// Figma `chart/4`. Light #34C759, dark #30D158.
    public static var chart4: Color { CDSPalette.system.chart4 }
    /// Figma `chart/5`. Light #FF9500, dark #FF9F0A.
    public static var chart5: Color { CDSPalette.system.chart5 }
    /// Figma `chart/6`. Light #FF2D55, dark #FF375F.
    public static var chart6: Color { CDSPalette.system.chart6 }
    /// Figma `chart/grid`. Light #E8E8ED, dark #2C2C2E.
    public static var chartGrid: Color { CDSPalette.system.chartGrid }
    /// Figma `danger/high_em`. Light #FF3B30, dark #FF6E66.
    public static var dangerHighEm: Color { CDSPalette.system.dangerHighEm }
    /// Figma `danger/low_em`. Light #FFE8E6, dark #432424.
    public static var dangerLowEm: Color { CDSPalette.system.dangerLowEm }
    /// Figma `danger/med_em`. Light #C4000F, dark #FF6E66.
    public static var dangerMedEm: Color { CDSPalette.system.dangerMedEm }
    /// Figma `indigo/high_em`. Light #5E5CE6, dark #9592FF.
    public static var indigoHighEm: Color { CDSPalette.system.indigoHighEm }
    /// Figma `indigo/low_em`. Light #ECECFB, dark #2A2945.
    public static var indigoLowEm: Color { CDSPalette.system.indigoLowEm }
    /// Figma `indigo/med_em`. Light #4F4CC9, dark #9592FF.
    public static var indigoMedEm: Color { CDSPalette.system.indigoMedEm }
    /// Figma `info/high_em`. Light #0071E3, dark #3D9FFF.
    public static var infoHighEm: Color { CDSPalette.system.infoHighEm }
    /// Figma `info/low_em`. Light #E3EFFC, dark #172C43.
    public static var infoLowEm: Color { CDSPalette.system.infoLowEm }
    /// Figma `info/med_em`. Light #0066CC, dark #3D9FFF.
    public static var infoMedEm: Color { CDSPalette.system.infoMedEm }
    /// Figma `success/high_em`. Light #34C759, dark #30D158.
    public static var successHighEm: Color { CDSPalette.system.successHighEm }
    /// Figma `success/low_em`. Light #E3F5E7, dark #1F3A26.
    public static var successLowEm: Color { CDSPalette.system.successLowEm }
    /// Figma `success/med_em`. Light #1E7B34, dark #34D260.
    public static var successMedEm: Color { CDSPalette.system.successMedEm }
    /// Figma `surface/glass`. Light rgba(255, 255, 255, 0.72), dark rgba(29, 29, 31, 0.72).
    public static var surfaceGlass: Color { CDSPalette.system.surfaceGlass }
    /// Figma `surface/s0`. Light #FFFFFF, dark #000000.
    public static var surfaceS0: Color { CDSPalette.system.surfaceS0 }
    /// Figma `surface/s1`. Light #F5F5F7, dark #1C1C1E.
    public static var surfaceS1: Color { CDSPalette.system.surfaceS1 }
    /// Figma `surface/s2`. Light #E8E8ED, dark #2C2C2E.
    public static var surfaceS2: Color { CDSPalette.system.surfaceS2 }
    /// Figma `surface/s3`. Light #DCDCE1, dark #3A3A3C.
    public static var surfaceS3: Color { CDSPalette.system.surfaceS3 }
    /// Figma `surface/s4`. Light #D2D2D7, dark #48484A.
    public static var surfaceS4: Color { CDSPalette.system.surfaceS4 }
    /// Figma `surface/s5`. Light #AEAEB2, dark #636366.
    public static var surfaceS5: Color { CDSPalette.system.surfaceS5 }
    /// Figma `surface/special/l0-d1`. Light #FFFFFF, dark #1C1C1E.
    public static var surfaceSpecialL0D1: Color { CDSPalette.system.surfaceSpecialL0D1 }
    /// Figma `surface/special/l0-d2`. Light #FFFFFF, dark #2C2C2E.
    public static var surfaceSpecialL0D2: Color { CDSPalette.system.surfaceSpecialL0D2 }
    /// Figma `surface/special/l1-d0`. Light #F5F5F7, dark #000000.
    public static var surfaceSpecialL1D0: Color { CDSPalette.system.surfaceSpecialL1D0 }
    /// Figma `surface/special/l2-d3`. Light #E8E8ED, dark #3A3A3C.
    public static var surfaceSpecialL2D3: Color { CDSPalette.system.surfaceSpecialL2D3 }
    /// Figma `surface/special/l3-d4`. Light #DCDCE1, dark #48484A.
    public static var surfaceSpecialL3D4: Color { CDSPalette.system.surfaceSpecialL3D4 }
    /// Figma `text/high_em`. Light #1D1D1F, dark #F5F5F7.
    public static var textHighEm: Color { CDSPalette.system.textHighEm }
    /// Figma `text/inverse`. Light #FFFFFF, dark #1D1D1F.
    public static var textInverse: Color { CDSPalette.system.textInverse }
    /// Figma `text/low_em`. Light #A1A1A6, dark #636366.
    public static var textLowEm: Color { CDSPalette.system.textLowEm }
    /// Figma `text/med_em`. Light #636366, dark #AEAEB2.
    public static var textMedEm: Color { CDSPalette.system.textMedEm }
    /// Figma `text/on_accent`. Light #FFFFFF, dark #FFFFFF.
    public static var textOnAccent: Color { CDSPalette.system.textOnAccent }
    /// Figma `warning/high_em`. Light #FF9500, dark #FF9F0A.
    public static var warningHighEm: Color { CDSPalette.system.warningHighEm }
    /// Figma `warning/low_em`. Light #FFF0DB, dark #42321A.
    public static var warningLowEm: Color { CDSPalette.system.warningLowEm }
    /// Figma `warning/med_em`. Light #A34A00, dark #FFA424.
    public static var warningMedEm: Color { CDSPalette.system.warningMedEm }
}

// MARK: - Spazi, raggi, controlli

/// Scala degli spazi (collezione Figma Dimension, `space/*`).
public enum CDSSpacing {
    /// Figma `space/2`
    public static let space2: CGFloat = 2
    /// Figma `space/4`
    public static let space4: CGFloat = 4
    /// Figma `space/8`
    public static let space8: CGFloat = 8
    /// Figma `space/12`
    public static let space12: CGFloat = 12
    /// Figma `space/16`
    public static let space16: CGFloat = 16
    /// Figma `space/20`
    public static let space20: CGFloat = 20
    /// Figma `space/24`
    public static let space24: CGFloat = 24
    /// Figma `space/32`
    public static let space32: CGFloat = 32
    /// Figma `space/40`
    public static let space40: CGFloat = 40
    /// Figma `space/48`
    public static let space48: CGFloat = 48
    /// Figma `space/64`
    public static let space64: CGFloat = 64
    /// Figma `space/80`
    public static let space80: CGFloat = 80
}

/// Scala dei raggi (`radius/*`). Usa sempre angoli continui: vedi `Shapes.swift`.
public enum CDSRadius {
    /// Figma `radius/none`
    public static let none: CGFloat = 0
    /// Figma `radius/xs`
    public static let xs: CGFloat = 4
    /// Figma `radius/sm`
    public static let sm: CGFloat = 6
    /// Figma `radius/md`
    public static let md: CGFloat = 8
    /// Figma `radius/lg`
    public static let lg: CGFloat = 12
    /// Figma `radius/xl`
    public static let xl: CGFloat = 16
    /// Figma `radius/2xl`
    public static let xxl: CGFloat = 24
    /// Figma `radius/20`
    public static let r20: CGFloat = 20
    /// Figma `radius/32`
    public static let r32: CGFloat = 32
    /// Figma `radius/full`
    public static let full: CGFloat = 9999

    /// Valori finiti della scala in ordine crescente, usati per arrotondare per difetto.
    public static let scale: [CGFloat] = [0, 4, 6, 8, 12, 16, 20, 24, 32]

    /// Corner smoothing di Figma (0.6). In SwiftUI equivale a `RoundedCornerStyle.continuous`.
    public static let cornerSmoothing: Double = 0.6
}

/// Altezze dei controlli (`control/*`).
public enum CDSControl {
    /// Figma `control/sm`
    public static let sm: CGFloat = 28
    /// Figma `control/md`
    public static let md: CGFloat = 36
    /// Figma `control/lg`
    public static let lg: CGFloat = 44
}

// MARK: - Elevazione

/// Un livello di ombra CSS: x, y, blur, spread, colore.
public struct CDSShadowLayer: Hashable, Sendable {
    public let x: CGFloat
    public let y: CGFloat
    public let blur: CGFloat
    public let spread: CGFloat
    public let color: CDSRGBA
}

public enum CDSElevationTokens {
    /// `--elevation-1` ... `--elevation-6` del tema chiaro.
    public static let light: [Int: [CDSShadowLayer]] = [
        1: [CDSShadowLayer(x: 0.0, y: 1.0, blur: 2.0, spread: 0.0, color: CDSRGBA(hex: 0x000000, alpha: 0.04)), CDSShadowLayer(x: 0.0, y: 4.0, blur: 12.0, spread: 0.0, color: CDSRGBA(hex: 0x000000, alpha: 0.06))],
        2: [CDSShadowLayer(x: 0.0, y: 1.0, blur: 3.0, spread: 0.0, color: CDSRGBA(hex: 0x000000, alpha: 0.05)), CDSShadowLayer(x: 0.0, y: 8.0, blur: 20.0, spread: -4.0, color: CDSRGBA(hex: 0x000000, alpha: 0.08))],
        3: [CDSShadowLayer(x: 0.0, y: 1.0, blur: 2.0, spread: 0.0, color: CDSRGBA(hex: 0x000000, alpha: 0.06)), CDSShadowLayer(x: 0.0, y: 12.0, blur: 32.0, spread: -8.0, color: CDSRGBA(hex: 0x000000, alpha: 0.18))],
        4: [CDSShadowLayer(x: 0.0, y: 2.0, blur: 6.0, spread: 0.0, color: CDSRGBA(hex: 0x000000, alpha: 0.08)), CDSShadowLayer(x: 0.0, y: 24.0, blur: 60.0, spread: -12.0, color: CDSRGBA(hex: 0x000000, alpha: 0.24))],
        5: [CDSShadowLayer(x: 0.0, y: 4.0, blur: 10.0, spread: 0.0, color: CDSRGBA(hex: 0x000000, alpha: 0.08)), CDSShadowLayer(x: 0.0, y: 32.0, blur: 80.0, spread: -16.0, color: CDSRGBA(hex: 0x000000, alpha: 0.28))],
        6: [CDSShadowLayer(x: 0.0, y: 6.0, blur: 14.0, spread: 0.0, color: CDSRGBA(hex: 0x000000, alpha: 0.1)), CDSShadowLayer(x: 0.0, y: 48.0, blur: 120.0, spread: -24.0, color: CDSRGBA(hex: 0x000000, alpha: 0.32))],
    ]
    /// Sostituzioni nei temi scuri (dark, midnight). Spread senza blur = anello sottile.
    public static let darkOverrides: [Int: [CDSShadowLayer]] = [
        1: [CDSShadowLayer(x: 0.0, y: 0.0, blur: 0.0, spread: 1.0, color: CDSRGBA(hex: 0xFFFFFF, alpha: 0.04))],
        3: [CDSShadowLayer(x: 0.0, y: 12.0, blur: 32.0, spread: -8.0, color: CDSRGBA(hex: 0x000000, alpha: 0.7))],
        4: [CDSShadowLayer(x: 0.0, y: 24.0, blur: 60.0, spread: -12.0, color: CDSRGBA(hex: 0x000000, alpha: 0.8))],
    ]
    /// `--glass-blur`: blur 24 px, saturazione 180%.
    public static let glassBlur: CGFloat = 24
    public static let glassSaturation: Double = 1.8
}

// MARK: - Movimento

public enum CDSMotionTokens {
    /// `--ease`: cubic-bezier(0.32, 0.72, 0.0, 1.0)
    public static let ease: (Double, Double, Double, Double) = (0.32, 0.72, 0.0, 1.0)
    /// `--ease-out`: cubic-bezier(0.23, 1.0, 0.32, 1.0)
    public static let easeOut: (Double, Double, Double, Double) = (0.23, 1.0, 0.32, 1.0)
    /// `--dur-fast`: 150 ms
    public static let durationFast: Double = 0.15
    /// `--dur-base`: 250 ms
    public static let durationBase: Double = 0.25
    /// `--dur-slow`: 350 ms
    public static let durationSlow: Double = 0.35
}

// MARK: - Tipografia

/// Specifica di uno stile di testo Figma.
public struct CDSTextSpec: Hashable {
    public let size: CGFloat
    public let lineHeight: CGFloat
    /// Peso CSS: 400, 500, 600, 700.
    public let weight: Int
    /// Letter spacing in em (frazione della dimensione).
    public let tracking: CGFloat
    public let isMono: Bool
    public let relativeTo: Font.TextStyle

    /// Tracking in punti, per `.tracking(_:)`.
    public var trackingPoints: CGFloat { tracking * size }
}

/// Stili di testo, stessi nomi della collezione Figma Typography.
public enum CDSTextStyle: String, CaseIterable, Sendable {
    /// Figma `Display/Hero`, CSS `.t-hero`
    case hero
    /// Figma `Title/Large`, CSS `.t-title-lg`
    case titleLarge
    /// Figma `Title/1`, CSS `.t-title-1`
    case title1
    /// Figma `Title/2`, CSS `.t-title-2`
    case title2
    /// Figma `Title/3`, CSS `.t-title-3`
    case title3
    /// Figma `Text/Headline`, CSS `.t-headline`
    case headline
    /// Figma `Text/Body`, CSS `.t-body`
    case body
    /// Figma `Text/Callout`, CSS `.t-callout`
    case callout
    /// Figma `Text/Subhead`, CSS `.t-subhead`
    case subhead
    /// Figma `Text/Subhead Emphasized`, CSS `.t-subhead-e`
    case subheadEmphasized
    /// Figma `Text/Footnote`, CSS `.t-footnote`
    case footnote
    /// Figma `Text/Footnote Emphasized`, CSS `.t-footnote-e`
    case footnoteEmphasized
    /// Figma `Text/Caption`, CSS `.t-caption`
    case caption
    /// Figma `Mono/Numeric`, CSS `.t-numeric`
    case numeric

    public var spec: CDSTextSpec {
        switch self {
        case .hero: return CDSTextSpec(size: 56, lineHeight: 60, weight: 600, tracking: -0.03, isMono: false, relativeTo: .largeTitle)
        case .titleLarge: return CDSTextSpec(size: 34, lineHeight: 41, weight: 700, tracking: -0.02, isMono: false, relativeTo: .largeTitle)
        case .title1: return CDSTextSpec(size: 28, lineHeight: 34, weight: 600, tracking: -0.015, isMono: false, relativeTo: .title)
        case .title2: return CDSTextSpec(size: 22, lineHeight: 28, weight: 600, tracking: -0.01, isMono: false, relativeTo: .title2)
        case .title3: return CDSTextSpec(size: 20, lineHeight: 25, weight: 600, tracking: -0.01, isMono: false, relativeTo: .title3)
        case .headline: return CDSTextSpec(size: 17, lineHeight: 22, weight: 600, tracking: -0.005, isMono: false, relativeTo: .headline)
        case .body: return CDSTextSpec(size: 17, lineHeight: 24, weight: 400, tracking: -0.005, isMono: false, relativeTo: .body)
        case .callout: return CDSTextSpec(size: 16, lineHeight: 21, weight: 400, tracking: -0.003, isMono: false, relativeTo: .callout)
        case .subhead: return CDSTextSpec(size: 15, lineHeight: 20, weight: 400, tracking: -0.002, isMono: false, relativeTo: .subheadline)
        case .subheadEmphasized: return CDSTextSpec(size: 15, lineHeight: 20, weight: 500, tracking: -0.002, isMono: false, relativeTo: .subheadline)
        case .footnote: return CDSTextSpec(size: 13, lineHeight: 18, weight: 400, tracking: 0.0, isMono: false, relativeTo: .footnote)
        case .footnoteEmphasized: return CDSTextSpec(size: 13, lineHeight: 18, weight: 500, tracking: 0.0, isMono: false, relativeTo: .footnote)
        case .caption: return CDSTextSpec(size: 12, lineHeight: 16, weight: 500, tracking: 0.0, isMono: false, relativeTo: .caption)
        case .numeric: return CDSTextSpec(size: 15, lineHeight: 20, weight: 500, tracking: 0.0, isMono: true, relativeTo: .subheadline)
        }
    }
}

/// Famiglie dei font (`font/*`).
public enum CDSFontFamily {
    public static let display = "Geist"
    public static let body = "Geist"
    public static let mono = "Geist Mono"
}
