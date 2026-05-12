// TranspileTest.swift
// Verifies that Info.fcpxml can be round-tripped through the transpiler

import Testing
@testable import FCPXMLKit

@Test func transpileInfoFCPXML() throws {
    let doc = Fcpxml(version: ._1_14) {
        Resources() {
            Format(colorSpace: .rec709, frameDuration: "100/6000s", height: "2160", id: "r1", name: "FFVideoFormat3840x2160p60", width: "3840")
            Asset(audioChannels: "2", audioRate: "44100", audioSources: "1", duration: "1096704/15360s", format: "r3", hasAudio: "1", hasVideo: "1", id: "r2", name: "Test Asset", start: "0s", uid: "DD5302E67340D5789F55F37A4503E78E", videoSources: "1") {
                MediaRep(kind: .originalMedia, sig: "DD5302E67340D5789F55F37A4503E78E", src: "file:///test.mp4")
            }
            Format(colorSpace: .rec709, frameDuration: "100/3000s", height: "1080", id: "r3", name: "FFVideoFormat1080p30", width: "1920")
            Effect(id: "r4", name: "Basic", uid: "~/Titles.localized/Titles/Basic/Basic/Basic.moti")
        }
        Library(location: "file:///test.fcpbundle/") {
            Event(name: "TestEvent", uid: "76CF9711-A16C-4C92-8B3E-6E83D0B5B6EE") {
                Project(modDate: "2026-05-08 21:47:24 +0300", name: "test_project", uid: "A3F9FD11-F577-4B98-9243-96EA7F17D9D4") {
                    Sequence(audioLayout: .stereo, audioRate: ._48k, duration: "1096704/15360s", format: "r1", tcFormat: .NDF, tcStart: "0s") {
                        Spine {
                            AssetClip(audioRole: "dialogue", duration: "1096704/15360s", format: "r3", name: "Test Clip", offset: "0s", ref: "r2", tcFormat: .NDF) {
                                ConformRate(scaleEnabled: ._0, srcFrameRate: ._30)
                                Title(duration: "563200/153600s", lane: "1", name: "Basic", offset: "30300/6000s", ref: "r4", start: "3600s") {
                                    Text {
                                        TextStyle(ref: "ts1")
                                    }
                                    TextStyleDef(id: "ts1") {
                                        TextStyle(alignment: .center, font: "Helvetica", fontColor: "1 1 1 1", fontFace: "Regular", fontSize: "150")
                                    }
                                }
                            }
                        }
                    }
                }
            }
            SmartCollection(match: .all, name: "Projects") {
                MatchClip(rule: .`is`, type: .project)
            }
        }
    }
    
    let xml = doc.xmlString
    
    // Verify key attributes in output
    #expect(xml.contains("version=\"1.14\""))
    #expect(xml.contains("colorSpace=\"1-1-1 (Rec. 709)\""))
    #expect(xml.contains("frameDuration=\"100/6000s\""))
    #expect(xml.contains("id=\"r1\""))
    #expect(xml.contains("ref=\"r2\""))
    #expect(xml.contains("format=\"r3\""))
    #expect(xml.contains("tcFormat=\"NDF\""))
    #expect(xml.contains("audioRate=\"48k\""))
    #expect(xml.contains("duration=\"1096704/15360s\""))
    #expect(xml.contains("offset=\"0s\""))
    #expect(xml.contains("start=\"3600s\""))
    #expect(xml.contains("srcFrameRate=\"30\""))
    #expect(xml.contains("alignment=\"center\""))
    #expect(xml.contains("type=\"project\""))
    #expect(xml.contains("rule=\"is\""))
}

@Test func fcpTimeParsing() {
    let rational: FCPTime = "1001/30000s"
    #expect(rational.numerator == 1001)
    #expect(rational.denominator == 30000)
    #expect(rational.xmlValue == "1001/30000s")
    
    let whole: FCPTime = "5s"
    #expect(whole.numerator == 5)
    #expect(whole.denominator == 1)
    #expect(whole.xmlValue == "5s")
    
    let constructed = FCPTime.rational(100, 3000)
    #expect(constructed.xmlValue == "100/3000s")
    
    let seconds = FCPTime.seconds(10)
    #expect(seconds.xmlValue == "10s")
}

@Test func colorSpaceConstants() {
    #expect(ColorSpace.rec709.rawValue == "1-1-1 (Rec. 709)")
    #expect(ColorSpace.rec2020_PQ.rawValue == "9-18-9 (Rec. 2020 PQ)")
    
    // Custom color space via string literal
    let custom: ColorSpace = "custom-space"
    #expect(custom.rawValue == "custom-space")
}

@Test func resourceIDUsage() {
    let id: ResourceID = "r1"
    #expect(id.rawValue == "r1")
    
    let id2 = ResourceID("r2")
    #expect(id2.rawValue == "r2")
}

@Test func uidHelper() {
    let uid = fcpxmlUID()
    #expect(uid.count == 36) // UUID format: 8-4-4-4-12
    #expect(uid.contains("-"))
}

@Test func dateHelper() {
    let dateStr = fcpxmlDateString()
    #expect(dateStr.contains("-")) // date part
    #expect(dateStr.contains(":")) // time part
}
