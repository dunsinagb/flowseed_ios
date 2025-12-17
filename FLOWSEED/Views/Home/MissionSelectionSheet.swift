import SwiftUI
import SwiftData

struct MissionSelectionSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    let user: User
    let missionOptions: (core: Mission, gentle: Mission, challenge: Mission)
    @Binding var selectedMission: Mission?

    var body: some View {
        NavigationView {
            ZStack {
                // Background gradient
                if let seed = user.seed {
                    FlowseedGradients.gradient(for: seed.color)
                        .ignoresSafeArea()
                } else {
                    FlowseedGradients.mintBloom
                        .ignoresSafeArea()
                }

                VStack(spacing: FlowseedSpacing.spacingL) {
                    VStack(spacing: FlowseedSpacing.spacingXS) {
                        Text("Today's Missions")
                            .font(FlowseedTypography.title1())
                            .foregroundColor(.neutralGray900)

                        Text("Choose the one that feels right")
                            .font(FlowseedTypography.body())
                            .foregroundColor(.neutralGray600)
                    }
                    .padding(.top, FlowseedSpacing.spacingL)

                    VStack(spacing: FlowseedSpacing.spacingM) {
                        MissionOptionCard(
                            mission: missionOptions.core,
                            onSelect: {
                                selectMission(missionOptions.core)
                            }
                        )

                        MissionOptionCard(
                            mission: missionOptions.gentle,
                            onSelect: {
                                selectMission(missionOptions.gentle)
                            }
                        )

                        MissionOptionCard(
                            mission: missionOptions.challenge,
                            onSelect: {
                                selectMission(missionOptions.challenge)
                            }
                        )
                    }
                    .padding(.horizontal, FlowseedSpacing.spacingL)

                    Spacer()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Maybe Later") {
                        dismiss()
                    }
                }
            }
        }
    }

    private func selectMission(_ mission: Mission) {
        user.missions.append(mission)
        modelContext.insert(mission)
        try? modelContext.save()

        selectedMission = mission
        dismiss()
    }
}

struct MissionOptionCard: View {
    let mission: Mission
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            VStack(alignment: .leading, spacing: FlowseedSpacing.spacingS) {
                HStack {
                    Text(mission.type.emoji)
                        .font(.system(size: 28))

                    VStack(alignment: .leading, spacing: 2) {
                        Text(mission.type.rawValue)
                            .font(FlowseedTypography.caption())
                            .foregroundColor(.neutralGray600)

                        Text(mission.hobbyName)
                            .font(FlowseedTypography.bodyMedium())
                            .foregroundColor(.neutralGray900)
                    }

                    Spacer()

                    Text("\(mission.durationMinutes) min")
                        .font(FlowseedTypography.callout())
                        .foregroundColor(.neutralGray600)
                        .padding(.horizontal, FlowseedSpacing.spacingXS)
                        .padding(.vertical, 4)
                        .background(Color.neutralGray100)
                        .cornerRadius(FlowseedRadius.medium)
                }

                Text(mission.missionDescription)
                    .font(FlowseedTypography.body())
                    .foregroundColor(.neutralGray800)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Divider()

                HStack {
                    Image(systemName: "arrow.right")
                        .foregroundColor(.flowseedPrimary)
                        .font(.system(size: 16, weight: .medium))

                    Text("Start This Mission")
                        .font(FlowseedTypography.bodyMedium())
                        .foregroundColor(.flowseedPrimary)

                    Spacer()
                }
            }
            .padding(FlowseedSpacing.spacingM)
            .background(Color.white.opacity(0.9))
            .cornerRadius(FlowseedRadius.xl)
            .flowseedShadow(.floating)
        }
    }
}
