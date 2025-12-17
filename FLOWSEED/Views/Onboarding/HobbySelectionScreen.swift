import SwiftUI

struct HobbySelectionScreen: View {
    @Bindable var viewModel: OnboardingViewModel
    @State private var showAddCustomHobby = false

    var body: some View {
        VStack(spacing: FlowseedSpacing.spacingL) {
            VStack(spacing: FlowseedSpacing.spacingS) {
                Text("Choose your hobbies")
                    .font(FlowseedTypography.title1())
                    .foregroundColor(.neutralGray900)

                Text("Select 2-5 activities you want to grow")
                    .font(FlowseedTypography.callout())
                    .foregroundColor(.neutralGray600)
            }
            .padding(.top, FlowseedSpacing.spacing2XL)

            ScrollView {
                VStack(alignment: .leading, spacing: FlowseedSpacing.spacingM) {
                    // Add custom hobby button
                    Button {
                        showAddCustomHobby = true
                    } label: {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 20))
                                .foregroundColor(.flowseedPrimary)

                            Text("Add Your Own Hobby")
                                .font(FlowseedTypography.bodyMedium())
                                .foregroundColor(.flowseedPrimary)

                            Spacer()
                        }
                        .padding(FlowseedSpacing.spacingS)
                        .background(Color.flowseedPrimary.opacity(0.1))
                        .cornerRadius(FlowseedRadius.large)
                    }
                    .padding(.horizontal, FlowseedSpacing.spacingL)

                    // Custom hobbies section
                    if !viewModel.customHobbies.isEmpty {
                        VStack(alignment: .leading, spacing: FlowseedSpacing.spacingXS) {
                            HStack(spacing: FlowseedSpacing.spacing2XS) {
                                Text("✨")
                                    .font(.system(size: 18))
                                Text("Your Custom Hobbies")
                                    .font(FlowseedTypography.title3())
                                    .foregroundColor(.neutralGray800)
                            }
                            .padding(.horizontal, FlowseedSpacing.spacingL)
                            .padding(.bottom, FlowseedSpacing.spacing2XS)

                            FlowLayout(spacing: FlowseedSpacing.spacing2XS) {
                                ForEach(viewModel.customHobbies, id: \.name) { hobby in
                                    SelectableChip(
                                        title: hobby.name,
                                        icon: hobby.icon,
                                        isSelected: viewModel.isHobbySelected(hobby.name)
                                    ) {
                                        viewModel.toggleHobby(hobby.name)
                                    }
                                }
                            }
                            .padding(.horizontal, FlowseedSpacing.spacingL)
                        }
                    }

                    // Preset hobbies
                    ForEach(HobbyCategory.allCases, id: \.self) { category in
                        HobbyCategorySection(
                            category: category,
                            viewModel: viewModel
                        )
                    }
                }
            }

            VStack(spacing: FlowseedSpacing.spacingS) {
                Text("\(viewModel.selectedHobbies.count) hobbies selected")
                    .font(FlowseedTypography.caption())
                    .foregroundColor(.neutralGray600)

                FlowseedButton(
                    title: "Continue",
                    style: .primary
                ) {
                    viewModel.nextStep()
                }
                .disabled(!viewModel.canProceed(from: 10))
                .opacity(viewModel.canProceed(from: 10) ? 1.0 : 0.5)
                .padding(.horizontal, FlowseedSpacing.spacingL)
            }
            .padding(.bottom, FlowseedSpacing.spacingXL)
        }
        .sheet(isPresented: $showAddCustomHobby) {
            AddCustomHobbySheet(customHobbies: $viewModel.customHobbies)
        }
    }
}

struct HobbyCategorySection: View {
    let category: HobbyCategory
    @Bindable var viewModel: OnboardingViewModel

    var hobbies: [PredefinedHobby] {
        PredefinedHobbies.all.filter { $0.category == category }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: FlowseedSpacing.spacingXS) {
            HStack(spacing: FlowseedSpacing.spacing2XS) {
                Text(category.emoji)
                    .font(.system(size: 18))

                Text(category.rawValue)
                    .font(FlowseedTypography.title3())
                    .foregroundColor(.neutralGray800)
            }
            .padding(.bottom, FlowseedSpacing.spacing2XS)

            FlowLayout(spacing: FlowseedSpacing.spacing2XS) {
                ForEach(hobbies, id: \.name) { hobby in
                    SelectableChip(
                        title: hobby.name,
                        icon: nil,
                        isSelected: viewModel.isHobbySelected(hobby.name)
                    ) {
                        viewModel.toggleHobby(hobby.name)
                    }
                }
            }
        }
    }
}

// Simple flow layout for hobby chips
struct FlowLayout: Layout {
    var spacing: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = FlowResult(
            in: proposal.replacingUnspecifiedDimensions().width,
            subviews: subviews,
            spacing: spacing
        )
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = FlowResult(
            in: bounds.width,
            subviews: subviews,
            spacing: spacing
        )
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.minX + result.frames[index].minX,
                                     y: bounds.minY + result.frames[index].minY),
                         proposal: .unspecified)
        }
    }

    struct FlowResult {
        var frames: [CGRect] = []
        var size: CGSize = .zero

        init(in maxWidth: CGFloat, subviews: Subviews, spacing: CGFloat) {
            var x: CGFloat = 0
            var y: CGFloat = 0
            var lineHeight: CGFloat = 0

            for subview in subviews {
                let size = subview.sizeThatFits(.unspecified)

                if x + size.width > maxWidth && x > 0 {
                    x = 0
                    y += lineHeight + spacing
                    lineHeight = 0
                }

                frames.append(CGRect(x: x, y: y, width: size.width, height: size.height))
                lineHeight = max(lineHeight, size.height)
                x += size.width + spacing
            }

            self.size = CGSize(width: maxWidth, height: y + lineHeight)
        }
    }
}
