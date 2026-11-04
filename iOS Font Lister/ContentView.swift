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
                        Text("SF Pro").font(.system(size: 18))
                        Text("SF Pro Rounded").font(.system(size: 18, design: .rounded))
                        Text("New York").font(.system(size: 18, design: .serif))
                        Text("SF Mono").font(.system(size: 18, design: .monospaced))
                    }
                    ForEach(UIFont.familyNames, id: \.self) { familyName in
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
