import SwiftUI
import SwiftData

struct DevotionDetailView: View {

    @Environment(\.modelContext)
    private var modelContext

    @Bindable var devotion: Devotion

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 24) {

                // MARK: Category

                Label(
                    devotion.category.rawValue,
                    systemImage: devotion.category.iconName
                )
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(GraceTheme.sage)

                // MARK: Title

                Text(devotion.title)
                    .font(.largeTitle.bold())
                    .foregroundStyle(GraceTheme.primaryText)

                // MARK: Scripture

                VStack(alignment: .leading, spacing: 10) {

                    Text(devotion.scriptureReference)
                        .font(.headline)
                        .foregroundStyle(GraceTheme.softBlue)

                    if !devotion.scriptureText.isEmpty {

                        Text("“\(devotion.scriptureText)”")
                            .font(.title3)
                            .italic()
                            .foregroundStyle(GraceTheme.primaryText)
                    }
                }
                .graceCard()

                // MARK: Reflection

                VStack(alignment: .leading, spacing: 12) {

                    GraceSectionTitle(
                        title: "Reflection",
                        icon: "sparkles"
                    )

                    Text(devotion.reflectionText)
                        .font(.body)
                        .lineSpacing(6)
                        .foregroundStyle(GraceTheme.primaryText)
                }
                .graceCard()

                // MARK: Author

                HStack {

                    Image(systemName: "person.crop.circle")

                    Text(devotion.author)
                        .foregroundStyle(.secondary)

                    Spacer()
                }

                // MARK: Actions

                VStack(spacing: 14) {

                    Button {

                        devotion.isFavorite.toggle()
                        saveChanges()

                    } label: {

                        Label(
                            devotion.isFavorite
                            ? "Remove Favorite"
                            : "Add to Favorites",
                            systemImage: devotion.isFavorite
                            ? "heart.fill"
                            : "heart"
                        )
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(GracePrimaryButtonStyle())

                    Button {

                        devotion.isCompleted.toggle()
                        devotion.lastReadDate = .now
                        saveChanges()

                    } label: {

                        Label(
                            devotion.isCompleted
                            ? "Completed"
                            : "Mark as Completed",
                            systemImage: devotion.isCompleted
                            ? "checkmark.circle.fill"
                            : "checkmark.circle"
                        )
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(GracePrimaryButtonStyle())
                }
            }
            .padding(GraceTheme.screenPadding)
        }
        .background(
            GraceTheme.peacefulGradient
                .ignoresSafeArea()
        )
        .navigationTitle("Devotion")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: Save

    private func saveChanges() {

        do {
            try modelContext.save()
        } catch {
            print(error.localizedDescription)
        }
    }
}

#Preview {

    NavigationStack {

        DevotionDetailView(
            devotion: Devotion.sampleData.first!
        )
    }
}
