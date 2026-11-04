//
//  FontDetailView.swift
//  iOS Font Lister
//
//  Created by Charlie Minow on 11/1/26.
//

import SwiftUI

struct FontDetailView: View {
    let sample: FontSample

    private let sampleText: String = "Lorem ipsum dolor sit amet, consectetur adipisicing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum."

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                ForEach([12.0, 18.0, 24.0, 32.0], id: \.self) { size in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(sample.codeSnippet(size: size))
                            .font(.caption.monospaced())
                            .foregroundStyle(.secondary)
                            .textSelection(.enabled)
                        Text(sampleText)
                            .font(sample.font(size: size))
                    }
                }
                Text("ABCDEFGHIJKLMNOPQRSTUVWXYZ\nabcdefghijklmnopqrstuvwxyz\n0123456789 !@#$%&*()")
                    .font(sample.font(size: 18))
            }
            .padding()
        }
        .navigationTitle(sample.displayName)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    FontDetailView(sample: .named("AmericanTypewriter"))
}
