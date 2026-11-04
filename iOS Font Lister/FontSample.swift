//
//  FontSample.swift
//  iOS Font Lister
//
//  Created by Charlie Minow on 11/4/26.
//

import SwiftUI

enum FontSample: Hashable {
    case named(String)
    case system(name: String, design: Font.Design, weight: Font.Weight, width: Font.Width)

    var displayName: String {
        switch self {
        case .named(let fontName): fontName
        case .system(let name, _, _, _): name
        }
    }

    func font(size: CGFloat) -> Font {
        switch self {
        case .named(let fontName):
            .custom(fontName, size: size)
        case .system(_, let design, let weight, let width):
            .system(size: size, weight: weight, design: design).width(width)
        }
    }

    /// The SwiftUI code that produces this font, e.g. `.font(.system(size: 18, design: .rounded))`.
    func codeSnippet(size: CGFloat) -> String {
        let sizeText = size.formatted()
        switch self {
        case .named(let fontName):
            return ".font(.custom(\"\(fontName)\", size: \(sizeText)))"
        case .system(_, let design, let weight, let width):
            // Leave out arguments that are already the defaults.
            var arguments = ["size: \(sizeText)"]
            if weight != .regular {
                arguments.append("weight: .\(Self.name(of: weight))")
            }
            if design != .default {
                arguments.append("design: .\(Self.name(of: design))")
            }
            var font = ".system(\(arguments.joined(separator: ", ")))"
            if width != .standard {
                font += ".width(.\(Self.name(of: width)))"
            }
            return ".font(\(font))"
        }
    }

    private static func name(of design: Font.Design) -> String {
        switch design {
        case .serif: "serif"
        case .rounded: "rounded"
        case .monospaced: "monospaced"
        default: "default"
        }
    }

    private static func name(of weight: Font.Weight) -> String {
        switch weight {
        case .ultraLight: "ultraLight"
        case .thin: "thin"
        case .light: "light"
        case .medium: "medium"
        case .semibold: "semibold"
        case .bold: "bold"
        case .heavy: "heavy"
        case .black: "black"
        default: "regular"
        }
    }

    private static func name(of width: Font.Width) -> String {
        switch width {
        case .compressed: "compressed"
        case .condensed: "condensed"
        case .expanded: "expanded"
        default: "standard"
        }
    }
}

extension FontSample {
    static let systemSamples: [FontSample] = [
        .system(name: "SF Pro", design: .default, weight: .regular, width: .standard),
        .system(name: "SF Pro Rounded", design: .rounded, weight: .regular, width: .standard),
        .system(name: "New York", design: .serif, weight: .regular, width: .standard),
        .system(name: "SF Mono", design: .monospaced, weight: .regular, width: .standard),
        .system(name: "SF Pro Condensed", design: .default, weight: .regular, width: .condensed),
        .system(name: "SF Pro Expanded", design: .default, weight: .regular, width: .expanded),
    ]
}
