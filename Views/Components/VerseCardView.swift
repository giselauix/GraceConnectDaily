import SwiftUI

struct VerseCardView: View {

    let title: String
    let verse: String
    let reference: String

    init(
        title: String = "Today's Devotion",
        verse: String,
        reference: String
    ) {
        self.title = title
        self.verse = verse
        self.reference = reference
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            GraceSectionTitle(
                title: title,
                icon: "book.closed"
            )

            Text("“\(verse)”")
                .font(.title3)
                .foregroundStyle(GraceTheme.primaryText)
                .fixedSize(
                    horizontal: false,
                    vertical: true
                )

            Text(reference)
                .font(.headline)
                .foregroundStyle(GraceTheme.sage)
        }
        .graceCard()
    }
}

#Preview {
    VerseCardView(
        title: "Today's Devotion",
        verse: "For we walk by faith, not by sight.",
        reference: "2 Corinthians 5:7"
    )
    .padding()
    .background(GraceTheme.peacefulGradient)
}
