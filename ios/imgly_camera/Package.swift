// swift-tools-version: 6.1
// 6.1 is the parse floor for the trailing-comma syntax SwiftFormat enforces (SE-0439). The
// toolchain floor comes from the IMGLYUI-swift dependency (tools 6.3.3) — do not lower this.
import PackageDescription

// The image format traits of IMGLYUI. An app cannot pass package traits to a wrapper, so the build environment holds
// them: IMGLY_TRAITS is a comma-separated list of trait ids. Unset enables the default traits, empty enables none.
// SwiftPM spells the id `defaults` as `.defaults`.
let imglyTraits: Set<Package.Dependency.Trait> = Context.environment["IMGLY_TRAITS"].map { ids in
  Set(ids.split { $0 == "," || $0 == " " }.map { $0 == "defaults" ? .defaults : .trait(name: String($0)) })
} ?? [.defaults]

let package = Package(
  name: "imgly_camera",
  platforms: [
    .iOS("16.0"),
  ],
  products: [
    .library(name: "imgly-camera", targets: ["imgly_camera"]),
  ],
  dependencies: [
    // Pinned exactly: the plugin and IMGLYUI are versioned in lockstep, matching the podspec.
    .package(url: "https://github.com/imgly/IMGLYUI-swift.git", exact: "1.89.0-rc.3", traits: imglyTraits),
  ],
  targets: [
    .target(
      name: "imgly_camera",
      dependencies: [
        .product(name: "IMGLYCamera", package: "IMGLYUI-swift"),
      ],
    ),
  ],
  // The plugin sources are written for the Swift 5 language mode (see swift_version in the podspec).
  swiftLanguageModes: [.v5],
)
