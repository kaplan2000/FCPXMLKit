// Generated FCPXML Library
// Based on FCPXML v1.14 DTD
// Do not edit manually — regenerate using dtd_parser.swift

import Foundation

public protocol FCPXMLElement: Sendable {
    var xmlString: Swift.String { get }
}

@resultBuilder
public struct FCPXMLBuilder {
    public static func buildBlock(_ components: [FCPXMLElement]...) -> [FCPXMLElement] {
        components.flatMap { $0 }
    }
    
    public static func buildExpression(_ expression: FCPXMLElement) -> [FCPXMLElement] {
        [expression]
    }
    
    public static func buildOptional(_ component: [FCPXMLElement]?) -> [FCPXMLElement] {
        component ?? []
    }
    
    public static func buildEither(first component: [FCPXMLElement]) -> [FCPXMLElement] {
        component
    }
    
    public static func buildEither(second component: [FCPXMLElement]) -> [FCPXMLElement] {
        component
    }
    
    public static func buildArray(_ components: [[FCPXMLElement]]) -> [FCPXMLElement] {
        components.flatMap { $0 }
    }
}
public struct Adjust360Transform: FCPXMLElement {
    public enum Autoorient: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Coordinates: Swift.String, Sendable {
        case spherical = "spherical"
        case cartesian = "cartesian"
    }

    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var autoOrient: Adjust360Transform.Autoorient?
    public var convergence: Swift.String?
    public var coordinates: Adjust360Transform.Coordinates
    public var distance: Swift.String?
    public var enabled: Adjust360Transform.Enabled?
    public var interaxial: Swift.String?
    public var latitude: Swift.String?
    public var longitude: Swift.String?
    public var scale: Swift.String?
    public var xOrientation: Swift.String?
    public var xPosition: Swift.String?
    public var yOrientation: Swift.String?
    public var yPosition: Swift.String?
    public var zOrientation: Swift.String?
    public var zPosition: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        autoOrient: Adjust360Transform.Autoorient? = nil,
        convergence: Swift.String? = nil,
        coordinates: Adjust360Transform.Coordinates,
        distance: Swift.String? = nil,
        enabled: Adjust360Transform.Enabled? = nil,
        interaxial: Swift.String? = nil,
        latitude: Swift.String? = nil,
        longitude: Swift.String? = nil,
        scale: Swift.String? = nil,
        xOrientation: Swift.String? = nil,
        xPosition: Swift.String? = nil,
        yOrientation: Swift.String? = nil,
        yPosition: Swift.String? = nil,
        zOrientation: Swift.String? = nil,
        zPosition: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.autoOrient = autoOrient
        self.convergence = convergence
        self.coordinates = coordinates
        self.distance = distance
        self.enabled = enabled
        self.interaxial = interaxial
        self.latitude = latitude
        self.longitude = longitude
        self.scale = scale
        self.xOrientation = xOrientation
        self.xPosition = xPosition
        self.yOrientation = yOrientation
        self.yPosition = yPosition
        self.zOrientation = zOrientation
        self.zPosition = zPosition
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-360-transform"
        if let v = self.autoOrient { s += " autoOrient=\"\(v.rawValue)\"" }
        if let v = self.convergence { s += " convergence=\"\(v)\"" }
        do { let v = self.coordinates; s += " coordinates=\"\(v.rawValue)\"" }
        if let v = self.distance { s += " distance=\"\(v)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.interaxial { s += " interaxial=\"\(v)\"" }
        if let v = self.latitude { s += " latitude=\"\(v)\"" }
        if let v = self.longitude { s += " longitude=\"\(v)\"" }
        if let v = self.scale { s += " scale=\"\(v)\"" }
        if let v = self.xOrientation { s += " xOrientation=\"\(v)\"" }
        if let v = self.xPosition { s += " xPosition=\"\(v)\"" }
        if let v = self.yOrientation { s += " yOrientation=\"\(v)\"" }
        if let v = self.yPosition { s += " yPosition=\"\(v)\"" }
        if let v = self.zOrientation { s += " zOrientation=\"\(v)\"" }
        if let v = self.zPosition { s += " zPosition=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-360-transform>"
        }
        return s
    }
}

public struct AdjustEq: FCPXMLElement {
    public enum Mode: Swift.String, Sendable {
        case flat = "flat"
        case voice_enhance = "voice_enhance"
        case music_enhance = "music_enhance"
        case loudness = "loudness"
        case hum_reduction = "hum_reduction"
        case bass_boost = "bass_boost"
        case bass_reduce = "bass_reduce"
        case treble_boost = "treble_boost"
        case treble_reduce = "treble_reduce"
    }

    public var mode: AdjustEq.Mode
    public var children: [FCPXMLElement]

    public init(
        mode: AdjustEq.Mode,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.mode = mode
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-EQ"
        do { let v = self.mode; s += " mode=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-EQ>"
        }
        return s
    }
}

public struct AdjustBlend: FCPXMLElement {
    public var amount: Swift.String?
    public var mode: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        amount: Swift.String? = nil,
        mode: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.amount = amount
        self.mode = mode
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-blend"
        if let v = self.amount { s += " amount=\"\(v)\"" }
        if let v = self.mode { s += " mode=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-blend>"
        }
        return s
    }
}

public struct AdjustCinematic: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var aperture: Swift.String?
    public var dataLocator: ResourceID?
    public var enabled: AdjustCinematic.Enabled?
    public var children: [FCPXMLElement]

    public init(
        aperture: Swift.String? = nil,
        dataLocator: ResourceID? = nil,
        enabled: AdjustCinematic.Enabled? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.aperture = aperture
        self.dataLocator = dataLocator
        self.enabled = enabled
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-cinematic"
        if let v = self.aperture { s += " aperture=\"\(v)\"" }
        if let v = self.dataLocator { s += " dataLocator=\"\(v.rawValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-cinematic>"
        }
        return s
    }
}

public struct AdjustColorconform: FCPXMLElement {
    public enum Autoormanual: Swift.String, Sendable {
        case automatic = "automatic"
        case manual = "manual"
    }

    public enum Conformtype: Swift.String, Sendable {
        case conformNone = "conformNone"
        case conformAuto = "conformAuto"
        case conformHLGtoSDR = "conformHLGtoSDR"
        case conformPQtoSDR = "conformPQtoSDR"
        case conformHLGtoPQ = "conformHLGtoPQ"
        case conformPQtoHLG = "conformPQtoHLG"
        case conformSDRtoHLG75 = "conformSDRtoHLG75"
        case conformSDRtoHLG100 = "conformSDRtoHLG100"
        case conformSDRtoPQ = "conformSDRtoPQ"
    }

    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var autoOrManual: AdjustColorconform.Autoormanual?
    public var conformType: AdjustColorconform.Conformtype?
    public var enabled: AdjustColorconform.Enabled?
    public var peakNitsOfPQSource: Swift.String
    public var peakNitsOfSDRToPQSource: Swift.String
    public var children: [FCPXMLElement]

    public init(
        autoOrManual: AdjustColorconform.Autoormanual? = nil,
        conformType: AdjustColorconform.Conformtype? = nil,
        enabled: AdjustColorconform.Enabled? = nil,
        peakNitsOfPQSource: Swift.String,
        peakNitsOfSDRToPQSource: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.autoOrManual = autoOrManual
        self.conformType = conformType
        self.enabled = enabled
        self.peakNitsOfPQSource = peakNitsOfPQSource
        self.peakNitsOfSDRToPQSource = peakNitsOfSDRToPQSource
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-colorConform"
        if let v = self.autoOrManual { s += " autoOrManual=\"\(v.rawValue)\"" }
        if let v = self.conformType { s += " conformType=\"\(v.rawValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        do { let v = self.peakNitsOfPQSource; s += " peakNitsOfPQSource=\"\(v)\"" }
        do { let v = self.peakNitsOfSDRToPQSource; s += " peakNitsOfSDRToPQSource=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-colorConform>"
        }
        return s
    }
}

public struct AdjustConform: FCPXMLElement {
    public enum Kind: Swift.String, Sendable {
        case fit = "fit"
        case fill = "fill"
        case none = "none"
    }

    public var `type`: AdjustConform.Kind?
    public var children: [FCPXMLElement]

    public init(
        `type`: AdjustConform.Kind? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.`type` = `type`
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-conform"
        if let v = self.`type` { s += " type=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-conform>"
        }
        return s
    }
}

public struct AdjustCorners: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var botLeft: Swift.String?
    public var botRight: Swift.String?
    public var enabled: AdjustCorners.Enabled?
    public var topLeft: Swift.String?
    public var topRight: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        botLeft: Swift.String? = nil,
        botRight: Swift.String? = nil,
        enabled: AdjustCorners.Enabled? = nil,
        topLeft: Swift.String? = nil,
        topRight: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.botLeft = botLeft
        self.botRight = botRight
        self.enabled = enabled
        self.topLeft = topLeft
        self.topRight = topRight
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-corners"
        if let v = self.botLeft { s += " botLeft=\"\(v)\"" }
        if let v = self.botRight { s += " botRight=\"\(v)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.topLeft { s += " topLeft=\"\(v)\"" }
        if let v = self.topRight { s += " topRight=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-corners>"
        }
        return s
    }
}

public struct AdjustCrop: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Mode: Swift.String, Sendable {
        case trim = "trim"
        case crop = "crop"
        case pan = "pan"
    }

    public var enabled: AdjustCrop.Enabled?
    public var mode: AdjustCrop.Mode
    public var children: [FCPXMLElement]

    public init(
        enabled: AdjustCrop.Enabled? = nil,
        mode: AdjustCrop.Mode,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.mode = mode
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-crop"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        do { let v = self.mode; s += " mode=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-crop>"
        }
        return s
    }
}

public struct AdjustHumreduction: FCPXMLElement {
    public enum Frequency: Swift.String, Sendable {
        case _50 = "50"
        case _60 = "60"
    }

    public var frequency: AdjustHumreduction.Frequency
    public var children: [FCPXMLElement]

    public init(
        frequency: AdjustHumreduction.Frequency,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.frequency = frequency
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-humReduction"
        do { let v = self.frequency; s += " frequency=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-humReduction>"
        }
        return s
    }
}

public struct AdjustLoudness: FCPXMLElement {
    public var amount: Swift.String
    public var uniformity: Swift.String
    public var children: [FCPXMLElement]

    public init(
        amount: Swift.String,
        uniformity: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.amount = amount
        self.uniformity = uniformity
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-loudness"
        do { let v = self.amount; s += " amount=\"\(v)\"" }
        do { let v = self.uniformity; s += " uniformity=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-loudness>"
        }
        return s
    }
}

public struct AdjustMatcheq: FCPXMLElement {
    public var children: [FCPXMLElement]

    public init(
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-matchEQ"
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-matchEQ>"
        }
        return s
    }
}

public struct AdjustNoisereduction: FCPXMLElement {
    public var amount: Swift.String
    public var children: [FCPXMLElement]

    public init(
        amount: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.amount = amount
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-noiseReduction"
        do { let v = self.amount; s += " amount=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-noiseReduction>"
        }
        return s
    }
}

public struct AdjustOrientation: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Mapping: Swift.String, Sendable {
        case normal = "normal"
        case tinyPlanet = "tinyPlanet"
    }

    public var enabled: AdjustOrientation.Enabled?
    public var fieldOfView: Swift.String?
    public var mapping: AdjustOrientation.Mapping?
    public var pan: Swift.String?
    public var roll: Swift.String?
    public var tilt: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        enabled: AdjustOrientation.Enabled? = nil,
        fieldOfView: Swift.String? = nil,
        mapping: AdjustOrientation.Mapping? = nil,
        pan: Swift.String? = nil,
        roll: Swift.String? = nil,
        tilt: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.fieldOfView = fieldOfView
        self.mapping = mapping
        self.pan = pan
        self.roll = roll
        self.tilt = tilt
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-orientation"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.fieldOfView { s += " fieldOfView=\"\(v)\"" }
        if let v = self.mapping { s += " mapping=\"\(v.rawValue)\"" }
        if let v = self.pan { s += " pan=\"\(v)\"" }
        if let v = self.roll { s += " roll=\"\(v)\"" }
        if let v = self.tilt { s += " tilt=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-orientation>"
        }
        return s
    }
}

public struct AdjustPanner: FCPXMLElement {
    public var LFE_balance: Swift.String?
    public var ambient_direct_mix: Swift.String?
    public var amount: Swift.String?
    public var attenuate_collapse_mix: Swift.String?
    public var center_balance: Swift.String?
    public var front_back_mix: Swift.String?
    public var left_right_mix: Swift.String?
    public var mode: Swift.String?
    public var original_decoded_mix: Swift.String?
    public var rotation: Swift.String?
    public var stereo_spread: Swift.String?
    public var surround_width: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        LFE_balance: Swift.String? = nil,
        ambient_direct_mix: Swift.String? = nil,
        amount: Swift.String? = nil,
        attenuate_collapse_mix: Swift.String? = nil,
        center_balance: Swift.String? = nil,
        front_back_mix: Swift.String? = nil,
        left_right_mix: Swift.String? = nil,
        mode: Swift.String? = nil,
        original_decoded_mix: Swift.String? = nil,
        rotation: Swift.String? = nil,
        stereo_spread: Swift.String? = nil,
        surround_width: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.LFE_balance = LFE_balance
        self.ambient_direct_mix = ambient_direct_mix
        self.amount = amount
        self.attenuate_collapse_mix = attenuate_collapse_mix
        self.center_balance = center_balance
        self.front_back_mix = front_back_mix
        self.left_right_mix = left_right_mix
        self.mode = mode
        self.original_decoded_mix = original_decoded_mix
        self.rotation = rotation
        self.stereo_spread = stereo_spread
        self.surround_width = surround_width
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-panner"
        if let v = self.LFE_balance { s += " LFE_balance=\"\(v)\"" }
        if let v = self.ambient_direct_mix { s += " ambient_direct_mix=\"\(v)\"" }
        if let v = self.amount { s += " amount=\"\(v)\"" }
        if let v = self.attenuate_collapse_mix { s += " attenuate_collapse_mix=\"\(v)\"" }
        if let v = self.center_balance { s += " center_balance=\"\(v)\"" }
        if let v = self.front_back_mix { s += " front_back_mix=\"\(v)\"" }
        if let v = self.left_right_mix { s += " left_right_mix=\"\(v)\"" }
        if let v = self.mode { s += " mode=\"\(v)\"" }
        if let v = self.original_decoded_mix { s += " original_decoded_mix=\"\(v)\"" }
        if let v = self.rotation { s += " rotation=\"\(v)\"" }
        if let v = self.stereo_spread { s += " stereo_spread=\"\(v)\"" }
        if let v = self.surround_width { s += " surround_width=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-panner>"
        }
        return s
    }
}

public struct AdjustReorient: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var convergence: Swift.String?
    public var enabled: AdjustReorient.Enabled?
    public var pan: Swift.String?
    public var roll: Swift.String?
    public var tilt: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        convergence: Swift.String? = nil,
        enabled: AdjustReorient.Enabled? = nil,
        pan: Swift.String? = nil,
        roll: Swift.String? = nil,
        tilt: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.convergence = convergence
        self.enabled = enabled
        self.pan = pan
        self.roll = roll
        self.tilt = tilt
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-reorient"
        if let v = self.convergence { s += " convergence=\"\(v)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.pan { s += " pan=\"\(v)\"" }
        if let v = self.roll { s += " roll=\"\(v)\"" }
        if let v = self.tilt { s += " tilt=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-reorient>"
        }
        return s
    }
}

public struct AdjustRollingshutter: FCPXMLElement {
    public enum Amount: Swift.String, Sendable {
        case none = "none"
        case low = "low"
        case medium = "medium"
        case high = "high"
        case extraHigh = "extraHigh"
    }

    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var amount: AdjustRollingshutter.Amount?
    public var enabled: AdjustRollingshutter.Enabled?
    public var children: [FCPXMLElement]

    public init(
        amount: AdjustRollingshutter.Amount? = nil,
        enabled: AdjustRollingshutter.Enabled? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.amount = amount
        self.enabled = enabled
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-rollingShutter"
        if let v = self.amount { s += " amount=\"\(v.rawValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-rollingShutter>"
        }
        return s
    }
}

public struct AdjustStabilization: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Kind: Swift.String, Sendable {
        case automatic = "automatic"
        case inertiaCam = "inertiaCam"
        case smoothCam = "smoothCam"
    }

    public var enabled: AdjustStabilization.Enabled?
    public var `type`: AdjustStabilization.Kind?
    public var children: [FCPXMLElement]

    public init(
        enabled: AdjustStabilization.Enabled? = nil,
        `type`: AdjustStabilization.Kind? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.`type` = `type`
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-stabilization"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.`type` { s += " type=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-stabilization>"
        }
        return s
    }
}

public struct AdjustStereo3D: FCPXMLElement {
    public enum Autoscale: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Swapeyes: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var autoScale: AdjustStereo3D.Autoscale?
    public var convergence: Swift.String?
    public var depth: Swift.String?
    public var enabled: AdjustStereo3D.Enabled?
    public var swapEyes: AdjustStereo3D.Swapeyes?
    public var children: [FCPXMLElement]

    public init(
        autoScale: AdjustStereo3D.Autoscale? = nil,
        convergence: Swift.String? = nil,
        depth: Swift.String? = nil,
        enabled: AdjustStereo3D.Enabled? = nil,
        swapEyes: AdjustStereo3D.Swapeyes? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.autoScale = autoScale
        self.convergence = convergence
        self.depth = depth
        self.enabled = enabled
        self.swapEyes = swapEyes
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-stereo-3D"
        if let v = self.autoScale { s += " autoScale=\"\(v.rawValue)\"" }
        if let v = self.convergence { s += " convergence=\"\(v)\"" }
        if let v = self.depth { s += " depth=\"\(v)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.swapEyes { s += " swapEyes=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-stereo-3D>"
        }
        return s
    }
}

public struct AdjustTransform: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var anchor: Swift.String?
    public var enabled: AdjustTransform.Enabled?
    public var position: Swift.String?
    public var rotation: Swift.String?
    public var scale: Swift.String?
    public var tracking: ResourceID?
    public var children: [FCPXMLElement]

    public init(
        anchor: Swift.String? = nil,
        enabled: AdjustTransform.Enabled? = nil,
        position: Swift.String? = nil,
        rotation: Swift.String? = nil,
        scale: Swift.String? = nil,
        tracking: ResourceID? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.anchor = anchor
        self.enabled = enabled
        self.position = position
        self.rotation = rotation
        self.scale = scale
        self.tracking = tracking
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-transform"
        if let v = self.anchor { s += " anchor=\"\(v)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.position { s += " position=\"\(v)\"" }
        if let v = self.rotation { s += " rotation=\"\(v)\"" }
        if let v = self.scale { s += " scale=\"\(v)\"" }
        if let v = self.tracking { s += " tracking=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-transform>"
        }
        return s
    }
}

public struct AdjustVoiceisolation: FCPXMLElement {
    public var amount: Swift.String
    public var children: [FCPXMLElement]

    public init(
        amount: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.amount = amount
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-voiceIsolation"
        do { let v = self.amount; s += " amount=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-voiceIsolation>"
        }
        return s
    }
}

public struct AdjustVolume: FCPXMLElement {
    public var amount: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        amount: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.amount = amount
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<adjust-volume"
        if let v = self.amount { s += " amount=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</adjust-volume>"
        }
        return s
    }
}

public struct AnalysisMarker: FCPXMLElement {
    public var duration: FCPTime?
    public var start: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime? = nil,
        start: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.start = start
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<analysis-marker"
        if let v = self.duration { s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</analysis-marker>"
        }
        return s
    }
}

public struct FCPArray: FCPXMLElement {
    public var children: [FCPXMLElement]

    public init(
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<array"
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</array>"
        }
        return s
    }
}

public struct Asset: FCPXMLElement {
    public var audioChannels: Swift.String?
    public var audioRate: Swift.String?
    public var audioSources: Swift.String?
    public var auxVideoFlags: Swift.String?
    public var colorSpaceOverride: ColorSpace?
    public var customLUTOverride: Swift.String?
    public var duration: FCPTime?
    public var format: ResourceID?
    public var hasAudio: Swift.String?
    public var hasVideo: Swift.String?
    public var heroEyeOverride: HeroEye?
    public var id: ResourceID
    public var name: Swift.String?
    public var projectionOverride: Projection?
    public var start: FCPTime?
    public var stereoscopicOverride: Stereoscopic?
    public var uid: Swift.String?
    public var videoSources: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        audioChannels: Swift.String? = nil,
        audioRate: Swift.String? = nil,
        audioSources: Swift.String? = nil,
        auxVideoFlags: Swift.String? = nil,
        colorSpaceOverride: ColorSpace? = nil,
        customLUTOverride: Swift.String? = nil,
        duration: FCPTime? = nil,
        format: ResourceID? = nil,
        hasAudio: Swift.String? = nil,
        hasVideo: Swift.String? = nil,
        heroEyeOverride: HeroEye? = nil,
        id: ResourceID,
        name: Swift.String? = nil,
        projectionOverride: Projection? = nil,
        start: FCPTime? = nil,
        stereoscopicOverride: Stereoscopic? = nil,
        uid: Swift.String? = nil,
        videoSources: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.audioChannels = audioChannels
        self.audioRate = audioRate
        self.audioSources = audioSources
        self.auxVideoFlags = auxVideoFlags
        self.colorSpaceOverride = colorSpaceOverride
        self.customLUTOverride = customLUTOverride
        self.duration = duration
        self.format = format
        self.hasAudio = hasAudio
        self.hasVideo = hasVideo
        self.heroEyeOverride = heroEyeOverride
        self.id = id
        self.name = name
        self.projectionOverride = projectionOverride
        self.start = start
        self.stereoscopicOverride = stereoscopicOverride
        self.uid = uid
        self.videoSources = videoSources
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<asset"
        if let v = self.audioChannels { s += " audioChannels=\"\(v)\"" }
        if let v = self.audioRate { s += " audioRate=\"\(v)\"" }
        if let v = self.audioSources { s += " audioSources=\"\(v)\"" }
        if let v = self.auxVideoFlags { s += " auxVideoFlags=\"\(v)\"" }
        if let v = self.colorSpaceOverride { s += " colorSpaceOverride=\"\(v.rawValue)\"" }
        if let v = self.customLUTOverride { s += " customLUTOverride=\"\(v)\"" }
        if let v = self.duration { s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.format { s += " format=\"\(v.rawValue)\"" }
        if let v = self.hasAudio { s += " hasAudio=\"\(v)\"" }
        if let v = self.hasVideo { s += " hasVideo=\"\(v)\"" }
        if let v = self.heroEyeOverride { s += " heroEyeOverride=\"\(v.rawValue)\"" }
        do { let v = self.id; s += " id=\"\(v.rawValue)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.projectionOverride { s += " projectionOverride=\"\(v.rawValue)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if let v = self.stereoscopicOverride { s += " stereoscopicOverride=\"\(v.rawValue)\"" }
        if let v = self.uid { s += " uid=\"\(v)\"" }
        if let v = self.videoSources { s += " videoSources=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</asset>"
        }
        return s
    }
}

public struct AssetClip: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Srcenable: Swift.String, Sendable {
        case all = "all"
        case audio = "audio"
        case video = "video"
    }

    public enum Tcformat: Swift.String, Sendable {
        case DF = "DF"
        case NDF = "NDF"
    }

    public var audioDuration: FCPTime?
    public var audioRole: Swift.String?
    public var audioStart: FCPTime?
    public var duration: FCPTime?
    public var enabled: AssetClip.Enabled?
    public var format: ResourceID?
    public var lane: Swift.String?
    public var modDate: Swift.String?
    public var name: Swift.String?
    public var offset: FCPTime?
    public var ref: ResourceID
    public var srcEnable: AssetClip.Srcenable?
    public var start: FCPTime?
    public var tcFormat: AssetClip.Tcformat?
    public var tcStart: FCPTime?
    public var videoRole: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        audioDuration: FCPTime? = nil,
        audioRole: Swift.String? = nil,
        audioStart: FCPTime? = nil,
        duration: FCPTime? = nil,
        enabled: AssetClip.Enabled? = nil,
        format: ResourceID? = nil,
        lane: Swift.String? = nil,
        modDate: Swift.String? = nil,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        ref: ResourceID,
        srcEnable: AssetClip.Srcenable? = nil,
        start: FCPTime? = nil,
        tcFormat: AssetClip.Tcformat? = nil,
        tcStart: FCPTime? = nil,
        videoRole: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.audioDuration = audioDuration
        self.audioRole = audioRole
        self.audioStart = audioStart
        self.duration = duration
        self.enabled = enabled
        self.format = format
        self.lane = lane
        self.modDate = modDate
        self.name = name
        self.offset = offset
        self.ref = ref
        self.srcEnable = srcEnable
        self.start = start
        self.tcFormat = tcFormat
        self.tcStart = tcStart
        self.videoRole = videoRole
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<asset-clip"
        if let v = self.audioDuration { s += " audioDuration=\"\(v.xmlValue)\"" }
        if let v = self.audioRole { s += " audioRole=\"\(v)\"" }
        if let v = self.audioStart { s += " audioStart=\"\(v.xmlValue)\"" }
        if let v = self.duration { s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.format { s += " format=\"\(v.rawValue)\"" }
        if let v = self.lane { s += " lane=\"\(v)\"" }
        if let v = self.modDate { s += " modDate=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        do { let v = self.ref; s += " ref=\"\(v.rawValue)\"" }
        if let v = self.srcEnable { s += " srcEnable=\"\(v.rawValue)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if let v = self.tcFormat { s += " tcFormat=\"\(v.rawValue)\"" }
        if let v = self.tcStart { s += " tcStart=\"\(v.xmlValue)\"" }
        if let v = self.videoRole { s += " videoRole=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</asset-clip>"
        }
        return s
    }
}

public struct Audio: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var duration: FCPTime
    public var enabled: Audio.Enabled?
    public var lane: Swift.String?
    public var name: Swift.String?
    public var offset: FCPTime?
    public var outCh: Swift.String?
    public var ref: ResourceID
    public var role: Swift.String?
    public var srcCh: Swift.String?
    public var srcID: Swift.String?
    public var start: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime,
        enabled: Audio.Enabled? = nil,
        lane: Swift.String? = nil,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        outCh: Swift.String? = nil,
        ref: ResourceID,
        role: Swift.String? = nil,
        srcCh: Swift.String? = nil,
        srcID: Swift.String? = nil,
        start: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.enabled = enabled
        self.lane = lane
        self.name = name
        self.offset = offset
        self.outCh = outCh
        self.ref = ref
        self.role = role
        self.srcCh = srcCh
        self.srcID = srcID
        self.start = start
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<audio"
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.lane { s += " lane=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        if let v = self.outCh { s += " outCh=\"\(v)\"" }
        do { let v = self.ref; s += " ref=\"\(v.rawValue)\"" }
        if let v = self.role { s += " role=\"\(v)\"" }
        if let v = self.srcCh { s += " srcCh=\"\(v)\"" }
        if let v = self.srcID { s += " srcID=\"\(v)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</audio>"
        }
        return s
    }
}

public struct AudioChannelSource: FCPXMLElement {
    public enum Active: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var active: AudioChannelSource.Active?
    public var duration: FCPTime?
    public var enabled: AudioChannelSource.Enabled?
    public var outCh: Swift.String?
    public var role: Swift.String?
    public var srcCh: Swift.String
    public var start: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        active: AudioChannelSource.Active? = nil,
        duration: FCPTime? = nil,
        enabled: AudioChannelSource.Enabled? = nil,
        outCh: Swift.String? = nil,
        role: Swift.String? = nil,
        srcCh: Swift.String,
        start: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.active = active
        self.duration = duration
        self.enabled = enabled
        self.outCh = outCh
        self.role = role
        self.srcCh = srcCh
        self.start = start
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<audio-channel-source"
        if let v = self.active { s += " active=\"\(v.rawValue)\"" }
        if let v = self.duration { s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.outCh { s += " outCh=\"\(v)\"" }
        if let v = self.role { s += " role=\"\(v)\"" }
        do { let v = self.srcCh; s += " srcCh=\"\(v)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</audio-channel-source>"
        }
        return s
    }
}

public struct AudioRoleSource: FCPXMLElement {
    public enum Active: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var active: AudioRoleSource.Active?
    public var duration: FCPTime?
    public var enabled: AudioRoleSource.Enabled?
    public var role: Swift.String
    public var start: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        active: AudioRoleSource.Active? = nil,
        duration: FCPTime? = nil,
        enabled: AudioRoleSource.Enabled? = nil,
        role: Swift.String,
        start: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.active = active
        self.duration = duration
        self.enabled = enabled
        self.role = role
        self.start = start
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<audio-role-source"
        if let v = self.active { s += " active=\"\(v.rawValue)\"" }
        if let v = self.duration { s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        do { let v = self.role; s += " role=\"\(v)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</audio-role-source>"
        }
        return s
    }
}

public struct Audition: FCPXMLElement {
    public var lane: Swift.String?
    public var modDate: Swift.String?
    public var offset: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        lane: Swift.String? = nil,
        modDate: Swift.String? = nil,
        offset: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.lane = lane
        self.modDate = modDate
        self.offset = offset
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<audition"
        if let v = self.lane { s += " lane=\"\(v)\"" }
        if let v = self.modDate { s += " modDate=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</audition>"
        }
        return s
    }
}

public struct Bookmark: FCPXMLElement {
    public var children: [FCPXMLElement]
    public var text: Swift.String?

    public init(
        text: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.children = content()
        self.text = text
    }

    public var xmlString: Swift.String {
        var s = "<bookmark"
        if let text = text {
            s += ">\(text)</bookmark>"
        } else if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</bookmark>"
        }
        return s
    }
}

public struct Caption: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var duration: FCPTime
    public var enabled: Caption.Enabled?
    public var lane: Swift.String?
    public var name: Swift.String?
    public var offset: FCPTime?
    public var role: Swift.String?
    public var start: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime,
        enabled: Caption.Enabled? = nil,
        lane: Swift.String? = nil,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        role: Swift.String? = nil,
        start: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.enabled = enabled
        self.lane = lane
        self.name = name
        self.offset = offset
        self.role = role
        self.start = start
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<caption"
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.lane { s += " lane=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        if let v = self.role { s += " role=\"\(v)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</caption>"
        }
        return s
    }
}

public struct ChapterMarker: FCPXMLElement {
    public var duration: FCPTime?
    public var note: Swift.String?
    public var posterOffset: FCPTime?
    public var start: FCPTime
    public var value: Swift.String
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime? = nil,
        note: Swift.String? = nil,
        posterOffset: FCPTime? = nil,
        start: FCPTime,
        value: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.note = note
        self.posterOffset = posterOffset
        self.start = start
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<chapter-marker"
        if let v = self.duration { s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.note { s += " note=\"\(v)\"" }
        if let v = self.posterOffset { s += " posterOffset=\"\(v.xmlValue)\"" }
        do { let v = self.start; s += " start=\"\(v.xmlValue)\"" }
        do { let v = self.value; s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</chapter-marker>"
        }
        return s
    }
}

public struct Clip: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Tcformat: Swift.String, Sendable {
        case DF = "DF"
        case NDF = "NDF"
    }

    public var audioDuration: FCPTime?
    public var audioStart: FCPTime?
    public var duration: FCPTime
    public var enabled: Clip.Enabled?
    public var format: ResourceID?
    public var lane: Swift.String?
    public var modDate: Swift.String?
    public var name: Swift.String?
    public var offset: FCPTime?
    public var start: FCPTime?
    public var tcFormat: Clip.Tcformat?
    public var tcStart: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        audioDuration: FCPTime? = nil,
        audioStart: FCPTime? = nil,
        duration: FCPTime,
        enabled: Clip.Enabled? = nil,
        format: ResourceID? = nil,
        lane: Swift.String? = nil,
        modDate: Swift.String? = nil,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        start: FCPTime? = nil,
        tcFormat: Clip.Tcformat? = nil,
        tcStart: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.audioDuration = audioDuration
        self.audioStart = audioStart
        self.duration = duration
        self.enabled = enabled
        self.format = format
        self.lane = lane
        self.modDate = modDate
        self.name = name
        self.offset = offset
        self.start = start
        self.tcFormat = tcFormat
        self.tcStart = tcStart
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<clip"
        if let v = self.audioDuration { s += " audioDuration=\"\(v.xmlValue)\"" }
        if let v = self.audioStart { s += " audioStart=\"\(v.xmlValue)\"" }
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.format { s += " format=\"\(v.rawValue)\"" }
        if let v = self.lane { s += " lane=\"\(v)\"" }
        if let v = self.modDate { s += " modDate=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if let v = self.tcFormat { s += " tcFormat=\"\(v.rawValue)\"" }
        if let v = self.tcStart { s += " tcStart=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</clip>"
        }
        return s
    }
}

public struct CollectionFolder: FCPXMLElement {
    public var name: Swift.String
    public var children: [FCPXMLElement]

    public init(
        name: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.name = name
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<collection-folder"
        do { let v = self.name; s += " name=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</collection-folder>"
        }
        return s
    }
}

public struct ConformRate: FCPXMLElement {
    public enum Framesampling: Swift.String, Sendable {
        case floor = "floor"
        case nearestNeighbor = "nearest-neighbor"
        case frameBlending = "frame-blending"
        case opticalFlowClassic = "optical-flow-classic"
        case opticalFlow = "optical-flow"
        case opticalFlowFrc = "optical-flow-frc"
    }

    public enum Scaleenabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Srcframerate: Swift.String, Sendable {
        case _23_98 = "23.98"
        case _24 = "24"
        case _25 = "25"
        case _29_97 = "29.97"
        case _30 = "30"
        case _60 = "60"
        case _47_95 = "47.95"
        case _48 = "48"
        case _50 = "50"
        case _59_94 = "59.94"
        case _90 = "90"
        case _100 = "100"
        case _119_88 = "119.88"
        case _120 = "120"
    }

    public var frameSampling: ConformRate.Framesampling?
    public var scaleEnabled: ConformRate.Scaleenabled?
    public var srcFrameRate: ConformRate.Srcframerate?
    public var children: [FCPXMLElement]

    public init(
        frameSampling: ConformRate.Framesampling? = nil,
        scaleEnabled: ConformRate.Scaleenabled? = nil,
        srcFrameRate: ConformRate.Srcframerate? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.frameSampling = frameSampling
        self.scaleEnabled = scaleEnabled
        self.srcFrameRate = srcFrameRate
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<conform-rate"
        if let v = self.frameSampling { s += " frameSampling=\"\(v.rawValue)\"" }
        if let v = self.scaleEnabled { s += " scaleEnabled=\"\(v.rawValue)\"" }
        if let v = self.srcFrameRate { s += " srcFrameRate=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</conform-rate>"
        }
        return s
    }
}

public struct CropRect: FCPXMLElement {
    public var bottom: Swift.String?
    public var left: Swift.String?
    public var right: Swift.String?
    public var top: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        bottom: Swift.String? = nil,
        left: Swift.String? = nil,
        right: Swift.String? = nil,
        top: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.bottom = bottom
        self.left = left
        self.right = right
        self.top = top
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<crop-rect"
        if let v = self.bottom { s += " bottom=\"\(v)\"" }
        if let v = self.left { s += " left=\"\(v)\"" }
        if let v = self.right { s += " right=\"\(v)\"" }
        if let v = self.top { s += " top=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</crop-rect>"
        }
        return s
    }
}

public struct FCPData: FCPXMLElement {
    public var key: Swift.String?
    public var children: [FCPXMLElement]
    public var text: Swift.String?

    public init(
        key: Swift.String? = nil,
        text: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.key = key
        self.children = content()
        self.text = text
    }

    public var xmlString: Swift.String {
        var s = "<data"
        if let v = self.key { s += " key=\"\(v)\"" }
        if let text = text {
            s += ">\(text)</data>"
        } else if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</data>"
        }
        return s
    }
}

public struct Effect: FCPXMLElement {
    public var id: ResourceID
    public var name: Swift.String?
    public var src: Swift.String?
    public var uid: Swift.String
    public var children: [FCPXMLElement]

    public init(
        id: ResourceID,
        name: Swift.String? = nil,
        src: Swift.String? = nil,
        uid: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.id = id
        self.name = name
        self.src = src
        self.uid = uid
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<effect"
        do { let v = self.id; s += " id=\"\(v.rawValue)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.src { s += " src=\"\(v)\"" }
        do { let v = self.uid; s += " uid=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</effect>"
        }
        return s
    }
}

public struct Event: FCPXMLElement {
    public var name: Swift.String?
    public var uid: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        name: Swift.String? = nil,
        uid: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.name = name
        self.uid = uid
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<event"
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.uid { s += " uid=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</event>"
        }
        return s
    }
}

public struct Fadein: FCPXMLElement {
    public enum Kind: Swift.String, Sendable {
        case linear = "linear"
        case easeIn = "easeIn"
        case easeOut = "easeOut"
        case easeInOut = "easeInOut"
    }

    public var duration: FCPTime
    public var `type`: Fadein.Kind?
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime,
        `type`: Fadein.Kind? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.`type` = `type`
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<fadeIn"
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.`type` { s += " type=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</fadeIn>"
        }
        return s
    }
}

public struct Fadeout: FCPXMLElement {
    public enum Kind: Swift.String, Sendable {
        case linear = "linear"
        case easeIn = "easeIn"
        case easeOut = "easeOut"
        case easeInOut = "easeInOut"
    }

    public var duration: FCPTime
    public var `type`: Fadeout.Kind?
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime,
        `type`: Fadeout.Kind? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.`type` = `type`
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<fadeOut"
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.`type` { s += " type=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</fadeOut>"
        }
        return s
    }
}

public struct Fcpxml: FCPXMLElement {
    public enum Version: Swift.String, Sendable {
        case _1_14 = "1.14"
        case _1_13 = "1.13"
        case _1_12 = "1.12"
        case _1_11 = "1.11"
        case _1_10 = "1.10"
        case _1_9 = "1.9"
        case _1_8 = "1.8"
    }

    public var version: Fcpxml.Version?
    public var children: [FCPXMLElement]

    public init(
        version: Fcpxml.Version? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.version = version
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<fcpxml"
        if let v = self.version { s += " version=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</fcpxml>"
        }
        return s
    }
}

public struct FilterAudio: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var enabled: FilterAudio.Enabled?
    public var name: Swift.String?
    public var nameOverride: Swift.String?
    public var presetID: Swift.String?
    public var ref: ResourceID
    public var children: [FCPXMLElement]

    public init(
        enabled: FilterAudio.Enabled? = nil,
        name: Swift.String? = nil,
        nameOverride: Swift.String? = nil,
        presetID: Swift.String? = nil,
        ref: ResourceID,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.name = name
        self.nameOverride = nameOverride
        self.presetID = presetID
        self.ref = ref
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<filter-audio"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.nameOverride { s += " nameOverride=\"\(v)\"" }
        if let v = self.presetID { s += " presetID=\"\(v)\"" }
        do { let v = self.ref; s += " ref=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</filter-audio>"
        }
        return s
    }
}

public struct FilterVideo: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var enabled: FilterVideo.Enabled?
    public var name: Swift.String?
    public var nameOverride: Swift.String?
    public var ref: ResourceID
    public var children: [FCPXMLElement]

    public init(
        enabled: FilterVideo.Enabled? = nil,
        name: Swift.String? = nil,
        nameOverride: Swift.String? = nil,
        ref: ResourceID,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.name = name
        self.nameOverride = nameOverride
        self.ref = ref
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<filter-video"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.nameOverride { s += " nameOverride=\"\(v)\"" }
        do { let v = self.ref; s += " ref=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</filter-video>"
        }
        return s
    }
}

public struct FilterVideoMask: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Inverted: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var enabled: FilterVideoMask.Enabled?
    public var inverted: FilterVideoMask.Inverted?
    public var children: [FCPXMLElement]

    public init(
        enabled: FilterVideoMask.Enabled? = nil,
        inverted: FilterVideoMask.Inverted? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.inverted = inverted
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<filter-video-mask"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.inverted { s += " inverted=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</filter-video-mask>"
        }
        return s
    }
}

public struct Format: FCPXMLElement {
    public var colorSpace: ColorSpace?
    public var fieldOrder: FieldOrder?
    public var frameDuration: FCPTime?
    public var height: Swift.String?
    public var heroEye: HeroEye?
    public var id: ResourceID
    public var name: Swift.String?
    public var paspH: Swift.String?
    public var paspV: Swift.String?
    public var projection: Projection?
    public var stereoscopic: Stereoscopic?
    public var width: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        colorSpace: ColorSpace? = nil,
        fieldOrder: FieldOrder? = nil,
        frameDuration: FCPTime? = nil,
        height: Swift.String? = nil,
        heroEye: HeroEye? = nil,
        id: ResourceID,
        name: Swift.String? = nil,
        paspH: Swift.String? = nil,
        paspV: Swift.String? = nil,
        projection: Projection? = nil,
        stereoscopic: Stereoscopic? = nil,
        width: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.colorSpace = colorSpace
        self.fieldOrder = fieldOrder
        self.frameDuration = frameDuration
        self.height = height
        self.heroEye = heroEye
        self.id = id
        self.name = name
        self.paspH = paspH
        self.paspV = paspV
        self.projection = projection
        self.stereoscopic = stereoscopic
        self.width = width
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<format"
        if let v = self.colorSpace { s += " colorSpace=\"\(v.rawValue)\"" }
        if let v = self.fieldOrder { s += " fieldOrder=\"\(v.rawValue)\"" }
        if let v = self.frameDuration { s += " frameDuration=\"\(v.xmlValue)\"" }
        if let v = self.height { s += " height=\"\(v)\"" }
        if let v = self.heroEye { s += " heroEye=\"\(v.rawValue)\"" }
        do { let v = self.id; s += " id=\"\(v.rawValue)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.paspH { s += " paspH=\"\(v)\"" }
        if let v = self.paspV { s += " paspV=\"\(v)\"" }
        if let v = self.projection { s += " projection=\"\(v.rawValue)\"" }
        if let v = self.stereoscopic { s += " stereoscopic=\"\(v.rawValue)\"" }
        if let v = self.width { s += " width=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</format>"
        }
        return s
    }
}

public struct Gap: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var duration: FCPTime
    public var enabled: Gap.Enabled?
    public var name: Swift.String?
    public var offset: FCPTime?
    public var start: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime,
        enabled: Gap.Enabled? = nil,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        start: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.enabled = enabled
        self.name = name
        self.offset = offset
        self.start = start
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<gap"
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</gap>"
        }
        return s
    }
}

public struct HiddenClipMarker: FCPXMLElement {
    public var children: [FCPXMLElement]

    public init(
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<hidden-clip-marker"
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</hidden-clip-marker>"
        }
        return s
    }
}

public struct ImportOptions: FCPXMLElement {
    public var children: [FCPXMLElement]

    public init(
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<import-options"
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</import-options>"
        }
        return s
    }
}

public struct Keyframe: FCPXMLElement {
    public enum Curve: Swift.String, Sendable {
        case linear = "linear"
        case smooth = "smooth"
    }

    public enum Interp: Swift.String, Sendable {
        case linear = "linear"
        case ease = "ease"
        case easeIn = "easeIn"
        case easeOut = "easeOut"
    }

    public var auxValue: Swift.String?
    public var curve: Keyframe.Curve?
    public var interp: Keyframe.Interp?
    public var time: FCPTime
    public var value: Swift.String
    public var children: [FCPXMLElement]

    public init(
        auxValue: Swift.String? = nil,
        curve: Keyframe.Curve? = nil,
        interp: Keyframe.Interp? = nil,
        time: FCPTime,
        value: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.auxValue = auxValue
        self.curve = curve
        self.interp = interp
        self.time = time
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<keyframe"
        if let v = self.auxValue { s += " auxValue=\"\(v)\"" }
        if let v = self.curve { s += " curve=\"\(v.rawValue)\"" }
        if let v = self.interp { s += " interp=\"\(v.rawValue)\"" }
        do { let v = self.time; s += " time=\"\(v.xmlValue)\"" }
        do { let v = self.value; s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</keyframe>"
        }
        return s
    }
}

public struct Keyframeanimation: FCPXMLElement {
    public var children: [FCPXMLElement]

    public init(
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<keyframeAnimation"
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</keyframeAnimation>"
        }
        return s
    }
}

public struct Keyword: FCPXMLElement {
    public var duration: FCPTime?
    public var note: Swift.String?
    public var start: FCPTime?
    public var value: Swift.String
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime? = nil,
        note: Swift.String? = nil,
        start: FCPTime? = nil,
        value: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.note = note
        self.start = start
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<keyword"
        if let v = self.duration { s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.note { s += " note=\"\(v)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        do { let v = self.value; s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</keyword>"
        }
        return s
    }
}

public struct KeywordCollection: FCPXMLElement {
    public var name: Swift.String
    public var children: [FCPXMLElement]

    public init(
        name: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.name = name
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<keyword-collection"
        do { let v = self.name; s += " name=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</keyword-collection>"
        }
        return s
    }
}

public struct KeywordName: FCPXMLElement {
    public var value: Swift.String
    public var children: [FCPXMLElement]

    public init(
        value: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<keyword-name"
        do { let v = self.value; s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</keyword-name>"
        }
        return s
    }
}

public struct Library: FCPXMLElement {
    public enum Colorprocessing: Swift.String, Sendable {
        case standard = "standard"
        case wide = "wide"
        case wideHdr = "wide-hdr"
    }

    public var colorProcessing: Library.Colorprocessing?
    public var location: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        colorProcessing: Library.Colorprocessing? = nil,
        location: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.colorProcessing = colorProcessing
        self.location = location
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<library"
        if let v = self.colorProcessing { s += " colorProcessing=\"\(v.rawValue)\"" }
        if let v = self.location { s += " location=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</library>"
        }
        return s
    }
}

public struct LiveDrawing: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var animationType: Swift.String?
    public var dataLocator: ResourceID?
    public var duration: FCPTime
    public var enabled: LiveDrawing.Enabled?
    public var lane: Swift.String?
    public var name: Swift.String?
    public var offset: FCPTime?
    public var role: Swift.String?
    public var start: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        animationType: Swift.String? = nil,
        dataLocator: ResourceID? = nil,
        duration: FCPTime,
        enabled: LiveDrawing.Enabled? = nil,
        lane: Swift.String? = nil,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        role: Swift.String? = nil,
        start: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.animationType = animationType
        self.dataLocator = dataLocator
        self.duration = duration
        self.enabled = enabled
        self.lane = lane
        self.name = name
        self.offset = offset
        self.role = role
        self.start = start
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<live-drawing"
        if let v = self.animationType { s += " animationType=\"\(v)\"" }
        if let v = self.dataLocator { s += " dataLocator=\"\(v.rawValue)\"" }
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.lane { s += " lane=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        if let v = self.role { s += " role=\"\(v)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</live-drawing>"
        }
        return s
    }
}

public struct Locator: FCPXMLElement {
    public var id: ResourceID
    public var url: Swift.String
    public var children: [FCPXMLElement]

    public init(
        id: ResourceID,
        url: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.id = id
        self.url = url
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<locator"
        do { let v = self.id; s += " id=\"\(v.rawValue)\"" }
        do { let v = self.url; s += " url=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</locator>"
        }
        return s
    }
}

public struct Marker: FCPXMLElement {
    public var completed: Swift.String?
    public var duration: FCPTime?
    public var note: Swift.String?
    public var start: FCPTime
    public var value: Swift.String
    public var children: [FCPXMLElement]

    public init(
        completed: Swift.String? = nil,
        duration: FCPTime? = nil,
        note: Swift.String? = nil,
        start: FCPTime,
        value: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.completed = completed
        self.duration = duration
        self.note = note
        self.start = start
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<marker"
        if let v = self.completed { s += " completed=\"\(v)\"" }
        if let v = self.duration { s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.note { s += " note=\"\(v)\"" }
        do { let v = self.start; s += " start=\"\(v.xmlValue)\"" }
        do { let v = self.value; s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</marker>"
        }
        return s
    }
}

public struct MaskIsolation: FCPXMLElement {
    public enum Blendmode: Swift.String, Sendable {
        case add = "add"
        case subtract = "subtract"
        case multiply = "multiply"
    }

    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Kind: Swift.String, Sendable {
        case _3D = "3D"
        case HSL = "HSL"
    }

    public var blendMode: MaskIsolation.Blendmode?
    public var enabled: MaskIsolation.Enabled?
    public var name: Swift.String?
    public var `type`: MaskIsolation.Kind?
    public var children: [FCPXMLElement]

    public init(
        blendMode: MaskIsolation.Blendmode? = nil,
        enabled: MaskIsolation.Enabled? = nil,
        name: Swift.String? = nil,
        `type`: MaskIsolation.Kind? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.blendMode = blendMode
        self.enabled = enabled
        self.name = name
        self.`type` = `type`
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<mask-isolation"
        if let v = self.blendMode { s += " blendMode=\"\(v.rawValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.`type` { s += " type=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</mask-isolation>"
        }
        return s
    }
}

public struct MaskShape: FCPXMLElement {
    public enum Blendmode: Swift.String, Sendable {
        case add = "add"
        case subtract = "subtract"
        case multiply = "multiply"
    }

    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var blendMode: MaskShape.Blendmode?
    public var enabled: MaskShape.Enabled?
    public var name: Swift.String?
    public var tracking: ResourceID?
    public var children: [FCPXMLElement]

    public init(
        blendMode: MaskShape.Blendmode? = nil,
        enabled: MaskShape.Enabled? = nil,
        name: Swift.String? = nil,
        tracking: ResourceID? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.blendMode = blendMode
        self.enabled = enabled
        self.name = name
        self.tracking = tracking
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<mask-shape"
        if let v = self.blendMode { s += " blendMode=\"\(v.rawValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.tracking { s += " tracking=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</mask-shape>"
        }
        return s
    }
}

public struct MatchAnalysisType: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Rule: Swift.String, Sendable {
        case isAvailable = "isAvailable"
        case isMissing = "isMissing"
    }

    public enum Value: Swift.String, Sendable {
        case any = "any"
        case transcript = "transcript"
        case visual = "visual"
    }

    public var enabled: MatchAnalysisType.Enabled?
    public var rule: MatchAnalysisType.Rule?
    public var value: MatchAnalysisType.Value?
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchAnalysisType.Enabled? = nil,
        rule: MatchAnalysisType.Rule? = nil,
        value: MatchAnalysisType.Value? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.rule = rule
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-analysis-type"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.rule { s += " rule=\"\(v.rawValue)\"" }
        if let v = self.value { s += " value=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-analysis-type>"
        }
        return s
    }
}

public struct MatchClip: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Rule: Swift.String, Sendable {
        case `is` = "is"
        case isNot = "isNot"
    }

    public enum Kind: Swift.String, Sendable {
        case audition = "audition"
        case synchronized = "synchronized"
        case compound = "compound"
        case multicam = "multicam"
        case layeredGraphic = "layeredGraphic"
        case project = "project"
    }

    public var enabled: MatchClip.Enabled?
    public var rule: MatchClip.Rule?
    public var `type`: MatchClip.Kind
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchClip.Enabled? = nil,
        rule: MatchClip.Rule? = nil,
        `type`: MatchClip.Kind,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.rule = rule
        self.`type` = `type`
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-clip"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.rule { s += " rule=\"\(v.rawValue)\"" }
        do { let v = self.`type`; s += " type=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-clip>"
        }
        return s
    }
}

public struct MatchKeywords: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Rule: Swift.String, Sendable {
        case includesAny = "includesAny"
        case includesAll = "includesAll"
        case doesNotIncludeAny = "doesNotIncludeAny"
        case doesNotIncludeAll = "doesNotIncludeAll"
    }

    public var enabled: MatchKeywords.Enabled?
    public var rule: MatchKeywords.Rule?
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchKeywords.Enabled? = nil,
        rule: MatchKeywords.Rule? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.rule = rule
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-keywords"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.rule { s += " rule=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-keywords>"
        }
        return s
    }
}

public struct MatchMarkers: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Kind: Swift.String, Sendable {
        case all = "all"
        case standard = "standard"
        case allTodo = "allTodo"
        case complete = "complete"
        case incomplete = "incomplete"
    }

    public var enabled: MatchMarkers.Enabled?
    public var `type`: MatchMarkers.Kind?
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchMarkers.Enabled? = nil,
        `type`: MatchMarkers.Kind? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.`type` = `type`
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-markers"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.`type` { s += " type=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-markers>"
        }
        return s
    }
}

public struct MatchMedia: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Rule: Swift.String, Sendable {
        case `is` = "is"
        case isNot = "isNot"
    }

    public enum Kind: Swift.String, Sendable {
        case videoWithAudio = "videoWithAudio"
        case videoOnly = "videoOnly"
        case audioOnly = "audioOnly"
        case stills = "stills"
    }

    public var enabled: MatchMedia.Enabled?
    public var rule: MatchMedia.Rule?
    public var `type`: MatchMedia.Kind
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchMedia.Enabled? = nil,
        rule: MatchMedia.Rule? = nil,
        `type`: MatchMedia.Kind,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.rule = rule
        self.`type` = `type`
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-media"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.rule { s += " rule=\"\(v.rawValue)\"" }
        do { let v = self.`type`; s += " type=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-media>"
        }
        return s
    }
}

public struct MatchProperty: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Key: Swift.String, Sendable {
        case reel = "reel"
        case scene = "scene"
        case take = "take"
        case audioOutputChannels = "audioOutputChannels"
        case frameSize = "frameSize"
        case videoFrameRate = "videoFrameRate"
        case audioSampleRate = "audioSampleRate"
        case cameraName = "cameraName"
        case cameraAngle = "cameraAngle"
        case projection = "projection"
        case stereoscopic = "stereoscopic"
        case cinematic = "cinematic"
    }

    public enum Rule: Swift.String, Sendable {
        case includes = "includes"
        case doesNotInclude = "doesNotInclude"
        case `is` = "is"
        case isNot = "isNot"
        case isSet = "isSet"
        case isNotSet = "isNotSet"
        case startsWith = "startsWith"
        case endsWith = "endsWith"
    }

    public var enabled: MatchProperty.Enabled?
    public var key: MatchProperty.Key
    public var rule: MatchProperty.Rule?
    public var value: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchProperty.Enabled? = nil,
        key: MatchProperty.Key,
        rule: MatchProperty.Rule? = nil,
        value: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.key = key
        self.rule = rule
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-property"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        do { let v = self.key; s += " key=\"\(v.rawValue)\"" }
        if let v = self.rule { s += " rule=\"\(v.rawValue)\"" }
        if let v = self.value { s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-property>"
        }
        return s
    }
}

public struct MatchRatings: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Value: Swift.String, Sendable {
        case favorites = "favorites"
        case rejected = "rejected"
    }

    public var enabled: MatchRatings.Enabled?
    public var value: MatchRatings.Value
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchRatings.Enabled? = nil,
        value: MatchRatings.Value,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-ratings"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        do { let v = self.value; s += " value=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-ratings>"
        }
        return s
    }
}

public struct MatchRepresentation: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Rule: Swift.String, Sendable {
        case isAvailable = "isAvailable"
        case isMissing = "isMissing"
    }

    public enum Kind: Swift.String, Sendable {
        case original = "original"
        case optimized = "optimized"
        case proxy = "proxy"
    }

    public var enabled: MatchRepresentation.Enabled?
    public var rule: MatchRepresentation.Rule?
    public var `type`: MatchRepresentation.Kind
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchRepresentation.Enabled? = nil,
        rule: MatchRepresentation.Rule? = nil,
        `type`: MatchRepresentation.Kind,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.rule = rule
        self.`type` = `type`
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-representation"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.rule { s += " rule=\"\(v.rawValue)\"" }
        do { let v = self.`type`; s += " type=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-representation>"
        }
        return s
    }
}

public struct MatchRoles: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Rule: Swift.String, Sendable {
        case includesAny = "includesAny"
        case includesAll = "includesAll"
        case doesNotIncludeAny = "doesNotIncludeAny"
        case doesNotIncludeAll = "doesNotIncludeAll"
    }

    public var enabled: MatchRoles.Enabled?
    public var rule: MatchRoles.Rule?
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchRoles.Enabled? = nil,
        rule: MatchRoles.Rule? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.rule = rule
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-roles"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.rule { s += " rule=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-roles>"
        }
        return s
    }
}

public struct MatchShot: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Rule: Swift.String, Sendable {
        case includesAny = "includesAny"
        case includesAll = "includesAll"
        case doesNotIncludeAny = "doesNotIncludeAny"
        case doesNotIncludeAll = "doesNotIncludeAll"
    }

    public var enabled: MatchShot.Enabled?
    public var rule: MatchShot.Rule?
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchShot.Enabled? = nil,
        rule: MatchShot.Rule? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.rule = rule
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-shot"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.rule { s += " rule=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-shot>"
        }
        return s
    }
}

public struct MatchStabilization: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Rule: Swift.String, Sendable {
        case includesAny = "includesAny"
        case includesAll = "includesAll"
        case doesNotIncludeAny = "doesNotIncludeAny"
        case doesNotIncludeAll = "doesNotIncludeAll"
    }

    public var enabled: MatchStabilization.Enabled?
    public var rule: MatchStabilization.Rule?
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchStabilization.Enabled? = nil,
        rule: MatchStabilization.Rule? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.rule = rule
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-stabilization"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.rule { s += " rule=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-stabilization>"
        }
        return s
    }
}

public struct MatchText: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Rule: Swift.String, Sendable {
        case includes = "includes"
        case doesNotInclude = "doesNotInclude"
        case `is` = "is"
        case isNot = "isNot"
        case startsWith = "startsWith"
        case endsWith = "endsWith"
        case isRelatedTo = "isRelatedTo"
    }

    public enum Scope: Swift.String, Sendable {
        case all = "all"
        case notes = "notes"
        case names = "names"
        case markers = "markers"
        case transcript = "transcript"
        case visual = "visual"
        case allText = "all-text"
    }

    public var enabled: MatchText.Enabled?
    public var rule: MatchText.Rule?
    public var scope: MatchText.Scope?
    public var value: Swift.String
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchText.Enabled? = nil,
        rule: MatchText.Rule? = nil,
        scope: MatchText.Scope? = nil,
        value: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.rule = rule
        self.scope = scope
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-text"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.rule { s += " rule=\"\(v.rawValue)\"" }
        if let v = self.scope { s += " scope=\"\(v.rawValue)\"" }
        do { let v = self.value; s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-text>"
        }
        return s
    }
}

public struct MatchTime: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Rule: Swift.String, Sendable {
        case `is` = "is"
        case isBefore = "isBefore"
        case isAfter = "isAfter"
    }

    public enum Kind: Swift.String, Sendable {
        case contentCreated = "contentCreated"
        case dateImported = "dateImported"
    }

    public var enabled: MatchTime.Enabled?
    public var rule: MatchTime.Rule
    public var `type`: MatchTime.Kind
    public var value: Swift.String
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchTime.Enabled? = nil,
        rule: MatchTime.Rule,
        `type`: MatchTime.Kind,
        value: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.rule = rule
        self.`type` = `type`
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-time"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        do { let v = self.rule; s += " rule=\"\(v.rawValue)\"" }
        do { let v = self.`type`; s += " type=\"\(v.rawValue)\"" }
        do { let v = self.value; s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-time>"
        }
        return s
    }
}

public struct MatchTimerange: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Rule: Swift.String, Sendable {
        case isInLast = "isInLast"
        case isNotInLast = "isNotInLast"
    }

    public enum Kind: Swift.String, Sendable {
        case contentCreated = "contentCreated"
        case dateImported = "dateImported"
    }

    public enum Units: Swift.String, Sendable {
        case hour = "hour"
        case day = "day"
        case week = "week"
        case month = "month"
        case year = "year"
    }

    public var enabled: MatchTimerange.Enabled?
    public var rule: MatchTimerange.Rule
    public var `type`: MatchTimerange.Kind
    public var units: MatchTimerange.Units?
    public var value: Swift.String
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchTimerange.Enabled? = nil,
        rule: MatchTimerange.Rule,
        `type`: MatchTimerange.Kind,
        units: MatchTimerange.Units? = nil,
        value: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.rule = rule
        self.`type` = `type`
        self.units = units
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-timeRange"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        do { let v = self.rule; s += " rule=\"\(v.rawValue)\"" }
        do { let v = self.`type`; s += " type=\"\(v.rawValue)\"" }
        if let v = self.units { s += " units=\"\(v.rawValue)\"" }
        do { let v = self.value; s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-timeRange>"
        }
        return s
    }
}

public struct MatchUsage: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Rule: Swift.String, Sendable {
        case used = "used"
        case unused = "unused"
    }

    public var enabled: MatchUsage.Enabled?
    public var rule: MatchUsage.Rule?
    public var children: [FCPXMLElement]

    public init(
        enabled: MatchUsage.Enabled? = nil,
        rule: MatchUsage.Rule? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.enabled = enabled
        self.rule = rule
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<match-usage"
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.rule { s += " rule=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</match-usage>"
        }
        return s
    }
}

public struct McAngle: FCPXMLElement {
    public var angleID: Swift.String
    public var name: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        angleID: Swift.String,
        name: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.angleID = angleID
        self.name = name
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<mc-angle"
        do { let v = self.angleID; s += " angleID=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</mc-angle>"
        }
        return s
    }
}

public struct McClip: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Srcenable: Swift.String, Sendable {
        case all = "all"
        case audio = "audio"
        case video = "video"
    }

    public var audioDuration: FCPTime?
    public var audioStart: FCPTime?
    public var duration: FCPTime
    public var enabled: McClip.Enabled?
    public var lane: Swift.String?
    public var modDate: Swift.String?
    public var name: Swift.String?
    public var offset: FCPTime?
    public var ref: ResourceID
    public var srcEnable: McClip.Srcenable?
    public var start: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        audioDuration: FCPTime? = nil,
        audioStart: FCPTime? = nil,
        duration: FCPTime,
        enabled: McClip.Enabled? = nil,
        lane: Swift.String? = nil,
        modDate: Swift.String? = nil,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        ref: ResourceID,
        srcEnable: McClip.Srcenable? = nil,
        start: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.audioDuration = audioDuration
        self.audioStart = audioStart
        self.duration = duration
        self.enabled = enabled
        self.lane = lane
        self.modDate = modDate
        self.name = name
        self.offset = offset
        self.ref = ref
        self.srcEnable = srcEnable
        self.start = start
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<mc-clip"
        if let v = self.audioDuration { s += " audioDuration=\"\(v.xmlValue)\"" }
        if let v = self.audioStart { s += " audioStart=\"\(v.xmlValue)\"" }
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.lane { s += " lane=\"\(v)\"" }
        if let v = self.modDate { s += " modDate=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        do { let v = self.ref; s += " ref=\"\(v.rawValue)\"" }
        if let v = self.srcEnable { s += " srcEnable=\"\(v.rawValue)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</mc-clip>"
        }
        return s
    }
}

public struct McSource: FCPXMLElement {
    public enum Srcenable: Swift.String, Sendable {
        case all = "all"
        case audio = "audio"
        case video = "video"
        case none = "none"
    }

    public var angleID: Swift.String
    public var srcEnable: McSource.Srcenable?
    public var children: [FCPXMLElement]

    public init(
        angleID: Swift.String,
        srcEnable: McSource.Srcenable? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.angleID = angleID
        self.srcEnable = srcEnable
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<mc-source"
        do { let v = self.angleID; s += " angleID=\"\(v)\"" }
        if let v = self.srcEnable { s += " srcEnable=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</mc-source>"
        }
        return s
    }
}

public struct Md: FCPXMLElement {
    public enum Editable: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Kind: Swift.String, Sendable {
        case string = "string"
        case boolean = "boolean"
        case integer = "integer"
        case float = "float"
        case date = "date"
        case timecode = "timecode"
    }

    public var description: Swift.String?
    public var displayName: Swift.String?
    public var editable: Md.Editable?
    public var key: Swift.String
    public var source: Swift.String?
    public var `type`: Md.Kind?
    public var value: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        description: Swift.String? = nil,
        displayName: Swift.String? = nil,
        editable: Md.Editable? = nil,
        key: Swift.String,
        source: Swift.String? = nil,
        `type`: Md.Kind? = nil,
        value: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.description = description
        self.displayName = displayName
        self.editable = editable
        self.key = key
        self.source = source
        self.`type` = `type`
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<md"
        if let v = self.description { s += " description=\"\(v)\"" }
        if let v = self.displayName { s += " displayName=\"\(v)\"" }
        if let v = self.editable { s += " editable=\"\(v.rawValue)\"" }
        do { let v = self.key; s += " key=\"\(v)\"" }
        if let v = self.source { s += " source=\"\(v)\"" }
        if let v = self.`type` { s += " type=\"\(v.rawValue)\"" }
        if let v = self.value { s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</md>"
        }
        return s
    }
}

public struct Media: FCPXMLElement {
    public var id: ResourceID
    public var modDate: Swift.String?
    public var name: Swift.String?
    public var projectRef: ResourceID?
    public var uid: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        id: ResourceID,
        modDate: Swift.String? = nil,
        name: Swift.String? = nil,
        projectRef: ResourceID? = nil,
        uid: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.id = id
        self.modDate = modDate
        self.name = name
        self.projectRef = projectRef
        self.uid = uid
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<media"
        do { let v = self.id; s += " id=\"\(v.rawValue)\"" }
        if let v = self.modDate { s += " modDate=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.projectRef { s += " projectRef=\"\(v.rawValue)\"" }
        if let v = self.uid { s += " uid=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</media>"
        }
        return s
    }
}

public struct MediaRep: FCPXMLElement {
    public enum Kind: Swift.String, Sendable {
        case originalMedia = "original-media"
        case proxyMedia = "proxy-media"
    }

    public var kind: MediaRep.Kind?
    public var sig: Swift.String?
    public var src: Swift.String
    public var suggestedFilename: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        kind: MediaRep.Kind? = nil,
        sig: Swift.String? = nil,
        src: Swift.String,
        suggestedFilename: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.kind = kind
        self.sig = sig
        self.src = src
        self.suggestedFilename = suggestedFilename
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<media-rep"
        if let v = self.kind { s += " kind=\"\(v.rawValue)\"" }
        if let v = self.sig { s += " sig=\"\(v)\"" }
        do { let v = self.src; s += " src=\"\(v)\"" }
        if let v = self.suggestedFilename { s += " suggestedFilename=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</media-rep>"
        }
        return s
    }
}

public struct Metadata: FCPXMLElement {
    public var children: [FCPXMLElement]

    public init(
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<metadata"
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</metadata>"
        }
        return s
    }
}

public struct Multicam: FCPXMLElement {
    public enum Tcformat: Swift.String, Sendable {
        case DF = "DF"
        case NDF = "NDF"
    }

    public var duration: FCPTime?
    public var format: ResourceID
    public var renderFormat: Swift.String?
    public var tcFormat: Multicam.Tcformat?
    public var tcStart: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime? = nil,
        format: ResourceID,
        renderFormat: Swift.String? = nil,
        tcFormat: Multicam.Tcformat? = nil,
        tcStart: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.format = format
        self.renderFormat = renderFormat
        self.tcFormat = tcFormat
        self.tcStart = tcStart
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<multicam"
        if let v = self.duration { s += " duration=\"\(v.xmlValue)\"" }
        do { let v = self.format; s += " format=\"\(v.rawValue)\"" }
        if let v = self.renderFormat { s += " renderFormat=\"\(v)\"" }
        if let v = self.tcFormat { s += " tcFormat=\"\(v.rawValue)\"" }
        if let v = self.tcStart { s += " tcStart=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</multicam>"
        }
        return s
    }
}

public struct Mute: FCPXMLElement {
    public var duration: FCPTime?
    public var start: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime? = nil,
        start: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.start = start
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<mute"
        if let v = self.duration { s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</mute>"
        }
        return s
    }
}

public struct Note: FCPXMLElement {
    public var children: [FCPXMLElement]
    public var text: Swift.String?

    public init(
        text: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.children = content()
        self.text = text
    }

    public var xmlString: Swift.String {
        var s = "<note"
        if let text = text {
            s += ">\(text)</note>"
        } else if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</note>"
        }
        return s
    }
}

public struct ObjectTracker: FCPXMLElement {
    public var children: [FCPXMLElement]

    public init(
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<object-tracker"
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</object-tracker>"
        }
        return s
    }
}

public struct Option: FCPXMLElement {
    public var key: Swift.String
    public var value: Swift.String
    public var children: [FCPXMLElement]

    public init(
        key: Swift.String,
        value: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.key = key
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<option"
        do { let v = self.key; s += " key=\"\(v)\"" }
        do { let v = self.value; s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</option>"
        }
        return s
    }
}

public struct PanRect: FCPXMLElement {
    public var bottom: Swift.String?
    public var left: Swift.String?
    public var right: Swift.String?
    public var top: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        bottom: Swift.String? = nil,
        left: Swift.String? = nil,
        right: Swift.String? = nil,
        top: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.bottom = bottom
        self.left = left
        self.right = right
        self.top = top
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<pan-rect"
        if let v = self.bottom { s += " bottom=\"\(v)\"" }
        if let v = self.left { s += " left=\"\(v)\"" }
        if let v = self.right { s += " right=\"\(v)\"" }
        if let v = self.top { s += " top=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</pan-rect>"
        }
        return s
    }
}

public struct Param: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var auxValue: Swift.String?
    public var enabled: Param.Enabled?
    public var key: Swift.String?
    public var name: Swift.String
    public var value: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        auxValue: Swift.String? = nil,
        enabled: Param.Enabled? = nil,
        key: Swift.String? = nil,
        name: Swift.String,
        value: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.auxValue = auxValue
        self.enabled = enabled
        self.key = key
        self.name = name
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<param"
        if let v = self.auxValue { s += " auxValue=\"\(v)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.key { s += " key=\"\(v)\"" }
        do { let v = self.name; s += " name=\"\(v)\"" }
        if let v = self.value { s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</param>"
        }
        return s
    }
}

public struct Project: FCPXMLElement {
    public var id: ResourceID?
    public var modDate: Swift.String?
    public var name: Swift.String?
    public var uid: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        id: ResourceID? = nil,
        modDate: Swift.String? = nil,
        name: Swift.String? = nil,
        uid: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.id = id
        self.modDate = modDate
        self.name = name
        self.uid = uid
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<project"
        if let v = self.id { s += " id=\"\(v.rawValue)\"" }
        if let v = self.modDate { s += " modDate=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.uid { s += " uid=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</project>"
        }
        return s
    }
}

public struct Rating: FCPXMLElement {
    public enum Value: Swift.String, Sendable {
        case favorite = "favorite"
        case reject = "reject"
    }

    public var duration: FCPTime?
    public var name: Swift.String?
    public var note: Swift.String?
    public var start: FCPTime?
    public var value: Rating.Value
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime? = nil,
        name: Swift.String? = nil,
        note: Swift.String? = nil,
        start: FCPTime? = nil,
        value: Rating.Value,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.name = name
        self.note = note
        self.start = start
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<rating"
        if let v = self.duration { s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.note { s += " note=\"\(v)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        do { let v = self.value; s += " value=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</rating>"
        }
        return s
    }
}

public struct RefClip: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Srcenable: Swift.String, Sendable {
        case all = "all"
        case audio = "audio"
        case video = "video"
    }

    public enum Useaudiosubroles: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var audioDuration: FCPTime?
    public var audioStart: FCPTime?
    public var duration: FCPTime
    public var enabled: RefClip.Enabled?
    public var lane: Swift.String?
    public var modDate: Swift.String?
    public var name: Swift.String?
    public var offset: FCPTime?
    public var ref: ResourceID
    public var srcEnable: RefClip.Srcenable?
    public var start: FCPTime?
    public var useAudioSubroles: RefClip.Useaudiosubroles?
    public var children: [FCPXMLElement]

    public init(
        audioDuration: FCPTime? = nil,
        audioStart: FCPTime? = nil,
        duration: FCPTime,
        enabled: RefClip.Enabled? = nil,
        lane: Swift.String? = nil,
        modDate: Swift.String? = nil,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        ref: ResourceID,
        srcEnable: RefClip.Srcenable? = nil,
        start: FCPTime? = nil,
        useAudioSubroles: RefClip.Useaudiosubroles? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.audioDuration = audioDuration
        self.audioStart = audioStart
        self.duration = duration
        self.enabled = enabled
        self.lane = lane
        self.modDate = modDate
        self.name = name
        self.offset = offset
        self.ref = ref
        self.srcEnable = srcEnable
        self.start = start
        self.useAudioSubroles = useAudioSubroles
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<ref-clip"
        if let v = self.audioDuration { s += " audioDuration=\"\(v.xmlValue)\"" }
        if let v = self.audioStart { s += " audioStart=\"\(v.xmlValue)\"" }
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.lane { s += " lane=\"\(v)\"" }
        if let v = self.modDate { s += " modDate=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        do { let v = self.ref; s += " ref=\"\(v.rawValue)\"" }
        if let v = self.srcEnable { s += " srcEnable=\"\(v.rawValue)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if let v = self.useAudioSubroles { s += " useAudioSubroles=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</ref-clip>"
        }
        return s
    }
}

public struct Reserved: FCPXMLElement {
    public var children: [FCPXMLElement]
    public var text: Swift.String?

    public init(
        text: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.children = content()
        self.text = text
    }

    public var xmlString: Swift.String {
        var s = "<reserved"
        if let text = text {
            s += ">\(text)</reserved>"
        } else if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</reserved>"
        }
        return s
    }
}

public struct Resources: FCPXMLElement {
    public var children: [FCPXMLElement]

    public init(
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<resources"
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</resources>"
        }
        return s
    }
}

public struct Role: FCPXMLElement {
    public var name: Swift.String
    public var children: [FCPXMLElement]

    public init(
        name: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.name = name
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<role"
        do { let v = self.name; s += " name=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</role>"
        }
        return s
    }
}

public struct Sequence: FCPXMLElement {
    public enum Audiolayout: Swift.String, Sendable {
        case mono = "mono"
        case stereo = "stereo"
        case surround = "surround"
    }

    public enum Audiorate: Swift.String, Sendable {
        case _32k = "32k"
        case _44_1k = "44.1k"
        case _48k = "48k"
        case _88_2k = "88.2k"
        case _96k = "96k"
        case _176_4k = "176.4k"
        case _192k = "192k"
    }

    public enum Tcformat: Swift.String, Sendable {
        case DF = "DF"
        case NDF = "NDF"
    }

    public var audioLayout: Sequence.Audiolayout?
    public var audioRate: Sequence.Audiorate?
    public var duration: FCPTime?
    public var format: ResourceID
    public var keywords: Swift.String?
    public var renderFormat: Swift.String?
    public var tcFormat: Sequence.Tcformat?
    public var tcStart: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        audioLayout: Sequence.Audiolayout? = nil,
        audioRate: Sequence.Audiorate? = nil,
        duration: FCPTime? = nil,
        format: ResourceID,
        keywords: Swift.String? = nil,
        renderFormat: Swift.String? = nil,
        tcFormat: Sequence.Tcformat? = nil,
        tcStart: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.audioLayout = audioLayout
        self.audioRate = audioRate
        self.duration = duration
        self.format = format
        self.keywords = keywords
        self.renderFormat = renderFormat
        self.tcFormat = tcFormat
        self.tcStart = tcStart
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<sequence"
        if let v = self.audioLayout { s += " audioLayout=\"\(v.rawValue)\"" }
        if let v = self.audioRate { s += " audioRate=\"\(v.rawValue)\"" }
        if let v = self.duration { s += " duration=\"\(v.xmlValue)\"" }
        do { let v = self.format; s += " format=\"\(v.rawValue)\"" }
        if let v = self.keywords { s += " keywords=\"\(v)\"" }
        if let v = self.renderFormat { s += " renderFormat=\"\(v)\"" }
        if let v = self.tcFormat { s += " tcFormat=\"\(v.rawValue)\"" }
        if let v = self.tcStart { s += " tcStart=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</sequence>"
        }
        return s
    }
}

public struct ShotType: FCPXMLElement {
    public enum Value: Swift.String, Sendable {
        case onePerson = "onePerson"
        case twoPersons = "twoPersons"
        case group = "group"
        case closeUp = "closeUp"
        case mediumShot = "mediumShot"
        case wideShot = "wideShot"
    }

    public var value: ShotType.Value
    public var children: [FCPXMLElement]

    public init(
        value: ShotType.Value,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<shot-type"
        do { let v = self.value; s += " value=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</shot-type>"
        }
        return s
    }
}

public struct SmartCollection: FCPXMLElement {
    public enum Match: Swift.String, Sendable {
        case any = "any"
        case all = "all"
    }

    public var match: SmartCollection.Match
    public var name: Swift.String
    public var children: [FCPXMLElement]

    public init(
        match: SmartCollection.Match,
        name: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.match = match
        self.name = name
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<smart-collection"
        do { let v = self.match; s += " match=\"\(v.rawValue)\"" }
        do { let v = self.name; s += " name=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</smart-collection>"
        }
        return s
    }
}

public struct Spine: FCPXMLElement {
    public var format: ResourceID?
    public var lane: Swift.String?
    public var name: Swift.String?
    public var offset: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        format: ResourceID? = nil,
        lane: Swift.String? = nil,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.format = format
        self.lane = lane
        self.name = name
        self.offset = offset
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<spine"
        if let v = self.format { s += " format=\"\(v.rawValue)\"" }
        if let v = self.lane { s += " lane=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</spine>"
        }
        return s
    }
}

public struct StabilizationType: FCPXMLElement {
    public enum Value: Swift.String, Sendable {
        case excessiveShake = "excessiveShake"
    }

    public var value: StabilizationType.Value
    public var children: [FCPXMLElement]

    public init(
        value: StabilizationType.Value,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<stabilization-type"
        do { let v = self.value; s += " value=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</stabilization-type>"
        }
        return s
    }
}

public struct FCPString: FCPXMLElement {
    public var children: [FCPXMLElement]
    public var text: Swift.String?

    public init(
        text: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.children = content()
        self.text = text
    }

    public var xmlString: Swift.String {
        var s = "<string"
        if let text = text {
            s += ">\(text)</string>"
        } else if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</string>"
        }
        return s
    }
}

public struct SyncClip: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Tcformat: Swift.String, Sendable {
        case DF = "DF"
        case NDF = "NDF"
    }

    public var audioDuration: FCPTime?
    public var audioStart: FCPTime?
    public var duration: FCPTime
    public var enabled: SyncClip.Enabled?
    public var format: ResourceID?
    public var lane: Swift.String?
    public var modDate: Swift.String?
    public var name: Swift.String?
    public var offset: FCPTime?
    public var start: FCPTime?
    public var tcFormat: SyncClip.Tcformat?
    public var tcStart: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        audioDuration: FCPTime? = nil,
        audioStart: FCPTime? = nil,
        duration: FCPTime,
        enabled: SyncClip.Enabled? = nil,
        format: ResourceID? = nil,
        lane: Swift.String? = nil,
        modDate: Swift.String? = nil,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        start: FCPTime? = nil,
        tcFormat: SyncClip.Tcformat? = nil,
        tcStart: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.audioDuration = audioDuration
        self.audioStart = audioStart
        self.duration = duration
        self.enabled = enabled
        self.format = format
        self.lane = lane
        self.modDate = modDate
        self.name = name
        self.offset = offset
        self.start = start
        self.tcFormat = tcFormat
        self.tcStart = tcStart
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<sync-clip"
        if let v = self.audioDuration { s += " audioDuration=\"\(v.xmlValue)\"" }
        if let v = self.audioStart { s += " audioStart=\"\(v.xmlValue)\"" }
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.format { s += " format=\"\(v.rawValue)\"" }
        if let v = self.lane { s += " lane=\"\(v)\"" }
        if let v = self.modDate { s += " modDate=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if let v = self.tcFormat { s += " tcFormat=\"\(v.rawValue)\"" }
        if let v = self.tcStart { s += " tcStart=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</sync-clip>"
        }
        return s
    }
}

public struct SyncSource: FCPXMLElement {
    public enum Sourceid: Swift.String, Sendable {
        case storyline = "storyline"
        case connected = "connected"
    }

    public var sourceID: SyncSource.Sourceid
    public var children: [FCPXMLElement]

    public init(
        sourceID: SyncSource.Sourceid,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.sourceID = sourceID
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<sync-source"
        do { let v = self.sourceID; s += " sourceID=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</sync-source>"
        }
        return s
    }
}

public struct Text: FCPXMLElement {
    public enum Alignment: Swift.String, Sendable {
        case left = "left"
        case center = "center"
        case right = "right"
    }

    public enum DisplayStyle: Swift.String, Sendable {
        case popOn = "pop-on"
        case paintOn = "paint-on"
        case rollUp = "roll-up"
    }

    public enum Placement: Swift.String, Sendable {
        case left = "left"
        case right = "right"
        case top = "top"
        case bottom = "bottom"
    }

    public var alignment: Text.Alignment?
    public var displayStyle: Text.DisplayStyle?
    public var placement: Text.Placement?
    public var position: Swift.String?
    public var rollUpHeight: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        alignment: Text.Alignment? = nil,
        displayStyle: Text.DisplayStyle? = nil,
        placement: Text.Placement? = nil,
        position: Swift.String? = nil,
        rollUpHeight: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.alignment = alignment
        self.displayStyle = displayStyle
        self.placement = placement
        self.position = position
        self.rollUpHeight = rollUpHeight
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<text"
        if let v = self.alignment { s += " alignment=\"\(v.rawValue)\"" }
        if let v = self.displayStyle { s += " display-style=\"\(v.rawValue)\"" }
        if let v = self.placement { s += " placement=\"\(v.rawValue)\"" }
        if let v = self.position { s += " position=\"\(v)\"" }
        if let v = self.rollUpHeight { s += " roll-up-height=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</text>"
        }
        return s
    }
}

public struct TextStyle: FCPXMLElement {
    public enum Alignment: Swift.String, Sendable {
        case left = "left"
        case center = "center"
        case right = "right"
        case justified = "justified"
    }

    public enum Bold: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Italic: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public enum Underline: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var alignment: TextStyle.Alignment?
    public var backgroundColor: Swift.String?
    public var baseline: Swift.String?
    public var baselineOffset: Swift.String?
    public var bold: TextStyle.Bold?
    public var font: Swift.String?
    public var fontColor: Swift.String?
    public var fontFace: Swift.String?
    public var fontSize: Swift.String?
    public var italic: TextStyle.Italic?
    public var kerning: Swift.String?
    public var lineSpacing: Swift.String?
    public var ref: ResourceID?
    public var shadowBlurRadius: Swift.String?
    public var shadowColor: Swift.String?
    public var shadowOffset: Swift.String?
    public var strokeColor: Swift.String?
    public var strokeWidth: Swift.String?
    public var tabStops: Swift.String?
    public var underline: TextStyle.Underline?
    public var children: [FCPXMLElement]

    public init(
        alignment: TextStyle.Alignment? = nil,
        backgroundColor: Swift.String? = nil,
        baseline: Swift.String? = nil,
        baselineOffset: Swift.String? = nil,
        bold: TextStyle.Bold? = nil,
        font: Swift.String? = nil,
        fontColor: Swift.String? = nil,
        fontFace: Swift.String? = nil,
        fontSize: Swift.String? = nil,
        italic: TextStyle.Italic? = nil,
        kerning: Swift.String? = nil,
        lineSpacing: Swift.String? = nil,
        ref: ResourceID? = nil,
        shadowBlurRadius: Swift.String? = nil,
        shadowColor: Swift.String? = nil,
        shadowOffset: Swift.String? = nil,
        strokeColor: Swift.String? = nil,
        strokeWidth: Swift.String? = nil,
        tabStops: Swift.String? = nil,
        underline: TextStyle.Underline? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.alignment = alignment
        self.backgroundColor = backgroundColor
        self.baseline = baseline
        self.baselineOffset = baselineOffset
        self.bold = bold
        self.font = font
        self.fontColor = fontColor
        self.fontFace = fontFace
        self.fontSize = fontSize
        self.italic = italic
        self.kerning = kerning
        self.lineSpacing = lineSpacing
        self.ref = ref
        self.shadowBlurRadius = shadowBlurRadius
        self.shadowColor = shadowColor
        self.shadowOffset = shadowOffset
        self.strokeColor = strokeColor
        self.strokeWidth = strokeWidth
        self.tabStops = tabStops
        self.underline = underline
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<text-style"
        if let v = self.alignment { s += " alignment=\"\(v.rawValue)\"" }
        if let v = self.backgroundColor { s += " backgroundColor=\"\(v)\"" }
        if let v = self.baseline { s += " baseline=\"\(v)\"" }
        if let v = self.baselineOffset { s += " baselineOffset=\"\(v)\"" }
        if let v = self.bold { s += " bold=\"\(v.rawValue)\"" }
        if let v = self.font { s += " font=\"\(v)\"" }
        if let v = self.fontColor { s += " fontColor=\"\(v)\"" }
        if let v = self.fontFace { s += " fontFace=\"\(v)\"" }
        if let v = self.fontSize { s += " fontSize=\"\(v)\"" }
        if let v = self.italic { s += " italic=\"\(v.rawValue)\"" }
        if let v = self.kerning { s += " kerning=\"\(v)\"" }
        if let v = self.lineSpacing { s += " lineSpacing=\"\(v)\"" }
        if let v = self.ref { s += " ref=\"\(v.rawValue)\"" }
        if let v = self.shadowBlurRadius { s += " shadowBlurRadius=\"\(v)\"" }
        if let v = self.shadowColor { s += " shadowColor=\"\(v)\"" }
        if let v = self.shadowOffset { s += " shadowOffset=\"\(v)\"" }
        if let v = self.strokeColor { s += " strokeColor=\"\(v)\"" }
        if let v = self.strokeWidth { s += " strokeWidth=\"\(v)\"" }
        if let v = self.tabStops { s += " tabStops=\"\(v)\"" }
        if let v = self.underline { s += " underline=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</text-style>"
        }
        return s
    }
}

public struct TextStyleDef: FCPXMLElement {
    public var id: ResourceID
    public var name: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        id: ResourceID,
        name: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.id = id
        self.name = name
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<text-style-def"
        do { let v = self.id; s += " id=\"\(v.rawValue)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</text-style-def>"
        }
        return s
    }
}

public struct Timemap: FCPXMLElement {
    public enum Framesampling: Swift.String, Sendable {
        case floor = "floor"
        case nearestNeighbor = "nearest-neighbor"
        case frameBlending = "frame-blending"
        case opticalFlowClassic = "optical-flow-classic"
        case opticalFlow = "optical-flow"
        case opticalFlowFrc = "optical-flow-frc"
    }

    public enum Preservespitch: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var frameSampling: Timemap.Framesampling?
    public var preservesPitch: Timemap.Preservespitch?
    public var children: [FCPXMLElement]

    public init(
        frameSampling: Timemap.Framesampling? = nil,
        preservesPitch: Timemap.Preservespitch? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.frameSampling = frameSampling
        self.preservesPitch = preservesPitch
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<timeMap"
        if let v = self.frameSampling { s += " frameSampling=\"\(v.rawValue)\"" }
        if let v = self.preservesPitch { s += " preservesPitch=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</timeMap>"
        }
        return s
    }
}

public struct Timept: FCPXMLElement {
    public enum Interp: Swift.String, Sendable {
        case smooth2 = "smooth2"
        case linear = "linear"
        case smooth = "smooth"
    }

    public var inTime: FCPTime?
    public var interp: Timept.Interp?
    public var outTime: FCPTime?
    public var time: FCPTime
    public var value: Swift.String
    public var children: [FCPXMLElement]

    public init(
        inTime: FCPTime? = nil,
        interp: Timept.Interp? = nil,
        outTime: FCPTime? = nil,
        time: FCPTime,
        value: Swift.String,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.inTime = inTime
        self.interp = interp
        self.outTime = outTime
        self.time = time
        self.value = value
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<timept"
        if let v = self.inTime { s += " inTime=\"\(v.xmlValue)\"" }
        if let v = self.interp { s += " interp=\"\(v.rawValue)\"" }
        if let v = self.outTime { s += " outTime=\"\(v.xmlValue)\"" }
        do { let v = self.time; s += " time=\"\(v.xmlValue)\"" }
        do { let v = self.value; s += " value=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</timept>"
        }
        return s
    }
}

public struct Title: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var duration: FCPTime
    public var enabled: Title.Enabled?
    public var lane: Swift.String?
    public var name: Swift.String?
    public var offset: FCPTime?
    public var ref: ResourceID
    public var role: Swift.String?
    public var start: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime,
        enabled: Title.Enabled? = nil,
        lane: Swift.String? = nil,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        ref: ResourceID,
        role: Swift.String? = nil,
        start: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.enabled = enabled
        self.lane = lane
        self.name = name
        self.offset = offset
        self.ref = ref
        self.role = role
        self.start = start
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<title"
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.lane { s += " lane=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        do { let v = self.ref; s += " ref=\"\(v.rawValue)\"" }
        if let v = self.role { s += " role=\"\(v)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</title>"
        }
        return s
    }
}

public struct TrackingShape: FCPXMLElement {
    public enum Analysismethod: Swift.String, Sendable {
        case automatic = "automatic"
        case combined = "combined"
        case machineLearning = "machineLearning"
        case pointCloud = "pointCloud"
    }

    public enum Offsetenabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var analysisMethod: TrackingShape.Analysismethod?
    public var dataLocator: ResourceID?
    public var id: ResourceID
    public var name: Swift.String?
    public var offsetEnabled: TrackingShape.Offsetenabled?
    public var children: [FCPXMLElement]

    public init(
        analysisMethod: TrackingShape.Analysismethod? = nil,
        dataLocator: ResourceID? = nil,
        id: ResourceID,
        name: Swift.String? = nil,
        offsetEnabled: TrackingShape.Offsetenabled? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.analysisMethod = analysisMethod
        self.dataLocator = dataLocator
        self.id = id
        self.name = name
        self.offsetEnabled = offsetEnabled
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<tracking-shape"
        if let v = self.analysisMethod { s += " analysisMethod=\"\(v.rawValue)\"" }
        if let v = self.dataLocator { s += " dataLocator=\"\(v.rawValue)\"" }
        do { let v = self.id; s += " id=\"\(v.rawValue)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offsetEnabled { s += " offsetEnabled=\"\(v.rawValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</tracking-shape>"
        }
        return s
    }
}

public struct Transition: FCPXMLElement {
    public var duration: FCPTime
    public var name: Swift.String?
    public var offset: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.name = name
        self.offset = offset
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<transition"
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</transition>"
        }
        return s
    }
}

public struct TrimRect: FCPXMLElement {
    public var bottom: Swift.String?
    public var left: Swift.String?
    public var right: Swift.String?
    public var top: Swift.String?
    public var children: [FCPXMLElement]

    public init(
        bottom: Swift.String? = nil,
        left: Swift.String? = nil,
        right: Swift.String? = nil,
        top: Swift.String? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.bottom = bottom
        self.left = left
        self.right = right
        self.top = top
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<trim-rect"
        if let v = self.bottom { s += " bottom=\"\(v)\"" }
        if let v = self.left { s += " left=\"\(v)\"" }
        if let v = self.right { s += " right=\"\(v)\"" }
        if let v = self.top { s += " top=\"\(v)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</trim-rect>"
        }
        return s
    }
}

public struct Video: FCPXMLElement {
    public enum Enabled: Swift.String, Sendable {
        case _0 = "0"
        case _1 = "1"
    }

    public var duration: FCPTime
    public var enabled: Video.Enabled?
    public var lane: Swift.String?
    public var name: Swift.String?
    public var offset: FCPTime?
    public var ref: ResourceID
    public var role: Swift.String?
    public var srcID: Swift.String?
    public var start: FCPTime?
    public var children: [FCPXMLElement]

    public init(
        duration: FCPTime,
        enabled: Video.Enabled? = nil,
        lane: Swift.String? = nil,
        name: Swift.String? = nil,
        offset: FCPTime? = nil,
        ref: ResourceID,
        role: Swift.String? = nil,
        srcID: Swift.String? = nil,
        start: FCPTime? = nil,
        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }
    ) {
        self.duration = duration
        self.enabled = enabled
        self.lane = lane
        self.name = name
        self.offset = offset
        self.ref = ref
        self.role = role
        self.srcID = srcID
        self.start = start
        self.children = content()
    }

    public var xmlString: Swift.String {
        var s = "<video"
        do { let v = self.duration; s += " duration=\"\(v.xmlValue)\"" }
        if let v = self.enabled { s += " enabled=\"\(v.rawValue)\"" }
        if let v = self.lane { s += " lane=\"\(v)\"" }
        if let v = self.name { s += " name=\"\(v)\"" }
        if let v = self.offset { s += " offset=\"\(v.xmlValue)\"" }
        do { let v = self.ref; s += " ref=\"\(v.rawValue)\"" }
        if let v = self.role { s += " role=\"\(v)\"" }
        if let v = self.srcID { s += " srcID=\"\(v)\"" }
        if let v = self.start { s += " start=\"\(v.xmlValue)\"" }
        if children.isEmpty {
            s += "/>"
        } else {
            s += ">"
            for child in children { s += child.xmlString }
            s += "</video>"
        }
        return s
    }
}


