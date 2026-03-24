import SwiftUI

struct ContentView: View {
    @State private var viewModel = GameViewModel()

    var body: some View {
        Group {
            switch viewModel.gameState {
            case .start:
                StartView(viewModel: viewModel)
            case .playing:
                PlayView(viewModel: viewModel)
            case .score:
                ScoreView(viewModel: viewModel)
            }
        }
        .animation(.spring(response: 0.5, dampingFraction: 0.8), value: viewModel.gameState)
    }
}

#Preview {
    ContentView()
}
