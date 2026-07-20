//
//  PersistenceController.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import Foundation
import SwiftData

// MARK: - Persistence Controller

/// Creates and manages the SwiftData container used by GraceConnect Daily.
///
/// The container includes every persistent model in the application.
/// This central configuration keeps SwiftData setup separate from the UI.
@MainActor
final class PersistenceController {

    // MARK: Shared Production Container

    /// Shared controller used by the running application.
    static let shared = PersistenceController()

    /// SwiftData container that stores devotions and prayer requests.
    let container: ModelContainer

    // MARK: Initialization

    /// Creates the SwiftData schema and persistent storage configuration.
    ///
    /// - Parameter inMemory: When true, data is stored temporarily.
    ///   This is useful for previews and tests.
    init(inMemory: Bool = false) {
        let schema = Schema([
            Devotion.self,
            PrayerRequest.self
        ])

        let configuration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: inMemory
        )

        do {
            container = try ModelContainer(
                for: schema,
                configurations: [configuration]
            )

            try insertStarterContentIfNeeded()
        } catch {
            fatalError(
                "Unable to create SwiftData container: \(error.localizedDescription)"
            )
        }
    }

    // MARK: Starter Content

    /// Inserts sample devotions the first time the app launches.
    ///
    /// The method checks the current devotion count before inserting
    /// content so duplicate records are not created on future launches.
    private func insertStarterContentIfNeeded() throws {
        let context = container.mainContext

        var descriptor = FetchDescriptor<Devotion>()
        descriptor.fetchLimit = 1

        let existingDevotions = try context.fetch(descriptor)

        guard existingDevotions.isEmpty else {
            return
        }

        for devotion in Devotion.sampleData {
            context.insert(devotion)
        }

        if context.hasChanges {
            try context.save()
        }
    }
}

// MARK: - Preview Support

extension PersistenceController {

    /// In-memory SwiftData controller for Xcode previews and tests.
    ///
    /// Changes made with this controller disappear when the preview ends.
    static var preview: PersistenceController {
        let controller = PersistenceController(inMemory: true)
        let context = controller.container.mainContext

        for prayer in PrayerRequest.sampleData {
            context.insert(prayer)
        }

        if context.hasChanges {
            try? context.save()
        }

        return controller
    }
}