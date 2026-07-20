import Foundation
import SwiftData

// MARK: - Devotion Category

/// Categories used to organize and filter devotional content.
enum DevotionCategory: String, CaseIterable, Codable, Identifiable {
    case faith = "Faith"
    case hope = "Hope"
    case love = "Love"
    case prayer = "Prayer"
    case encouragement = "Encouragement"

    var id: String {
        rawValue
    }

    /// SF Symbol associated with each devotion category.
    var iconName: String {
        switch self {
        case .faith:
            return "cross.fill"
        case .hope:
            return "sun.max.fill"
        case .love:
            return "heart.fill"
        case .prayer:
            return "hands.sparkles.fill"
        case .encouragement:
            return "sparkles"
        }
    }
}

// MARK: - Devotion Model

/// A persistent devotional entry displayed throughout GraceConnect Daily.
///
/// SwiftData stores favorite status, completion status, and reading dates
/// so the information remains available after the app closes.
@Model
final class Devotion {
    /// Unique identifier for the devotion.
    @Attribute(.unique)
    var id: UUID

    /// Main devotion title.
    var title: String

    /// Bible verse reference associated with the devotion.
    var scriptureReference: String

    /// Optional Bible verse text.
    var scriptureText: String

    /// Full devotional reflection.
    var reflectionText: String

    /// Raw category value stored by SwiftData.
    var categoryRawValue: String

    /// Author or source of the devotion.
    var author: String

    /// Date on which the devotion should be featured.
    var publicationDate: Date

    /// Optional local image asset name.
    var imageName: String?

    /// Indicates whether the user saved this devotion as a favorite.
    var isFavorite: Bool

    /// Indicates whether the user completed this devotion.
    var isCompleted: Bool

    /// Date when the devotion was last opened.
    var lastReadDate: Date?

    /// Creates a new devotion.
    init(
        id: UUID = UUID(),
        title: String,
        scriptureReference: String,
        scriptureText: String = "",
        reflectionText: String,
        category: DevotionCategory,
        author: String = "GraceConnect Daily",
        publicationDate: Date = .now,
        imageName: String? = nil,
        isFavorite: Bool = false,
        isCompleted: Bool = false,
        lastReadDate: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.scriptureReference = scriptureReference
        self.scriptureText = scriptureText
        self.reflectionText = reflectionText
        self.categoryRawValue = category.rawValue
        self.author = author
        self.publicationDate = publicationDate
        self.imageName = imageName
        self.isFavorite = isFavorite
        self.isCompleted = isCompleted
        self.lastReadDate = lastReadDate
    }

    // MARK: - Computed Properties

    /// Converts the stored category string into a typed category.
    var category: DevotionCategory {
        get {
            DevotionCategory(rawValue: categoryRawValue) ?? .encouragement
        }
        set {
            categoryRawValue = newValue.rawValue
        }
    }

    /// Returns a short preview suitable for cards and lists.
    var reflectionPreview: String {
        guard reflectionText.count > 120 else {
            return reflectionText
        }

        let endIndex = reflectionText.index(
            reflectionText.startIndex,
            offsetBy: 120
        )

        return String(reflectionText[..<endIndex]) + "..."
    }
}

// MARK: - Sample Content

extension Devotion {
    /// Starter content used during development and demonstrations.
    static var sampleData: [Devotion] {
        [
            Devotion(
                title: "Walking by Faith",
                scriptureReference: "2 Corinthians 5:7",
                scriptureText: "For we walk by faith, not by sight.",
                reflectionText: """
                Trust God even when you cannot see the entire path ahead. \
                Faith grows when you continue moving forward with confidence \
                in His promises and presence.
                """,
                category: .faith
            ),

            Devotion(
                title: "Hope in Every Season",
                scriptureReference: "Romans 15:13",
                scriptureText: """
                May the God of hope fill you with all joy and peace as you trust in him.
                """,
                reflectionText: """
                Difficult seasons do not cancel God's promises. Hope allows us \
                to look beyond the present moment and trust that God is still working.
                """,
                category: .hope
            ),

            Devotion(
                title: "Love One Another",
                scriptureReference: "John 13:34",
                scriptureText: "Love one another. As I have loved you, so you must love one another.",
                reflectionText: """
                Christian love is demonstrated through patience, forgiveness, \
                kindness, and service. Every act of sincere love reflects God's character.
                """,
                category: .love
            ),

            Devotion(
                title: "Bring Everything to God",
                scriptureReference: "Philippians 4:6",
                scriptureText: """
                In every situation, by prayer and petition, with thanksgiving, \
                present your requests to God.
                """,
                reflectionText: """
                Prayer gives us a place to release worry and receive peace. \
                God invites us to bring every concern to Him honestly and consistently.
                """,
                category: .prayer
            ),

            Devotion(
                title: "Be Strong and Courageous",
                scriptureReference: "Joshua 1:9",
                scriptureText: """
                Be strong and courageous. Do not be afraid; do not be discouraged, \
                for the Lord your God will be with you wherever you go.
                """,
                reflectionText: """
                Courage does not mean that fear is absent. It means choosing to \
                move forward because you trust that God is present with you.
                """,
                category: .encouragement
            )
        ]
    }
}
