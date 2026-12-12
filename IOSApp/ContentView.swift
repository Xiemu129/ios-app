import SwiftUI

struct ContentView: View {
    @State private var searchText = ""
    @State private var isRetrying = false
    @State private var retryCount = 0

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 18) {
                Text("Gestalt")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundStyle(.white)
                    .padding(.top, 24)

                // 搜索栏
                HStack(spacing: 10) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 17, weight: .medium))
                        .foregroundStyle(.white.opacity(0.9))

                    TextField(
                        "",
                        text: $searchText,
                        prompt: Text("Search plaintext name, key or value")
                            .foregroundStyle(.white.opacity(0.45))
                    )
                    .font(.system(size: 17))
                    .foregroundStyle(.white)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                }
                .padding(.horizontal, 18)
                .frame(height: 54)
                .glassPill()

                // 错误卡片
                VStack(alignment: .leading, spacing: 0) {
                    HStack(alignment: .top, spacing: 14) {
                        Image(systemName: "xmark.octagon")
                            .font(.system(size: 22))
                            .foregroundStyle(.red)
                            .padding(.top, 2)

                        if isRetrying {
                            HStack(spacing: 10) {
                                ProgressView()
                                    .tint(.white)
                                Text("Retrying…")
                                    .font(.system(size: 16))
                                    .foregroundStyle(.white.opacity(0.8))
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        } else {
                            Text("escape failed (-5): the MCM query returned no sandbox token — send Documents/bqtool.log")
                                .font(.system(size: 16))
                                .foregroundStyle(.red)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 22)
                    .padding(.bottom, 18)

                    Divider()
                        .background(.white.opacity(0.15))
                        .padding(.leading, 56)
                        .padding(.trailing, 20)

                    Button {
                        retry()
                    } label: {
                        Text("Retry")
                            .font(.system(size: 18))
                            .foregroundStyle(.blue)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 18)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .disabled(isRetrying)
                }
                .glassCard()

                Spacer()
            }
            .padding(.horizontal, 20)
        }
        .preferredColorScheme(.dark)
    }

    private func retry() {
        isRetrying = true
        retryCount += 1
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            isRetrying = false
        }
    }
}

// MARK: - Liquid Glass 兼容封装
// iOS 26+ 使用液态玻璃，低版本回退到深灰色材质，贴近原图效果。

extension View {
    @ViewBuilder
    func glassPill() -> some View {
        if #available(iOS 26.0, *) {
            self.glassEffect(.regular, in: Capsule())
        } else {
            self.background(Color(white: 0.13), in: Capsule())
        }
    }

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
