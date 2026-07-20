//
//  SettingsView.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI

struct SettingsView: View {

    @AppStorage("dailyReminders")
    private var dailyReminders = true

    @AppStorage("prayerReminders")
    private var prayerReminders = true

    @AppStorage("darkMode")
    private var darkMode = false

    var body: some View {

        NavigationStack {

            List {

                // MARK: Profile

                Section {

                    HStack(spacing: 16) {

                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 50))
                            .foregroundStyle(GraceTheme.softBlue)

                        VStack(alignment: .leading) {

                            Text("Gisela")
                                .font(.headline)

                            Text("GraceConnect Daily")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }

                } header: {

                    Text("Profile")
                }

                // MARK: Appearance

                Section {

                    Toggle(
                        "Dark Mode",
                        isOn: $darkMode
                    )

                } header: {

                    Text("Appearance")
                }

                // MARK: Notifications

                Section {

                    Toggle(
                        "Daily Devotion Reminder",
                        isOn: $dailyReminders
                    )

                    Toggle(
                        "Prayer Reminder",
                        isOn: $prayerReminders
                    )

                } header: {

                    Text("Notifications")
                }

                // MARK: About

                Section {

                    SettingsRow(
                        title: "Version",
                        value: "1.0"
                    )

                    SettingsRow(
                        title: "Framework",
                        value: "SwiftUI"
                    )

                    SettingsRow(
                        title: "Persistence",
                        value: "SwiftData"
                    )

                    SettingsRow(
                        title: "Architecture",
                        value: "MVVM"
                    )

                } header: {

                    Text("About")
                }

                // MARK: Scripture

                Section {

                    Text("""
                    "Your word is a lamp to my feet
                    and a light to my path."

                    Psalm 119:105
                    """)
                    .italic()

                } header: {

                    Text("Today's Encouragement")
                }

            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}