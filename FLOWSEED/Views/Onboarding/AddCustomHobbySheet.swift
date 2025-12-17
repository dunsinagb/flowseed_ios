import SwiftUI

struct AddCustomHobbySheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var customHobbies: [(name: String, category: HobbyCategory, icon: String, why: String)]

    @State private var hobbyName = ""
    @State private var selectedCategory: HobbyCategory = .creative
    @State private var selectedIcon = "star.fill"
    @State private var whyText = ""
    @State private var showIconPicker = false

    let commonIcons = [
        "star.fill", "heart.fill", "pencil", "paintbrush.fill", "music.note",
        "book.fill", "figure.walk", "leaf.fill", "sparkles", "flame.fill",
        "moon.stars.fill", "sun.max.fill", "camera.fill", "mic.fill",
        "gamecontroller.fill", "guitar", "pianokeys", "paintpalette.fill",
        "scissors", "hammer.fill", "wrench.fill", "chart.line.uptrend.xyaxis",
        "brain.head.profile", "eye.fill", "hand.raised.fill", "hands.sparkles.fill"
    ]

    var isValid: Bool {
        !hobbyName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationView {
            Form {
                Section {
                    TextField("Hobby name", text: $hobbyName)
                        .font(FlowseedTypography.body())

                    Picker("Category", selection: $selectedCategory) {
                        ForEach(HobbyCategory.allCases, id: \.self) { category in
                            HStack {
                                Text(category.emoji)
                                Text(category.rawValue)
                            }
                            .tag(category)
                        }
                    }
                } header: {
                    Text("Hobby Details")
                        .font(FlowseedTypography.caption())
                }

                Section {
                    Button {
                        showIconPicker.toggle()
                    } label: {
                        HStack {
                            Text("Icon")
                                .foregroundColor(.neutralGray900)
                            Spacer()
                            Image(systemName: selectedIcon)
                                .foregroundColor(.flowseedPrimary)
                                .font(.system(size: 24))
                        }
                    }

                    if showIconPicker {
                        LazyVGrid(columns: [GridItem(.adaptive(minimum: 44))], spacing: FlowseedSpacing.spacingS) {
                            ForEach(commonIcons, id: \.self) { icon in
                                Button {
                                    selectedIcon = icon
                                    showIconPicker = false
                                } label: {
                                    Image(systemName: icon)
                                        .font(.system(size: 24))
                                        .foregroundColor(selectedIcon == icon ? .flowseedPrimary : .neutralGray600)
                                        .frame(width: 44, height: 44)
                                        .background(selectedIcon == icon ? Color.flowseedPrimary.opacity(0.1) : Color.clear)
                                        .cornerRadius(FlowseedRadius.medium)
                                }
                            }
                        }
                    }
                } header: {
                    Text("Appearance")
                        .font(FlowseedTypography.caption())
                }

                Section {
                    TextField("Why this hobby? (optional)", text: $whyText, axis: .vertical)
                        .lineLimit(2...4)
                        .font(FlowseedTypography.body())
                } header: {
                    Text("Personal Reflection")
                        .font(FlowseedTypography.caption())
                } footer: {
                    Text("Share why this hobby matters to you")
                        .font(FlowseedTypography.caption())
                        .foregroundColor(.neutralGray600)
                }
            }
            .navigationTitle("Add Custom Hobby")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        let trimmedName = hobbyName.trimmingCharacters(in: .whitespaces)
                        let trimmedWhy = whyText.trimmingCharacters(in: .whitespaces)
                        customHobbies.append((
                            name: trimmedName,
                            category: selectedCategory,
                            icon: selectedIcon,
                            why: trimmedWhy.isEmpty ? "" : trimmedWhy
                        ))
                        dismiss()
                    }
                    .disabled(!isValid)
                }
            }
        }
    }
}
