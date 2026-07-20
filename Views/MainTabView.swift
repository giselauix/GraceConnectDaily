//
//  MainTabView.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//

import SwiftUI
import SwiftData

struct MainTabView: View {

    var body: some View {
        TabView {

            DashboardView()
                .tabItem {
                    Label(
                        "Home",
                        systemImage: "house.fill"
                    )
                }

            PrayerListView()
                .tabItem {
                    Label(
                        "Prayer",
                        systemImage: "hands.sparkles.fill"
                    )
                }

            DevotionListView()
                .tabItem {
                    Label(
                        "Devotions",
                        systemImage: "book.fill"
                    )
                }

            SettingsView()
                .tabItem {
                    Label(
                        "Settings",
                        systemImage: "gearshape.fill"
                    )
                }
        }
    }
}

#Preview {
    MainTabView()
        .modelContainer(
            PersistenceController.preview.container
        )
}
