//
//  SettingsRow.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI

struct SettingsRow: View {

    let title: String
    let value: String

    var body: some View {

        HStack {

            Text(title)

            Spacer()

            Text(value)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {

    SettingsRow(
        title: "Version",
        value: "1.0"
    )
    .padding()
}