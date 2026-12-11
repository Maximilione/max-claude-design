// swift-tools-version: 5.9
// Clean Design System per Swift e SwiftUI. Nessuna dipendenza esterna.

import PackageDescription

let package = Package(
    name: "CleanDesignSystem",
    defaultLocalization: "it",
    platforms: [
        .iOS(.v16),
        .macOS(.v13),
    ],
    products: [
        .library(name: "CleanDesignSystem", targets: ["CleanDesignSystem"]),
    ],
    targets: [
        .target(
            name: "CleanDesignSystem",
            path: "Sources/CleanDesignSystem",
            resources: [
                // Metti qui i file .ttf o .otf di Geist e Geist Mono (SIL OFL).
                // La cartella viene copiata così com'è nel bundle del modulo.
                .copy("Resources/Fonts"),
            ]
        ),
    ]
)
