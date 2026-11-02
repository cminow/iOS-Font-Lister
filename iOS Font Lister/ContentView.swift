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
                List(UIFont.familyNames, id: \.self) { familyName in
                    Section {
                        ForEach(UIFont.fontNames(forFamilyName: familyName), id: \.self) { fontName in
                            NavigationLink {
                                FontDetailView(fontName: fontName, familyName: familyName)
                            } label: {
                                Text(fontName)
                                    .font(.custom(fontName, size: 18.0))
                            }
                        }
                    } header: {
                        Text(familyName)
                    }
                }
                .clipped()
                .listStyle(.insetGrouped)
            }
            
            Text("NOTE: Simulator results will show macOS fonts installed, too. Best results will be obtained by running on an actual device.")
                .font(.caption)
                .padding([.trailing, .leading], 16)
        }
    }
}

#Preview {
    ContentView()
}
