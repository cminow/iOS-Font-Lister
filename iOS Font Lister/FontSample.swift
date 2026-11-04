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
