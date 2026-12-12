import SwiftUI

struct ContentView: View {
    @State private var showAlert = false

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 18) {
                Text("Gestalt")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundStyle(.white)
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
        .preferredColorScheme(.dark)
        .alert("poc", isPresented: $showAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("ok")
        }
    }
}

// MARK: - Liquid Glass 兼容封装
// iOS 26+ 使用液态玻璃，低版本回退到深灰色材质。

extension View {
    @ViewBuilder
    func glassCard() -> some View {
        if #available(iOS 26.0, *) {
            self.glassEffect(.regular, in: RoundedRectangle(cornerRadius: 30))
        } else {
            self.background(Color(white: 0.11), in: RoundedRectangle(cornerRadius: 30))
        }
    }
}

#Preview {
    ContentView()
}
