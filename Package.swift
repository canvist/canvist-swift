// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "Canvist",
  platforms: [.iOS(.v17)],
  products: [.library(name: "Canvist", targets: ["Canvist"])],
  targets: [
    .binaryTarget(
      name: "CanvistFFI",
      url: "https://github.com/canvist/canvist/releases/download/apple%2Fv0.2.2/CanvistFFI.xcframework.zip",
      checksum: "ec594e3f178d35ae1e93c4e8fb7db3d2a53868890129f91da2dc7ec6c010d559"
    ),
    .target(name: "Canvist", dependencies: ["CanvistFFI"]),
  ]
)
