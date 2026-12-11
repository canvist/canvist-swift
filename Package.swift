// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "Canvist",
  platforms: [.iOS(.v17)],
  products: [.library(name: "Canvist", targets: ["Canvist"])],
  targets: [
    .binaryTarget(
      name: "CanvistFFI",
      url: "https://github.com/canvist/canvist/releases/download/apple%2Fv0.3.0/CanvistFFI.xcframework.zip",
      checksum: "301668bb69106867c139784bbfbc8a7c599f601a0341e44687c16cdaa57287d6"
    ),
    .target(name: "Canvist", dependencies: ["CanvistFFI"]),
  ]
)
