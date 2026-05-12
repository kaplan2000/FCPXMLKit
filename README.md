# FCPXMLKit

A type-safe Swift DSL for generating [FCPXML](https://developer.apple.com/documentation/professional-video-applications/fcpxml-reference) files — the XML interchange format used by **Final Cut Pro**.

Built directly from the official **FCPXML v1.14 DTD**, this library enforces structural validity at compile time using Swift's Result Builder pattern.

## Features

- **100% DTD Compliance** — Every struct, attribute, and enum is generated programmatically from Apple's official DTD
- **Compile-Time Safety** — Invalid element nesting or missing required attributes are caught by the Swift compiler
- **Type-Safe Values** — Custom types for time values (`FCPTime`), color spaces (`ColorSpace`), resource references (`ResourceID`), and more
- **Result Builder DSL** — Clean, declarative syntax for building FCPXML documents
- **FCPXML Transpiler** — Automatically convert existing `.fcpxml` files into Swift DSL code

## Installation

Add FCPXMLKit to your project via **Swift Package Manager**:

```swift
// Package.swift
dependencies: [
    .package(url: "https://github.com/kaplan2000/FCPXMLKit.git", from: "1.0.0")
]
```

Or in Xcode: **File → Add Package Dependencies** → paste the URL above.

## Quick Start

```swift
import FCPXMLKit

let doc = Fcpxml(version: ._1_14) {
    Resources {
        Format(
            colorSpace: .rec709,
            frameDuration: "100/6000s",
            height: "2160",
            id: "r1",
            name: "FFVideoFormat3840x2160p60",
            width: "3840"
        )
        Asset(
            duration: "1096704/15360s",
            format: "r1",
            hasAudio: "1",
            hasVideo: "1",
            id: "r2",
            name: "My Video",
            start: "0s",
            uid: fcpxmlUID()
        ) {
            MediaRep(
                kind: .originalMedia,
                src: "file:///path/to/video.mp4"
            )
        }
    }
    Library(location: "file:///path/to/Library.fcpbundle/") {
        Event(name: "My Event", uid: fcpxmlUID()) {
            Project(
                modDate: fcpxmlDateString(),
                name: "My Project",
                uid: fcpxmlUID()
            ) {
                Sequence(
                    audioLayout: .stereo,
                    audioRate: ._48k,
                    duration: "1096704/15360s",
                    format: "r1",
                    tcFormat: .NDF,
                    tcStart: .zero
                ) {
                    Spine {
                        AssetClip(
                            duration: "1096704/15360s",
                            offset: .zero,
                            ref: "r2"
                        )
                    }
                }
            }
        }
    }
}

// Generate the XML
let xml = doc.xmlString
print(xml)

// Save to file
try xml.write(
    toFile: "output.fcpxml",
    atomically: true,
    encoding: .utf8
)
```

## Type-Safe Values

FCPXMLKit replaces raw strings with dedicated types to prevent common mistakes:

### `FCPTime` — Frame-Accurate Timing

```swift
// String literal (auto-parsed)
let duration: FCPTime = "1001/30000s"

// Explicit construction
let fiveSeconds = FCPTime.seconds(5)
let frameDuration = FCPTime.rational(100, 6000)

// Common presets
let fd = FCPTime.frameDuration30fps  // "100/3000s"

// Zero
let zero = FCPTime.zero  // "0s"
```

### `ColorSpace` — Video Color Spaces

```swift
// Known constants
Format(colorSpace: .rec709, ...)
Format(colorSpace: .rec2020_PQ, ...)

// Custom value (if a new color space appears)
Format(colorSpace: "custom-color-space", ...)
```

Available constants: `.rec601_NTSC`, `.rec601_PAL`, `.rec709`, `.rec2020`, `.rec2020_PQ`, `.rec2020_HLG`, `.sRGB`, `.adobeRGB`

### `ResourceID` — Resource References

```swift
// Links resources to their references
Format(id: "r1", ...)
Sequence(format: "r1", ...)  // Type-safe reference to r1
```

### Other Type-Safe Values

| Type             | Values                                                                  | Used For              |
| ---------------- | ----------------------------------------------------------------------- | --------------------- |
| `Projection`     | `.none`, `.equirectangular`, `.fisheye`, `.backToBackFisheye`, `.cubic` | 360° video            |
| `Stereoscopic`   | `.mono`, `.sideBySide`, `.overUnder`                                    | 3D video              |
| `FieldOrder`     | `.progressive`, `.upperFirst`, `.lowerFirst`                            | Interlaced video      |
| `HeroEye`        | `.left`, `.right`                                                       | Stereoscopic hero eye |
| `Fcpxml.Version` | `._1_14`, `._1_13`, `._1_12`, ...                                       | FCPXML version        |

### Helper Functions

```swift
// Generate a UUID for uid attributes
let uid = fcpxmlUID()  // "A3F9FD11-F577-4B98-..."

// Format current date for modDate
let date = fcpxmlDateString()  // "2026-05-08 21:47:24 +0300"
```

## FCPXML Transpiler

The included transpiler converts existing `.fcpxml` files into Swift DSL code.

### Workflow

1. **Design** your timeline in Final Cut Pro (including Motion templates, effects, titles)
2. **Export** as FCPXML from Final Cut Pro
3. **Transpile** to Swift:

```bash
swift Scripts/transpile.swift MyTimeline.fcpxml > GeneratedCode.swift
```

4. **Use** the generated code in your project — modify parameters, loop over data, etc.

This is especially powerful for **Motion templates**: design them visually in FCP, export once, then generate variations programmatically.

## Regenerating the Library

If Apple releases a new FCPXML DTD version, you can regenerate the library:

```bash
swift Scripts/dtd_parser.swift FCPXMLv1_14.dtd > Sources/FCPXMLKit/FCPXML.swift
```

## Project Structure

```
FCPXMLKit/
├── Package.swift                          # Swift Package Manager config
├── Sources/FCPXMLKit/
│   ├── FCPXML.swift                       # Generated structs (from DTD)
│   └── FCPXMLTypes.swift                  # Custom types (FCPTime, ColorSpace, etc.)
├── Tests/FCPXMLKitTests/
│   └── TranspileTest.swift                # Unit tests
└── Scripts/
    ├── dtd_parser.swift                   # DTD → Swift code generator
    └── transpile.swift                    # FCPXML → Swift DSL transpiler
```

## Requirements

- Swift 5.9+
- macOS

## License

MIT License. See [LICENSE](LICENSE) for details.

## Acknowledgments

Based on the [FCPXML v1.14 DTD](https://developer.apple.com/documentation/professional-video-applications/fcpxml-reference) specification by Apple Inc.
