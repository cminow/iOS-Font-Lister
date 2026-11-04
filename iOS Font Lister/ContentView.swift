//
//  ContentView.swift
//  iOS Font Lister
//
//  Created by Charlie Minow on 2/15/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            NavigationStack {
                List {
                    Section("System") {
                        ForEach(FontSample.systemSamples, id: \.self) { sample in
                            NavigationLink(value: sample) {
                                Text(sample.displayName)
                                    .font(sample.font(size: 18.0))
                            }
                        }
                    }

                    ForEach(UIFont.familyNames, id: \.self) { familyName in
                        Section {
                            ForEach(UIFont.fontNames(forFamilyName: familyName), id: \.self) { fontName in
                                NavigationLink(value: FontSample.named(fontName)) {
                                    Text(fontName)
                                        .font(.custom(fontName, size: 18.0))
                                }
                            }
                        } header: {
                            Text(familyName)
                        }
                    }

                    
                }
                .navigationTitle("Fonts")
                .navigationDestination(for: FontSample.self) { sample in
                    FontDetailView(sample: sample)
                }
                .clipped()
                .listStyle(.insetGrouped)
            }
            
            Text("NOTE: Simulator results will show macOS fonts installed, too. Best results will be obtained by running on an actual device.")
                .font(.caption)
                .padding([.trailing, .leading], 16)
        }
    }

    let weights: [(name: String, weight: Font.Weight)] = [
        ("Ultralight", .ultraLight), ("Thin", .thin), ("Light", .light),
        ("Regular", .regular), ("Medium", .medium), ("Semibold", .semibold),
        ("Bold", .bold), ("Heavy", .heavy), ("Black", .black)
    ]

    let widths: [(name: String, width: Font.Width)] = [
        ("Compressed", .compressed), ("Condensed", .condensed),
        ("Standard", .standard), ("Expanded", .expanded)
    ]
}

#Preview {
    ContentView()
}
