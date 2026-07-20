import SwiftUI

// MARK: - Prayer Card View

/// Displays one prayer request inside the Prayer Journal.
struct PrayerCardView: View {

    let prayer: PrayerRequest
    let onToggleAnswered: () -> Void
    let onDelete: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {

            HStack(alignment: .top) {
                statusBadge

                Spacer()

                if prayer.isImportant {
                    Label("Important", systemImage: "star.fill")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundStyle(.orange)
                }
            }

            Text(prayer.title)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundStyle(prayer.isAnswered ? .secondary : .primary)
                .strikethrough(prayer.isAnswered)

            Text(prayer.notesPreview)
                .font(.body)
                .foregroundStyle(.secondary)
                .lineLimit(3)

            Label {
                Text(
                    prayer.prayerDate,
                    format: .dateTime.month().day().year()
                )
            } icon: {
                Image(systemName: "calendar")
            }
            .font(.caption)
            .foregroundStyle(.secondary)

            Divider()

            HStack {
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                        onToggleAnswered()
                    }
                } label: {
                    Label(
                        prayer.isAnswered ? "Mark Active" : "Mark Answered",
                        systemImage: toggleIcon
                    )
                }
                .buttonStyle(.bordered)
                .tint(prayer.isAnswered ? .blue : .green)

                Spacer()

                Button(role: .destructive) {
                    onDelete()
                } label: {
                    Image(systemName: "trash")
                        .frame(width: 32, height: 32)
                }
                .buttonStyle(.bordered)
                .accessibilityLabel("Delete \(prayer.title)")
            }
        }
        .padding()
        .background(cardBackground)
        .opacity(prayer.isAnswered ? 0.78 : 1)
        .animation(.easeInOut, value: prayer.isAnswered)
    }

    // MARK: - Computed Values

    private var toggleIcon: String {
        prayer.isAnswered
            ? "arrow.uturn.backward.circle"
            : "checkmark.circle"
    }

    private var statusColor: Color {
        prayer.isAnswered ? .green : .blue
    }

    // MARK: - Status Badge

    private var statusBadge: some View {
        Label(
            prayer.status.rawValue,
            systemImage: prayer.status.iconName
        )
        .font(.caption)
        .fontWeight(.semibold)
        .foregroundStyle(statusColor)
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background {
            Capsule()
                .fill(statusColor.opacity(0.12))
        }
    }

    // MARK: - Card Background

    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(Color(.secondarySystemBackground))
            .shadow(
                color: .black.opacity(0.07),
                radius: 7,
                x: 0,
                y: 3
            )
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 16) {
            PrayerCardView(
                prayer: PrayerRequest.sampleData[0],
                onToggleAnswered: {},
                onDelete: {}
            )

            PrayerCardView(
                prayer: PrayerRequest.sampleData[2],
                onToggleAnswered: {},
                onDelete: {}
            )
        }
        .padding()
    }
}
