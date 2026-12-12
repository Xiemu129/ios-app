import SwiftUI

struct ContentView: View {
    @State private var count = 0

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.indigo, .purple, .pink],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {
                Image(systemName: "swift")
                    .font(.system(size: 72))
                    .foregroundStyle(.white)

                Text("你好，iOS")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Text("这个 App 由 GitHub Actions 自动构建")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.85))

                Button {
                    count += 1
                } label: {
                    Text("点了 \(count) 次")
                        .font(.headline)
                        .padding(.horizontal, 28)
                        .padding(.vertical, 14)
                        .background(.white.opacity(0.22), in: Capsule())
                        .foregroundStyle(.white)
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
