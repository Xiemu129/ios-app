import SwiftUI

struct ContentView: View {
    @State private var count = 0

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.indigo, .purple, .pink, .orange],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            // 装饰性彩色光斑，让玻璃的折射效果更明显
            Circle()
                .fill(.cyan.opacity(0.55))
                .frame(width: 220, height: 220)
                .blur(radius: 60)
                .offset(x: -120, y: -260)
            Circle()
                .fill(.yellow.opacity(0.5))
                .frame(width: 200, height: 200)
                .blur(radius: 60)
                .offset(x: 130, y: 280)

            VStack(spacing: 28) {
                VStack(spacing: 12) {
                    Image(systemName: "swift")
                        .font(.system(size: 56))
                        .foregroundStyle(.white)

                    Text("液态玻璃")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.white)

                    Text("Liquid Glass · iOS 26")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.85))
                }
                .padding(32)
                .liquidGlassCard()

                Text("计数 \(count)")
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                    .padding(.horizontal, 28)
                    .padding(.vertical, 14)
                    .liquidGlassPill()

                HStack(spacing: 16) {
                    Button {
                        count -= 1
                    } label: {
                        Image(systemName: "minus")
                            .font(.title3.bold())
                            .frame(width: 56, height: 56)
                    }
                    .liquidGlassButton()

                    Button {
                        count += 1
                    } label: {
                        Image(systemName: "plus")
                            .font(.title3.bold())
                            .frame(width: 56, height: 56)
                    }
                    .liquidGlassButton(prominent: true)
                }
            }
            .padding()
        }
    }
}

// MARK: - Liquid Glass 兼容封装
// iOS 26+ 使用真正的液态玻璃效果，低版本回退到毛玻璃材质。

extension View {
    @ViewBuilder
    func liquidGlassCard() -> some View {
        if #available(iOS 26.0, *) {
            self.glassEffect(.regular, in: RoundedRectangle(cornerRadius: 32))
        } else {
            self.background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 32))
        }
    }

    @ViewBuilder
    func liquidGlassPill() -> some View {
        if #available(iOS 26.0, *) {
            self.glassEffect(.regular.interactive(), in: Capsule())
        } else {
            self.background(.ultraThinMaterial, in: Capsule())
        }
    }

    @ViewBuilder
    func liquidGlassButton(prominent: Bool = false) -> some View {
        if #available(iOS 26.0, *) {
            if prominent {
                self.buttonStyle(.glassProminent)
            } else {
                self.buttonStyle(.glass)
            }
        } else {
            self.buttonStyle(.bordered)
        }
    }
}

#Preview {
    ContentView()
}
