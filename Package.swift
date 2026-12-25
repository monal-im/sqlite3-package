// SPDX-FileCopyrightText: 2026 Matthew Fennell <matthew@fennell.dev>
//
// SPDX-License-Identifier: blessing

// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "CSQLite+MonalTraits",
    products: [
        .library(
            name: "CSQLite+MonalTraits",
            targets: ["CSQLite+MonalTraits"],
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/sbooth/CSQLite.git",
            branch: "main",
            traits: [
                "ALLOW_NON_STRICT_SUBTYPE",
                "DEFAULT_MEMSTATUS_0",
                "DEFAULT_WAL_SYNCHRONOUS_1",
                "INCLUDE_AUTOINIT",
                "INCLUDE_SHARED_CACHE",
                "THREADSAFE_SERIALIZED",
                "USE_ALLOCA",
            ],
        ),
    ],
    targets: [
        .target(
            name: "CSQLite+MonalTraits",
            dependencies: ["CSQLite"],
        ),
    ],
    swiftLanguageModes: [.v6],
)
