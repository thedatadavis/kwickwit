import SwiftUI

struct ScoreView: View {
    let viewModel: GameViewModel

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            // Celebration Background
            Circle()
                .fill(Theme.primary.opacity(0.1))
                .blur(radius: 120)
                .offset(y: -150)

            VStack(spacing: 0) {
                Spacer()

                VStack(spacing: 8) {
                    Text("AWESOME RUN!")
                        .font(Theme.headline(size: 14))
                        .tracking(4)
                        .foregroundStyle(Theme.tertiary)

                    Text("Great Job!")
                        .font(Theme.headline(size: 64))
                        .foregroundStyle(.white)
                }
                .padding(.bottom, 40)

                // Score Card
                ZStack(alignment: .topTrailing) {
                    VStack(spacing: 32) {
                        VStack(spacing: 4) {
                            Text("FINAL SCORE")
                                .font(Theme.body(size: 12))
                                .tracking(3)
                                .foregroundStyle(Theme.onSurfaceVariant)
                            Text("\(viewModel.score)")
                                .font(Theme.headline(size: 96))
                                .foregroundStyle(Theme.primary)
                        }

                        Divider()
                            .background(Color.white.opacity(0.05))

                        HStack(spacing: 48) {
                            VStack {
                                Text("HIGH SCORE")
                                    .font(Theme.body(size: 10))
                                    .tracking(2)
                                    .foregroundStyle(Theme.onSurfaceVariant)
                                Text("\(viewModel.highScore)")
                                    .font(Theme.headline(size: 24))
                                    .foregroundStyle(.white)
                            }
                        }
                    }
                    .padding(48)
                    .background(Theme.surfaceContainer)
                    .clipShape(RoundedRectangle(cornerRadius: 48))
                    .overlay(RoundedRectangle(cornerRadius: 48).stroke(Color.white.opacity(0.05)))
                    .shadow(color: Theme.primary.opacity(0.1), radius: 40)

                    // New Best Badge
                    if viewModel.score >= viewModel.highScore {
                        Text("NEW BEST!")
                            .font(Theme.headline(size: 14))
                            .foregroundStyle(.black)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Theme.tertiary)
                            .clipShape(Capsule())
                            .rotationEffect(.degrees(10))
                            .offset(x: 20, y: -20)
                    }
                }
                .padding(.horizontal, 24)

                Spacer()

                // Actions
                VStack(spacing: 20) {
                    Button {
                        viewModel.startGame()
                    } label: {
                        HStack {
                            Image(systemName: "arrow.counterclockwise")
                            Text("Play Again")
                        }
                        .font(Theme.headline(size: 20))
                        .foregroundStyle(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 24)
                        .background(
                            LinearGradient(
                                colors: [Theme.primary, Color(hex: "0082FF")],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .clipShape(Capsule())
                    }

                    Button {
                        // Action for Share
                    } label: {
                        HStack {
                            Image(systemName: "square.and.arrow.up")
                            Text("Share Result")
                        }
                        .font(Theme.headline(size: 20))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 24)
                        .background(Color.white.opacity(0.05))
                        .clipShape(Capsule())
                        .overlay(Capsule().stroke(Color.white.opacity(0.1), lineWidth: 1))
                    }
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 40)

                // Secondary Links
                HStack(spacing: 40) {
                    Button("RANKS") {}
                    Button("MENU") { viewModel.resetGame() }
                }
                .font(Theme.body(size: 12))
                .tracking(3)
                .foregroundStyle(Theme.onSurfaceVariant)
                .padding(.bottom, 20)
            }
        }
    }
}
