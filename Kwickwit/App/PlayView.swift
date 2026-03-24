import SwiftUI

struct PlayView: View {
    let viewModel: GameViewModel

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            VStack(spacing: 0) {
                // HUD
                VStack(spacing: 20) {
                    ZStack {
                        Circle()
                            .stroke(Theme.surfaceContainer, lineWidth: 8)
                            .frame(width: 120, height: 120)

                        Circle()
                            .trim(from: 0, to: CGFloat(viewModel.timeLeft) / 30.0)
                            .stroke(Theme.secondary, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                            .frame(width: 120, height: 120)
                            .rotationEffect(.degrees(-90))
                            .animation(.linear(duration: 1.0), value: viewModel.timeLeft)

                        VStack(spacing: -4) {
                            Text(String(format: "%02d", viewModel.timeLeft))
                                .font(Theme.headline(size: 40))
                                .foregroundStyle(Theme.secondary)
                            Text("SECONDS")
                                .font(Theme.body(size: 10))
                                .tracking(1)
                                .foregroundStyle(Theme.secondary.opacity(0.6))
                        }
                    }

                    VStack(spacing: 4) {
                        Text("CURRENT SCORE")
                            .font(Theme.body(size: 10))
                            .tracking(3)
                            .foregroundStyle(Theme.onSurfaceVariant)
                        Text("\(viewModel.score)")
                            .font(Theme.headline(size: 40))
                            .foregroundStyle(Theme.primary)
                    }
                }
                .padding(.top, 40)

                Spacer()

                // Question Area
                if let question = viewModel.currentQuestion {
                    VStack(spacing: 24) {
                        Text("LOGIC LEVEL 4")
                            .font(Theme.headline(size: 12))
                            .tracking(2)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 8)
                            .background(Theme.tertiary)
                            .foregroundStyle(.black)
                            .clipShape(Capsule())

                        Text(question.q)
                            .font(Theme.headline(size: 28))
                            .foregroundStyle(.white)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)
                    }

                    Spacer()

                    // Grid of Options
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                        ForEach(question.options, id: \.self) { option in
                            Button {
                                viewModel.handleAnswer(option)
                            } label: {
                                Text(option)
                                    .font(Theme.headline(size: 20))
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 120)
                            }
                            .buttonStyle(ChunkyButtonStyle(
                                color: buttonColor(for: option, in: question),
                                borderColor: buttonBorderColor(for: option, in: question)
                            ))
                            .sensoryFeedback(.impact, trigger: viewModel.score)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 60)
                }
            }
        }
    }

    private func buttonColor(for option: String, in question: Question) -> Color {
        // Just a way to differentiate colors for the grid like in the mock
        let index = question.options.firstIndex(of: option) ?? 0
        switch index {
        case 0: return Theme.primary
        case 1: return Theme.secondary
        case 2: return Theme.tertiary
        default: return Theme.surfaceContainer
        }
    }

    private func buttonBorderColor(for option: String, in question: Question) -> Color {
        buttonColor(for: option, in: question).opacity(0.8)
    }
}
