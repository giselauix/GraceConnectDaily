//
//  PrayerStatus.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import Foundation
import SwiftData

// MARK: - Prayer Status

/// Represents the current status of a prayer request.
enum PrayerStatus: String, CaseIterable, Codable, Identifiable {
    case active = "Active"
    case answered = "Answered"

    var id: String {
        rawValue
    }

    /// SF Symbol used when displaying the prayer status.
    var iconName: String {
        switch self {
        case .active:
            return "hands.sparkles.fill"

        case .answered:
            return "checkmark.circle.fill"
        }
    }
}

// MARK: - Prayer Request Model

/// A persistent prayer request stored with SwiftData.
///
/// Users will be able to create, edit, delete, and mark prayers
/// as answered. SwiftData keeps this information after the app closes.
@Model
final class PrayerRequest {

    /// Unique identifier for the prayer request.
    @Attribute(.unique)
    var id: UUID

    /// Short title shown in the prayer list.
    var title: String

    /// Full prayer request or personal notes.
    var notes: String

    /// Date when the prayer request was created.
    var createdDate: Date

    /// Optional target or reminder date selected by the user.
    var prayerDate: Date

    /// Raw value used to store the prayer status.
    var statusRawValue: String

    /// Optional date when the prayer was marked as answered.
    var answeredDate: Date?

    /// Indicates whether this prayer should appear as high priority.
    var isImportant: Bool

    /// Creates a new prayer request.
    init(
        id: UUID = UUID(),
        title: String,
        notes: String = "",
        createdDate: Date = .now,
        prayerDate: Date = .now,
        status: PrayerStatus = .active,
        answeredDate: Date? = nil,
        isImportant: Bool = false
    ) {
        self.id = id
        self.title = title
        self.notes = notes
        self.createdDate = createdDate
        self.prayerDate = prayerDate
        self.statusRawValue = status.rawValue
        self.answeredDate = answeredDate
        self.isImportant = isImportant
    }

    // MARK: - Computed Properties

    /// Converts the stored status string into a PrayerStatus value.
    var status: PrayerStatus {
        get {
            PrayerStatus(rawValue: statusRawValue) ?? .active
        }
        set {
            statusRawValue = newValue.rawValue
        }
    }

    /// Returns true when the prayer has been marked as answered.
    var isAnswered: Bool {
        status == .answered
    }

    /// Provides a short notes preview for prayer cards.
    var notesPreview: String {
        guard !notes.isEmpty else {
            return "No additional notes."
        }

        guard notes.count > 100 else {
            return notes
        }

        let endIndex = notes.index(
            notes.startIndex,
            offsetBy: 100
        )

        return String(notes[..<endIndex]) + "..."
    }

    // MARK: - Status Actions

    /// Marks the prayer as answered and records the current date.
    func markAsAnswered() {
        status = .answered
        answeredDate = .now
    }

    /// Changes an answered prayer back to active.
    func markAsActive() {
        status = .active
        answeredDate = nil
    }

    /// Toggles between active and answered status.
    func toggleAnsweredStatus() {
        if isAnswered {
            markAsActive()
        } else {
            markAsAnswered()
        }
    }
}

// MARK: - Sample Content

extension PrayerRequest {

    /// Development data used in previews and demonstrations.
    static var sampleData: [PrayerRequest] {
        [
            PrayerRequest(
                title: "Healing for my family",
                notes: """
                Pray for strength, healing, peace, and wisdom for every member \
                of my family during this season.
                """,
                prayerDate: .now,
                status: .active,
                isImportant: true
            ),

            PrayerRequest(
                title: "Guidance for my studies",
                notes: """
                Ask God for focus, understanding, discipline, and confidence \
                as I complete my Mobile and Web Development program.
                """,
                prayerDate: .now,
                status: .active
            ),

            PrayerRequest(
                title: "Answered employment prayer",
                notes: """
                Thank God for opening a new opportunity and providing during \
                a difficult financial season.
                """,
                prayerDate: .now,
                status: .answered,
                answeredDate: .now
            )
        ]
    }
}