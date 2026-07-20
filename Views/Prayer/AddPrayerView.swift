//
//  AddPrayerView.swift
//  GraceConnectDaily
//
//  Created by Amalia on 2026-07-20.
//


import SwiftUI
import SwiftData

// MARK: - Add Prayer View

/// Allows the user to create a new prayer request.
struct AddPrayerView: View {

    @Environment(\.dismiss)
    private var dismiss

    @Environment(\.modelContext)
    private var modelContext

    @StateObject
    private var viewModel = PrayerViewModel()

    @State private var title = ""
    @State private var notes = ""
    @State private var prayerDate = Date()
    @State private var isImportant = false

    var body: some View {

        NavigationStack {

            Form {

                Section("Prayer") {

                    TextField("Prayer title", text: $title)

                    DatePicker(
                        "Prayer Date",
                        selection: $prayerDate,
                        displayedComponents: .date
                    )

                    Toggle(
                        "Important Prayer",
                        isOn: $isImportant
                    )
                }

                Section("Details") {

                    TextEditor(text: $notes)
                        .frame(minHeight: 180)
                }
            }
            .navigationTitle("New Prayer")
            .navigationBarTitleDisplayMode(.inline)

            .toolbar {

                ToolbarItem(placement: .topBarLeading) {

                    Button("Cancel") {

                        dismiss()

                    }

                }

                ToolbarItem(placement: .topBarTrailing) {

                    Button("Save") {

                        viewModel.addPrayer(
                            title: title,
                            notes: notes,
                            prayerDate: prayerDate,
                            important: isImportant,
                            context: modelContext
                        )

                        dismiss()

                    }
                    .disabled(
                        !viewModel.isValid(
                            title: title,
                            notes: notes
                        )
                    )

                }

            }

        }

    }

}

#Preview {

    AddPrayerView()

}