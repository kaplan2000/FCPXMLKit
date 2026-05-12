import Foundation

// MARK: - Models

struct Attribute {
    let name: String
    let type: String
    let defaultValue: String
    
    var isRequired: Bool { defaultValue.contains("#REQUIRED") }
    var isOptional: Bool { defaultValue.contains("#IMPLIED") || isFixed || hasDefaultLiteral }
    var isFixed: Bool { defaultValue.contains("#FIXED") }
    var hasDefaultLiteral: Bool { defaultValue.contains("\"") || defaultValue.contains("'") }
}

struct Element {
    let name: String
    let contentModel: String
}

// MARK: - Parser

class DTDParser {
    var entities: [String: String] = [:]
    var elements: [String: Element] = [:]
    var attributes: [String: [Attribute]] = [:]
    // Track which attributes are %time; type BEFORE entity resolution
    var timeAttributes: Set<String> = [] // "elementName.attrName"
    
    func parse(dtdContent: String) {
        let cleaned = clean(dtdContent)
        parseEntities(cleaned)
        detectTimeAttributes(cleaned)
        parseElements(cleaned)
        parseAttributes(cleaned)
    }
    
    private func clean(_ content: String) -> String {
        let commentRegex = try! NSRegularExpression(pattern: "<!--[\\s\\S]*?-->", options: [])
        let noComments = commentRegex.stringByReplacingMatches(in: content, options: [], range: NSRange(location: 0, length: content.count), withTemplate: "")
        
        let lines = noComments.components(separatedBy: .newlines)
        var joined = ""
        var currentTag = ""
        for line in lines {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            if trimmed.isEmpty { continue }
            
            if currentTag.isEmpty {
                if trimmed.hasPrefix("<!") {
                    currentTag = trimmed
                }
            } else {
                currentTag += " " + trimmed
            }
            
            if currentTag.hasSuffix(">") {
                joined += currentTag + "\n"
                currentTag = ""
            }
        }
        return joined
    }
    
    private func parseEntities(_ content: String) {
        let entityRegex = try! NSRegularExpression(pattern: "<!ENTITY\\s+%\\s+([\\w.-]+)\\s+\"([^\"]+)\"\\s*>", options: [])
        let range = NSRange(location: 0, length: content.count)
        let matches = entityRegex.matches(in: content, options: [], range: range)
        
        for match in matches {
            let name = (content as NSString).substring(with: match.range(at: 1))
            let value = (content as NSString).substring(with: match.range(at: 2))
            entities[name] = value
        }
        
        var changed = true
        while changed {
            changed = false
            for (name, value) in entities {
                let resolved = resolve(value)
                if resolved != value {
                    entities[name] = resolved
                    changed = true
                }
            }
        }
    }
    
    /// Detect attributes that use %time; BEFORE entity resolution replaces them
    private func detectTimeAttributes(_ content: String) {
        // Look for direct %time; usage in ATTLIST
        let attlistRegex = try! NSRegularExpression(pattern: "<!ATTLIST\\s+([\\w.-]+)\\s+([^>]+)>", options: [])
        let range = NSRange(location: 0, length: content.count)
        let matches = attlistRegex.matches(in: content, options: [], range: range)
        
        for match in matches {
            let elementName = (content as NSString).substring(with: match.range(at: 1))
            let body = (content as NSString).substring(with: match.range(at: 2))
            
            // Find attrs with %time; type
            let timeAttrRegex = try! NSRegularExpression(pattern: "([\\w.-]+)\\s+%time;", options: [])
            let timeMatches = timeAttrRegex.matches(in: body, options: [], range: NSRange(location: 0, length: body.count))
            for tm in timeMatches {
                let attrName = (body as NSString).substring(with: tm.range(at: 1))
                timeAttributes.insert("\(elementName).\(attrName)")
            }
        }
        
        // Also detect %time; in entity definitions that get expanded into ATTLIST
        // Known time attribute names from entities like %clip_attrs;, %media_attrs;, etc.
        let knownTimeAttrs = ["start", "duration", "offset", "tcStart", "frameDuration",
                              "audioStart", "audioDuration", "time", "inTime", "outTime",
                              "posterOffset"]
        // These get applied to many elements via entity expansion
        // We'll mark them globally
        for attr in knownTimeAttrs {
            timeAttributes.insert("*.\(attr)")
        }
    }
    
    func isTimeAttribute(element: String, attr: String) -> Bool {
        return timeAttributes.contains("\(element).\(attr)") || timeAttributes.contains("*.\(attr)")
    }
    
    private func resolve(_ text: String) -> String {
        var result = text
        for (name, value) in entities {
            result = result.replacingOccurrences(of: "%\(name);", with: value)
        }
        return result
    }
    
    private func parseElements(_ content: String) {
        let elementRegex = try! NSRegularExpression(pattern: "<!ELEMENT\\s+([\\w.-]+)\\s+([^>]+)>", options: [])
        let range = NSRange(location: 0, length: content.count)
        let matches = elementRegex.matches(in: content, options: [], range: range)
        
        for match in matches {
            let name = (content as NSString).substring(with: match.range(at: 1))
            let model = (content as NSString).substring(with: match.range(at: 2))
            elements[name] = Element(name: name, contentModel: resolve(model).trimmingCharacters(in: .whitespaces))
        }
    }
    
    private func parseAttributes(_ content: String) {
        let attlistRegex = try! NSRegularExpression(pattern: "<!ATTLIST\\s+([\\w.-]+)\\s+([^>]+)>", options: [])
        let range = NSRange(location: 0, length: content.count)
        let matches = attlistRegex.matches(in: content, options: [], range: range)
        
        for match in matches {
            let elementName = (content as NSString).substring(with: match.range(at: 1))
            let body = resolve((content as NSString).substring(with: match.range(at: 2)))
            
            let attrPattern = "([\\w.-]+)\\s+((?:\\([^)]+\\))|\\S+)\\s+([^#\\s\"]*(?:#\\w+)?(?:\\s*\"[^\"]*\")?)"
            let attrRegex = try! NSRegularExpression(pattern: attrPattern, options: [])
            let attrMatches = attrRegex.matches(in: body, options: [], range: NSRange(location: 0, length: body.count))
            
            var attrs: [Attribute] = attributes[elementName] ?? []
            for attrMatch in attrMatches {
                let name = (body as NSString).substring(with: attrMatch.range(at: 1))
                let type = (body as NSString).substring(with: attrMatch.range(at: 2))
                let defaultValue = (body as NSString).substring(with: attrMatch.range(at: 3))
                attrs.append(Attribute(name: name, type: type, defaultValue: defaultValue))
            }
            attributes[elementName] = attrs.sorted(by: { $0.name < $1.name })
        }
    }
}

// MARK: - Custom Type Mapping

/// Maps attribute names to custom wrapper types
struct TypeMapping {
    // Attributes that should use FCPTime
    static func isTimeAttr(_ elementName: String, _ attrName: String, _ parser: DTDParser) -> Bool {
        return parser.isTimeAttribute(element: elementName, attr: attrName)
    }
    
    // Attributes that should use ColorSpace
    static let colorSpaceAttrs: Set<String> = ["colorSpace", "colorSpaceOverride"]
    
    // Attributes that should use Projection
    static let projectionAttrs: Set<String> = ["projection", "projectionOverride"]
    
    // Attributes that should use Stereoscopic
    static let stereoscopicAttrs: Set<String> = ["stereoscopic", "stereoscopicOverride"]
    
    // Attributes that should use FieldOrder
    static let fieldOrderAttrs: Set<String> = ["fieldOrder"]
    
    // Attributes that should use HeroEye
    static let heroEyeAttrs: Set<String> = ["heroEye", "heroEyeOverride"]
    
    // Attributes that should use ResourceID (ID and IDREF types in DTD)
    static let resourceIDAttrs: Set<String> = ["id", "ref", "format", "projectRef", "tracking", "dataLocator"]
    
    static func customType(elementName: String, attrName: String, attrType: String, parser: DTDParser) -> String? {
        if isTimeAttr(elementName, attrName, parser) { return "FCPTime" }
        if colorSpaceAttrs.contains(attrName) { return "ColorSpace" }
        if projectionAttrs.contains(attrName) { return "Projection" }
        if stereoscopicAttrs.contains(attrName) { return "Stereoscopic" }
        if fieldOrderAttrs.contains(attrName) { return "FieldOrder" }
        if heroEyeAttrs.contains(attrName) { return "HeroEye" }
        if attrType == "ID" || attrType == "IDREF" { return "ResourceID" }
        return nil
    }
}

// MARK: - Generator

class CodeGenerator {
    let parser: DTDParser
    
    init(parser: DTDParser) {
        self.parser = parser
    }
    
    func generate() -> Swift.String {
        var output = """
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

"""
        
        let sortedElements = parser.elements.keys.sorted()
        for name in sortedElements {
            output += generateStruct(for: name)
            output += "\n"
        }
        
        return output
    }
    
    private func swiftName(_ name: Swift.String) -> Swift.String {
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
    
    private func swiftTypeName(_ name: Swift.String) -> Swift.String {
        let sanitized = name.replacingOccurrences(of: ".", with: "_")
                           .replacingOccurrences(of: ":", with: "_")
                           .replacingOccurrences(of: " ", with: "_")
        let parts = sanitized.components(separatedBy: "-")
        var typeName = parts.map { $0.capitalized }.joined()
        
        if typeName.isEmpty { return "Empty" }
        
        if let first = typeName.first, first.isNumber {
            typeName = "_" + typeName
        }
        
        let reserved = ["String", "Int", "Double", "Bool", "Optional", "Array", "Dictionary", "Data", "Type"]
        if reserved.contains(typeName) {
            if typeName == "Type" { return "Kind" }
            return "FCP\(typeName)"
        }
        return typeName
    }
    
    private func generateStruct(for name: Swift.String) -> Swift.String {
        let typeName = swiftTypeName(name)
        let element = parser.elements[name]!
        let attrs = parser.attributes[name] ?? []
        
        var content = "public struct \(typeName): FCPXMLElement {\n"
        
        // Generate enums for choice attributes
        for attr in attrs {
            if attr.type.hasPrefix("(") && !hasCustomType(elementName: name, attr: attr) {
                content += generateEnum(for: attr, in: typeName)
            }
        }
        // Special: version enum for fcpxml
        if typeName == "Fcpxml" {
            content += "    public enum Version: Swift.String, Sendable {\n"
            content += "        case _1_14 = \"1.14\"\n"
            content += "        case _1_13 = \"1.13\"\n"
            content += "        case _1_12 = \"1.12\"\n"
            content += "        case _1_11 = \"1.11\"\n"
            content += "        case _1_10 = \"1.10\"\n"
            content += "        case _1_9 = \"1.9\"\n"
            content += "        case _1_8 = \"1.8\"\n"
            content += "    }\n\n"
        }
        
        // Properties
        for attr in attrs {
            let pName = swiftName(attr.name)
            let pType = resolvePropertyType(elementName: name, attr: attr, structName: typeName)
            let optionalStr = attr.isOptional ? "?" : ""
            content += "    public var \(pName): \(pType)\(optionalStr)\n"
        }
        
        let isPcData = element.contentModel == "(#PCDATA)"
        content += "    public var children: [FCPXMLElement]\n"
        if isPcData {
            content += "    public var text: Swift.String?\n"
        }
        
        // Init
        content += "\n    public init(\n"
        var initParams: [Swift.String] = []
        for attr in attrs {
            let pName = swiftName(attr.name)
            let pType = resolvePropertyType(elementName: name, attr: attr, structName: typeName)
            let optionalStr = attr.isOptional ? "?" : ""
            let defaultVal = attr.isOptional ? " = nil" : ""
            initParams.append("        \(pName): \(pType)\(optionalStr)\(defaultVal)")
        }
        if isPcData {
            initParams.append("        text: Swift.String? = nil")
        }
        initParams.append("        @FCPXMLBuilder content: @Sendable () -> [FCPXMLElement] = { [] }")
        content += initParams.joined(separator: ",\n")
        content += "\n    ) {\n"
        for attr in attrs {
            let pName = swiftName(attr.name)
            content += "        self.\(pName) = \(pName)\n"
        }
        content += "        self.children = content()\n"
        if isPcData {
            content += "        self.text = text\n"
        }
        content += "    }\n\n"
        
        // xmlString
        content += "    public var xmlString: Swift.String {\n"
        content += "        var s = \"<\(name)\"\n"
        for attr in attrs {
            let pName = swiftName(attr.name)
            let valExpr = xmlValueExpression(elementName: name, attr: attr)
            
            if attr.isOptional {
                content += "        if let v = self.\(pName) { s += \" \(attr.name)=\\\"\\(\(valExpr))\\\"\" }\n"
            } else {
                content += "        do { let v = self.\(pName); s += \" \(attr.name)=\\\"\\(\(valExpr))\\\"\" }\n"
            }
        }
        
        if isPcData {
            content += "        if let text = text {\n"
            content += "            s += \">\\(text)</\(name)>\"\n"
            content += "        } else if children.isEmpty {\n"
            content += "            s += \"/>\"\n"
            content += "        } else {\n"
            content += "            s += \">\"\n"
            content += "            for child in children { s += child.xmlString }\n"
            content += "            s += \"</\(name)>\"\n"
            content += "        }\n"
        } else {
            content += "        if children.isEmpty {\n"
            content += "            s += \"/>\"\n"
            content += "        } else {\n"
            content += "            s += \">\"\n"
            content += "            for child in children { s += child.xmlString }\n"
            content += "            s += \"</\(name)>\"\n"
            content += "        }\n"
        }
        content += "        return s\n"
        content += "    }\n"
        content += "}\n"
        return content
    }
    
    private func hasCustomType(elementName: Swift.String, attr: Attribute) -> Bool {
        return TypeMapping.customType(elementName: elementName, attrName: attr.name, attrType: attr.type, parser: parser) != nil
    }
    
    private func resolvePropertyType(elementName: Swift.String, attr: Attribute, structName: Swift.String) -> Swift.String {
        // Special: fcpxml version
        if structName == "Fcpxml" && attr.name == "version" {
            return "Fcpxml.Version"
        }
        
        // Custom wrapper types
        if let custom = TypeMapping.customType(elementName: elementName, attrName: attr.name, attrType: attr.type, parser: parser) {
            return custom
        }
        
        // DTD choice enums
        if attr.type.hasPrefix("(") {
            return "\(structName).\(swiftTypeName(attr.name))"
        }
        
        return "Swift.String"
    }
    
    private func xmlValueExpression(elementName: Swift.String, attr: Attribute) -> Swift.String {
        // Custom types
        if let custom = TypeMapping.customType(elementName: elementName, attrName: attr.name, attrType: attr.type, parser: parser) {
            switch custom {
            case "FCPTime":
                return "v.xmlValue"
            case "ColorSpace", "Projection", "Stereoscopic", "FieldOrder", "HeroEye", "ResourceID":
                return "v.rawValue"
            default:
                return "v"
            }
        }
        
        // Fcpxml version
        if swiftTypeName(elementName) == "Fcpxml" && attr.name == "version" {
            return "v.rawValue"
        }
        
        // DTD choice enums
        if attr.type.hasPrefix("(") {
            return "v.rawValue"
        }
        
        return "v"
    }
    
    private func generateEnum(for attr: Attribute, in typeName: Swift.String) -> Swift.String {
        let enumName = swiftTypeName(attr.name)
        var content = "    public enum \(enumName): Swift.String, Sendable {\n"
        let values = attr.type.trimmingCharacters(in: CharacterSet(charactersIn: "()"))
            .components(separatedBy: "|")
            .map { $0.trimmingCharacters(in: .whitespaces) }
        
        for val in values {
            let caseName = swiftName(val)
            content += "        case \(caseName) = \"\(val)\"\n"
        }
        content += "    }\n\n"
        return content
    }
}

// MARK: - Main

let arguments = CommandLine.arguments
guard arguments.count >= 2 else {
    print("Usage: swift dtd_parser.swift <path_to_dtd>")
    exit(1)
}

let dtdPath = arguments[1]
let dtdUrl = URL(fileURLWithPath: dtdPath)

do {
    let dtdContent = try String(contentsOf: dtdUrl, encoding: .utf8)
    let parser = DTDParser()
    parser.parse(dtdContent: dtdContent)
    
    let generator = CodeGenerator(parser: parser)
    let code = generator.generate()
    print(code)
} catch {
    print("Error reading DTD: \(error)")
    exit(1)
}
