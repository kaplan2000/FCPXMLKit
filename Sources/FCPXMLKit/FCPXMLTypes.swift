// FCPXMLTypes.swift
// Custom types for type-safe FCPXML generation
// Part of FCPXMLKit

import Foundation

// MARK: - FCPTime

/// Represents a time value in FCPXML format.
/// Time is expressed as a rational number of seconds (e.g., "1001/30000s")
/// with a 64-bit numerator and 32-bit denominator.
/// Integer values may be expressed as whole numbers (e.g., "5s").
public struct FCPTime: Sendable, Equatable, Hashable {
    public let numerator: Int64
    public let denominator: Int32
    
    /// Creates a rational time value (e.g., 1001/30000s)
    public init(_ numerator: Int64, _ denominator: Int32) {
        self.numerator = numerator
        self.denominator = denominator
    }
    
    /// Creates a whole-second time value (e.g., 5s)
    public static func seconds(_ value: Int64) -> FCPTime {
        FCPTime(value, 1)
    }
    
    /// Creates a rational time value (e.g., 1001/30000s)
    public static func rational(_ numerator: Int64, _ denominator: Int32) -> FCPTime {
        FCPTime(numerator, denominator)
    }
    
    /// Common frame durations
    public static let frameDuration24fps = FCPTime(100, 2400)
    public static let frameDuration25fps = FCPTime(100, 2500)
    public static let frameDuration30fps = FCPTime(100, 3000)
    public static let frameDuration60fps = FCPTime(100, 6000)
    public static let frameDuration2997fps = FCPTime(1001, 30000)
    public static let frameDuration5994fps = FCPTime(1001, 60000)
    
    /// Zero time
    public static let zero = FCPTime(0, 1)
    
    /// The XML-compatible string representation (e.g., "1001/30000s" or "5s")
    public var xmlValue: Swift.String {
        if denominator == 1 {
            return "\(numerator)s"
        }
        return "\(numerator)/\(denominator)s"
    }
}

extension FCPTime: ExpressibleByStringLiteral {
    /// Allows creating FCPTime from a string literal for convenience.
    /// Supports formats: "5s", "1001/30000s"
    public init(stringLiteral value: Swift.String) {
        let cleaned = value.hasSuffix("s") ? Swift.String(value.dropLast()) : value
        if cleaned.contains("/") {
            let parts = cleaned.split(separator: "/")
            self.numerator = Int64(parts[0]) ?? 0
            self.denominator = Int32(parts[1]) ?? 1
        } else {
            self.numerator = Int64(cleaned) ?? 0
            self.denominator = 1
        }
    }
}

extension FCPTime: CustomStringConvertible {
    public var description: Swift.String { xmlValue }
}

// MARK: - Wrapper Type Protocol

/// A type that wraps a raw string value and provides known constants.
/// Allows both predefined values and custom string inputs via ExpressibleByStringLiteral.
public protocol FCPXMLStringWrapper: Sendable, Equatable, Hashable, ExpressibleByStringLiteral, CustomStringConvertible {
    var rawValue: Swift.String { get }
    init(rawValue: Swift.String)
}

extension FCPXMLStringWrapper {
    public init(stringLiteral value: Swift.String) {
        self.init(rawValue: value)
    }
    
    public var description: Swift.String { rawValue }
}

// MARK: - ColorSpace

/// Represents a color space in FCPXML format.
/// Format: "<cp>-<tc>-<mc> (<name>)" where components are encoded as in ISO/IEC 23001-8.
public struct ColorSpace: FCPXMLStringWrapper {
    public let rawValue: Swift.String
    
    public init(rawValue: Swift.String) {
        self.rawValue = rawValue
    }
    
    // Well-known color spaces
    public static let rec601_NTSC = ColorSpace(rawValue: "1-1-1 (Rec. 601 (NTSC))")
    public static let rec601_PAL = ColorSpace(rawValue: "1-1-1 (Rec. 601 (PAL))")
    public static let rec709 = ColorSpace(rawValue: "1-1-1 (Rec. 709)")
    public static let rec2020 = ColorSpace(rawValue: "9-16-9 (Rec. 2020)")
    public static let rec2020_PQ = ColorSpace(rawValue: "9-18-9 (Rec. 2020 PQ)")
    public static let rec2020_HLG = ColorSpace(rawValue: "9-14-9 (Rec. 2020 HLG)")
    
    // Still image color spaces
    public static let sRGB = ColorSpace(rawValue: "sRGB IEC61966-2.1")
    public static let adobeRGB = ColorSpace(rawValue: "Adobe RGB (1998)")
}

// MARK: - Projection

/// Represents a projection type in FCPXML.
public struct Projection: FCPXMLStringWrapper {
    public let rawValue: Swift.String
    
    public init(rawValue: Swift.String) {
        self.rawValue = rawValue
    }
    
    public static let none = Projection(rawValue: "none")
    public static let equirectangular = Projection(rawValue: "equirectangular")
    public static let fisheye = Projection(rawValue: "fisheye")
    public static let backToBackFisheye = Projection(rawValue: "back-to-back fisheye")
    public static let cubic = Projection(rawValue: "cubic")
}

// MARK: - Stereoscopic

/// Represents a stereoscopic mode in FCPXML.
public struct Stereoscopic: FCPXMLStringWrapper {
    public let rawValue: Swift.String
    
    public init(rawValue: Swift.String) {
        self.rawValue = rawValue
    }
    
    public static let mono = Stereoscopic(rawValue: "mono")
    public static let sideBySide = Stereoscopic(rawValue: "side by side")
    public static let overUnder = Stereoscopic(rawValue: "over under")
}

// MARK: - FieldOrder

/// Represents the field order for interlaced video in FCPXML.
public struct FieldOrder: FCPXMLStringWrapper {
    public let rawValue: Swift.String
    
    public init(rawValue: Swift.String) {
        self.rawValue = rawValue
    }
    
    public static let progressive = FieldOrder(rawValue: "progressive")
    public static let upperFirst = FieldOrder(rawValue: "upper first")
    public static let lowerFirst = FieldOrder(rawValue: "lower first")
}

// MARK: - HeroEye

/// Represents the hero eye for stereoscopic content in FCPXML.
public struct HeroEye: FCPXMLStringWrapper {
    public let rawValue: Swift.String
    
    public init(rawValue: Swift.String) {
        self.rawValue = rawValue
    }
    
    public static let left = HeroEye(rawValue: "left")
    public static let right = HeroEye(rawValue: "right")
}

// MARK: - ResourceID

/// A type-safe wrapper for FCPXML resource identifiers (id/ref).
/// Used to link resources (format, asset, effect, media) to their references.
public struct ResourceID: FCPXMLStringWrapper {
    public let rawValue: Swift.String
    
    public init(rawValue: Swift.String) {
        self.rawValue = rawValue
    }
    
    public init(_ value: Swift.String) {
        self.rawValue = value
    }
}

// MARK: - UID Helpers

/// Generates a new UUID string suitable for FCPXML uid attributes.
public func fcpxmlUID() -> Swift.String {
    UUID().uuidString
}

// MARK: - Date Helpers

/// Formats a Date into the FCPXML modDate format: "yyyy-MM-dd HH:mm:ss Z"
public func fcpxmlDateString(_ date: Date = Date()) -> Swift.String {
    let formatter = DateFormatter()
    formatter.dateFormat = "yyyy-MM-dd HH:mm:ss Z"
    return formatter.string(from: date)
}
