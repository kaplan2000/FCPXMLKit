import Foundation

class FCPXMLTranspiler: NSObject, XMLParserDelegate {
    var output = ""
    var indentLevel = 0
    
    // Known time attribute names (from DTD %time; entity)
    let timeAttrs: Set<String> = [
        "start", "duration", "offset", "tcStart", "frameDuration",
        "audioStart", "audioDuration", "time", "inTime", "outTime",
        "posterOffset"
    ]
    
    // Known IDREF attribute names (should become ResourceID)
    let resourceIDAttrs: Set<String> = [
        "id", "ref", "format", "projectRef", "tracking", "dataLocator"
    ]
    
    // Attributes with custom wrapper types
    let colorSpaceAttrs: Set<String> = ["colorSpace", "colorSpaceOverride"]
    let projectionAttrs: Set<String> = ["projection", "projectionOverride"]
    let stereoscopicAttrs: Set<String> = ["stereoscopic", "stereoscopicOverride"]
    let fieldOrderAttrs: Set<String> = ["fieldOrder"]
    let heroEyeAttrs: Set<String> = ["heroEye", "heroEyeOverride"]
    
    // Known enum values from DTD
    let enumKeywords: Set<String> = [
        "NDF", "DF", "stereo", "mono", "surround",
        "all", "any", "is", "isNot",
        "original-media", "proxy-media",
        "videoOnly", "videoWithAudio", "audioOnly", "stills",
        "project", "audition", "synchronized", "compound", "multicam", "layeredGraphic",
        "favorites", "rejected", "favorite", "reject",
        "used", "unused",
        "includes", "doesNotInclude", "startsWith", "endsWith", "isRelatedTo",
        "includesAny", "includesAll", "doesNotIncludeAny", "doesNotIncludeAll",
        "isAvailable", "isMissing",
        "contentCreated", "dateImported",
        "isBefore", "isAfter",
        "isInLast", "isNotInLast",
        "hour", "day", "week", "month", "year",
        "standard", "wide", "wide-hdr",
        "trim", "crop", "pan",
        "fit", "fill", "none",
        "automatic", "inertiaCam", "smoothCam",
        "low", "medium", "high", "extraHigh",
        "spherical", "cartesian",
        "normal", "tinyPlanet",
        "add", "subtract", "multiply",
        "3D", "HSL",
        "floor", "nearest-neighbor", "frame-blending", "optical-flow-classic", "optical-flow", "optical-flow-frc",
        "smooth2", "linear", "smooth",
        "easeIn", "easeOut", "easeInOut", "ease",
        "flat", "voice_enhance", "music_enhance", "loudness", "hum_reduction", "bass_boost", "bass_reduce", "treble_boost", "treble_reduce",
        "storyline", "connected",
        "onePerson", "twoPersons", "group", "closeUp", "mediumShot", "wideShot",
        "excessiveShake",
        "standard", "allTodo", "complete", "incomplete",
        "pop-on", "paint-on", "roll-up",
        "left", "right", "center", "justified", "top", "bottom",
        "reel", "scene", "take", "audioOutputChannels", "frameSize", "videoFrameRate", "audioSampleRate", "cameraName", "cameraAngle", "cinematic",
        "isSet", "isNotSet",
        "string", "boolean", "integer", "float", "date", "timecode",
        "original", "optimized", "proxy",
        "audio", "video",
        "automatic", "combined", "machineLearning", "pointCloud",
        "conformNone", "conformAuto", "conformHLGtoSDR", "conformPQtoSDR", "conformHLGtoPQ", "conformPQtoHLG", "conformSDRtoHLG75", "conformSDRtoHLG100", "conformSDRtoPQ",
        "manual",
        "any", "transcript", "visual", "all-text", "notes", "names", "markers",
    ]
    
    let audioRateValues: Set<String> = ["48k", "44.1k", "32k", "96k", "176.4k", "192k", "88.2k"]
    let srcFrameRateValues: Set<String> = ["23.98", "24", "25", "29.97", "30", "60", "47.95", "48", "50", "59.94", "90", "100", "119.88", "120"]
    
    // Version values for fcpxml
    let versionValues: Set<String> = ["1.14", "1.13", "1.12", "1.11", "1.10", "1.9", "1.8"]
    
    func transpile(xmlData: Data) -> String {
        let parser = XMLParser(data: xmlData)
        parser.delegate = self
        parser.parse()
        return output
    }
    
    private func indent() -> String { String(repeating: "    ", count: indentLevel) }
    
    private func swiftTypeName(_ name: String) -> String {
        let parts = name.components(separatedBy: "-")
        return parts.map { $0.capitalized }.joined()
    }
    
    private func swiftName(_ name: String) -> String {
        let sanitized = name.replacingOccurrences(of: ".", with: "_")
                           .replacingOccurrences(of: ":", with: "_")
                           .replacingOccurrences(of: " ", with: "_")
        let parts = sanitized.components(separatedBy: "-")
        var camelCase = parts.enumerated().map { index, part in
            if index == 0 { return part }
            return part.capitalized
        }.joined()
        
        if camelCase.isEmpty { return "_empty" }
        if let first = camelCase.first, first.isNumber {
            camelCase = "_" + camelCase
        }
        
        let reserved = ["protocol", "struct", "extension", "enum", "class", "var", "let", "func", "type", "self", "Any", "String", "Int", "Double", "Bool", "is", "as", "in", "where", "case", "default"]
        if reserved.contains(camelCase) {
            return "`\(camelCase)`"
        }
        return camelCase
    }
    
    private func swiftValue(_ elementName: String, _ attrName: String, _ value: String) -> String {
        // fcpxml version -> Version enum
        if elementName == "fcpxml" && attrName == "version" && versionValues.contains(value) {
            return ".\(swiftName(value))"
        }
        
        // Time attributes -> FCPTime string literal
        if timeAttrs.contains(attrName) {
            return "\"\(value)\"" // FCPTime conforms to ExpressibleByStringLiteral
        }
        
        // Resource ID attributes -> ResourceID string literal
        if resourceIDAttrs.contains(attrName) {
            return "\"\(value)\"" // ResourceID conforms to ExpressibleByStringLiteral
        }
        
        // ColorSpace attributes -> ColorSpace
        if colorSpaceAttrs.contains(attrName) {
            switch value {
            case "1-1-1 (Rec. 709)": return ".rec709"
            case "1-1-1 (Rec. 601 (NTSC))": return ".rec601_NTSC"
            case "1-1-1 (Rec. 601 (PAL))": return ".rec601_PAL"
            case "9-16-9 (Rec. 2020)": return ".rec2020"
            case "9-18-9 (Rec. 2020 PQ)": return ".rec2020_PQ"
            case "9-14-9 (Rec. 2020 HLG)": return ".rec2020_HLG"
            default: return "\"\(value)\""
            }
        }
        
        // Projection attributes
        if projectionAttrs.contains(attrName) {
            switch value {
            case "none": return ".none"
            case "equirectangular": return ".equirectangular"
            case "fisheye": return ".fisheye"
            case "back-to-back fisheye": return ".backToBackFisheye"
            case "cubic": return ".cubic"
            default: return "\"\(value)\""
            }
        }
        
        // Stereoscopic attributes
        if stereoscopicAttrs.contains(attrName) {
            switch value {
            case "mono": return ".mono"
            case "side by side": return ".sideBySide"
            case "over under": return ".overUnder"
            default: return "\"\(value)\""
            }
        }
        
        // FieldOrder attributes
        if fieldOrderAttrs.contains(attrName) {
            switch value {
            case "progressive": return ".progressive"
            case "upper first": return ".upperFirst"
            case "lower first": return ".lowerFirst"
            default: return "\"\(value)\""
            }
        }
        
        // HeroEye attributes
        if heroEyeAttrs.contains(attrName) {
            switch value {
            case "left": return ".left"
            case "right": return ".right"
            default: return "\"\(value)\""
            }
        }
        
        // Audio rate enums
        if audioRateValues.contains(value) {
            return ".\(swiftName(value))"
        }
        
        // Source frame rate enums
        if attrName == "srcFrameRate" && srcFrameRateValues.contains(value) {
            return ".\(swiftName(value))"
        }
        
        // Boolean-like enums (0/1) for known boolean attributes
        if (value == "0" || value == "1") && enumKeywords.contains(value) == false {
            // Check if this looks like an enum attribute
            let booleanAttrs: Set<String> = ["enabled", "scaleEnabled", "hasVideo", "hasAudio", "bold", "italic", "underline", "autoOrient", "autoScale", "swapEyes", "inverted", "preservesPitch", "active", "offsetEnabled", "useAudioSubroles"]
            if booleanAttrs.contains(attrName) {
                return "._\(value)"
            }
        }
        
        // Known enum values
        if enumKeywords.contains(value) {
            return ".\(swiftName(value))"
        }
        
        return "\"\(value)\""
    }

    func parser(_ parser: XMLParser, didStartElement elementName: String, namespaceURI: String?, qualifiedName qName: String?, attributes attributeDict: [String : String] = [:]) {
        let typeName = swiftTypeName(elementName)
        var line = "\(indent())\(typeName)("
        
        let attrs = attributeDict.map { "\(swiftName($0.key)): \(swiftValue(elementName, $0.key, $0.value))" }
        line += attrs.sorted().joined(separator: ", ")
        line += ") {"
        
        output += line + "\n"
        indentLevel += 1
    }
    
    func parser(_ parser: XMLParser, didEndElement elementName: String, namespaceURI: String?, qualifiedName qName: String?) {
        indentLevel -= 1
        output += "\(indent())}\n"
    }
    
    func parser(_ parser: XMLParser, foundCharacters string: String) {
        let trimmed = string.trimmingCharacters(in: .whitespacesAndNewlines)
        if !trimmed.isEmpty {
            // Escape quotes in PCDATA
            let escaped = trimmed.replacingOccurrences(of: "\"", with: "\\\"")
            output += "\(indent())// PCDATA: \(escaped)\n"
        }
    }
}

// CLI Logic
let args = CommandLine.arguments
if args.count < 2 {
    print("Usage: swift transpile.swift <input.fcpxml>")
    exit(1)
}

let fileUrl = URL(fileURLWithPath: args[1])
if let data = try? Data(contentsOf: fileUrl) {
    let transpiler = FCPXMLTranspiler()
    print("// Generated from \(args[1])")
    print("// Uses FCPXMLKit types: FCPTime, ColorSpace, ResourceID, etc.\n")
    print("import FCPXMLKit\n")
    print("let doc = " + transpiler.transpile(xmlData: data).trimmingCharacters(in: .whitespacesAndNewlines))
    print("\nprint(doc.xmlString)")
}
