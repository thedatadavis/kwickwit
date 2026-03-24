import SwiftUI

struct StartView: View {
    let viewModel: GameViewModel

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            // Background Accents
            Circle()
                .fill(Theme.primary.opacity(0.15))
                .blur(radius: 100)
                .offset(x: -150, y: -200)

            Circle()
                .fill(Color.blue.opacity(0.15))
                .blur(radius: 120)
                .offset(x: 150, y: 200)

            VStack(spacing: 40) {
                // Header (Mock)
                HStack {
                    Image(systemName: "timer")
                        .font(.title2)
                        .foregroundStyle(Theme.primary)
                    Text("Kwickwit")
                        .font(Theme.headline(size: 24))
                        .foregroundStyle(Theme.primary)
                    Spacer()
                    HStack {
                        Text("\(viewModel.highScore) pts")
                            .font(Theme.body(size: 14))
                            .foregroundStyle(Theme.primary)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.05))
                    .clipShape(Capsule())
                    .overlay(Capsule().stroke(Color.white.opacity(0.05)))
                }
                .padding(.horizontal)

                Spacer()

                // Hero Section
                VStack(spacing: 8) {
                    HStack {
                        Image(systemName: "sparkles")
                            .foregroundStyle(Theme.primary)
                        Text("FUN AWAITS!")
                            .font(Theme.body(size: 12))
                            .tracking(2)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.05))
                    .clipShape(Capsule())

                    Text("KWICKWIT")
                        .font(Theme.headline(size: 64))
                        .foregroundStyle(.white)

                    Text("Think fast, tap faster.\nReady for a quick round?")
                        .font(Theme.body(size: 18))
                        .foregroundStyle(Theme.onSurfaceVariant)
                        .multilineTextAlignment(.center)
                }

                Spacer()

                // Action Buttons
                VStack(spacing: 20) {
                    Button {
                        viewModel.startGame()
                    } label: {
                        HStack {
                            Text("Start Game")
                            Image(systemName: "play.circle.fill")
                        }
                        .font(Theme.headline(size: 24))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 24)
                    }
                    .buttonStyle(ChunkyButtonStyle(color: Theme.primary, borderColor: Theme.primary.opacity(0.8)))

                    Button {
                        // Action for Play with Friends
                    } label: {
                        Text("Play with Friends")
                            .font(Theme.headline(size: 18))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 20)
                            .background(Color.white.opacity(0.05))
                            .clipShape(RoundedRectangle(cornerRadius: 32))
                            .overlay(RoundedRectangle(cornerRadius: 32).stroke(Color.white.opacity(0.1), lineWidth: 2))
                    }
                }
                .padding(.horizontal, 32)

                // Social Stats (Mock)
                HStack(spacing: 30) {
                    VStack {
                        Text("12k")
                            .font(Theme.headline(size: 24))
                            .foregroundStyle(Theme.primary)
                        Text("PLAYING NOW")
                            .font(Theme.body(size: 10))
                            .tracking(2)
                            .foregroundStyle(Theme.onSurfaceVariant)
                    }
                    Divider().frame(height: 30).background(Color.white.opacity(0.1))
                    VStack {
                        Text("Top 5")
                            .font(Theme.headline(size: 24))
                            .foregroundStyle(.white)
                        Text("WORLD RANK")
                            .font(Theme.body(size: 10))
                            .tracking(2)
                            .foregroundStyle(Theme.onSurfaceVariant)
                    }
                }
                .padding(.vertical, 16)
                .padding(.horizontal, 32)
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 24))

                Spacer()
            }
        }
    }
}
