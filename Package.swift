// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "AppSwift",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
    ],
    products: [
        // O xtool espera exatamente uma biblioteca automática: o app em si.
        .library(name: "AppSwift", targets: ["AppSwift"]),
    ],
    targets: [
        // Telas (SwiftUI). Só compila de verdade para iPhone/Mac.
        .target(name: "AppSwift", dependencies: ["Nucleo"]),
        // Regras do app em Swift puro. Compila também no Windows.
        .target(name: "Nucleo"),
        // Primeira aula, roda no terminal: swift run aula01
        .executableTarget(name: "aula01", dependencies: ["Nucleo"]),
        .testTarget(name: "NucleoTests", dependencies: ["Nucleo"]),
    ]
)
