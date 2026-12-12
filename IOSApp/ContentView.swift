import SwiftUI

struct ContentView: View {
    @State private var showAlert = false

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 18) {
                Text("Gestalt")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundStyle(.primary)
                    .padding(.top, 24)

                Button {
                    showAlert = true
                } label: {
                    Text("Retry")
                        .font(.system(size: 18))
                        .foregroundStyle(.blue)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 20)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .glassCard()

                Spacer()
            }
            .padding(.horizontal, 20)
        }
        .alert("poc", isPresented: $showAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("ok")
        }
    }
}

// MARK: - 设置列表同款背景
// 页面用 systemGroupedBackground，卡片用 secondarySystemGroupedBackground，
// 浅色模式白卡片配浅灰底，深色模式深灰卡片配黑底，和系统设置一致。

extension View {
    func glassCard() -> some View {
        self.background(
            Color(.secondarySystemGroupedBackground),
            in: RoundedRectangle(cornerRadius: 26)
        )
    }
}

#Preview {
    ContentView()
}
