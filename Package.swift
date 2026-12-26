// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ollama",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Ollama", targets: ["Ollama"]),
        .library(name: "Ollama HTTP Client", targets: ["Ollama HTTP Client"]),
        .library(name: "Ollama Language Model", targets: ["Ollama Language Model"]),
        .library(name: "Ollama Test Support", targets: ["Ollama Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Ollama HTTP Client: the base address over http-client"),
        .trait(
            name: "LanguageModel",
            description: "Ollama Language Model: a model served by Ollama as a model of language-model"
        ),
        .trait(name: "Generator", description: "Ollama Generator: writes Sources/Ollama/Generated from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/http-router",
            branch: "main",
            traits: ["Either", "Form", "Interface", "JSON", "Multipart", "Stream"]
        ),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["IETF_RFC_4648", "Macros", "IETF_RFC_3339", "IETF_RFC_3986"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Macros"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/stream", branch: "main"),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8259", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/language-model", branch: "main"),
        .package(url: "https://github.com/rule-codes/json-schema", branch: "main"),
    ],
    targets: [
        .target(
            name: "Ollama Types",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "HTTP Router Stream", package: "http-router"),
            ]
        ),
        .target(
            name: "Ollama",
            dependencies: [
                .target(name: "Ollama Types"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Stream", package: "stream"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "HTTP Router Stream", package: "http-router"),
            ]
        ),
        .target(
            name: "Ollama HTTP Client",
            dependencies: [
                .target(name: "Ollama"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Ollama Language Model",
            dependencies: [
                .target(name: "Ollama"),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["LanguageModel"])),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259", condition: .when(traits: ["LanguageModel"])),
                .product(name: "Language Model", package: "language-model", condition: .when(traits: ["LanguageModel"])),
                .product(name: "JSON Schema", package: "json-schema", condition: .when(traits: ["LanguageModel"])),
                .product(name: "HTTP Router Stream", package: "http-router", condition: .when(traits: ["LanguageModel"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["LanguageModel"])),
            ]
        ),
        .target(
            name: "Ollama Test Support",
            dependencies: [
                .target(name: "Ollama"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "HTTP", package: "http"),
            ]
        ),
        .executableTarget(
            name: "Ollama Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Ollama Tests",
            dependencies: [
                .target(name: "Ollama"),
                .target(name: "Ollama HTTP Client"),
                .target(name: "Ollama Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client"),
                .product(name: "HTTP Client Interface", package: "http-client"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "HTTP Router Stream", package: "http-router"),
            ]
        ),
        .testTarget(
            name: "Ollama Language Model Tests",
            dependencies: [
                .target(name: "Ollama"),
                .target(name: "Ollama Test Support"),
                .target(name: "Ollama Language Model"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
                .product(name: "JSON", package: "json"),
                .product(name: "Language Model", package: "language-model", condition: .when(traits: ["LanguageModel"])),
                .product(name: "Language Model Test Support", package: "language-model", condition: .when(traits: ["LanguageModel"])),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "HTTP", package: "http"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
