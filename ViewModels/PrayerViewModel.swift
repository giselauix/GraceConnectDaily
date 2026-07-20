//
//  PrayerViewModel.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//

import Foundation
import SwiftData
import Combine

// MARK: - Prayer View Model

@MainActor
final class PrayerViewModel: ObservableObject {

    // MARK: Published Properties

    @Published var searchText = ""

    @Published var selectedStatus: PrayerStatus? = nil

    @Published var showingAddPrayer = false

    @Published var showingDeleteConfirmation = false

    @Published var prayerToDelete: PrayerRequest?

    // MARK: Computed Filtering

    func filteredPrayers(from prayers: [PrayerRequest]) -> [PrayerRequest] {

        var results = prayers

        // Filter by status

        if let selectedStatus {

            results = results.filter {
                $0.status == selectedStatus
            }

        }

        // Search

        if !searchText.isEmpty {

            results = results.filter {

                $0.title.localizedCaseInsensitiveContains(searchText)

                ||

                $0.notes.localizedCaseInsensitiveContains(searchText)

            }

        }

        // Sort newest first

        results.sort {

            $0.createdDate > $1.createdDate

        }

        return results

    }

    // MARK: CRUD

    func addPrayer(

        title: String,

        notes: String,

        prayerDate: Date,

        important: Bool,

        context: ModelContext

    ) {

        let prayer = PrayerRequest(

            title: title,

            notes: notes,

            prayerDate: prayerDate,

            isImportant: important

        )

        context.insert(prayer)

        save(context)

    }

    func deletePrayer(

        _ prayer: PrayerRequest,

        context: ModelContext

    ) {

        context.delete(prayer)

        save(context)

    }

    func toggleAnswered(

        _ prayer: PrayerRequest,

        context: ModelContext

    ) {

        prayer.toggleAnsweredStatus()

        save(context)

    }

    func updatePrayer(

        _ prayer: PrayerRequest,

        title: String,

        notes: String,

        prayerDate: Date,

        important: Bool,

        context: ModelContext

    ) {

        prayer.title = title

        prayer.notes = notes

        prayer.prayerDate = prayerDate

        prayer.isImportant = important

        save(context)

    }

    // MARK: Statistics

    func activeCount(from prayers: [PrayerRequest]) -> Int {

        prayers.filter {

            !$0.isAnswered

        }.count

    }

    func answeredCount(from prayers: [PrayerRequest]) -> Int {

        prayers.filter {

            $0.isAnswered

        }.count

    }

    func importantCount(from prayers: [PrayerRequest]) -> Int {

        prayers.filter {

            $0.isImportant

        }.count

    }

    // MARK: Validation

    func isValid(

        title: String,

        notes: String

    ) -> Bool {

        !title.trimmingCharacters(in: .whitespaces).isEmpty

        &&

        !notes.trimmingCharacters(in: .whitespaces).isEmpty

    }

    // MARK: Save

    private func save(_ context: ModelContext) {

        do {

            try context.save()

        }

        catch {

            print("SwiftData Save Error:")

            print(error.localizedDescription)

        }

    }

}
