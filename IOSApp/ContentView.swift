import SwiftUI

struct Credit: Identifiable {
    let id = UUID()
    let name: String
    let detail: String
    let githubUser: String?
    let showsAvatar: Bool
}

struct ContentView: View {
    @State private var showAlert = false
    @Environment(\.openURL) private var openURL

    private let credits: [Credit] = [
        Credit(name: "lunginspector", detail: "主要开发者与项目维护者", githubUser: "lunginspector", showsAvatar: true),
        Credit(name: "forcequit", detail: "worse_query 沙盒逃逸漏洞作者", githubUser: "forcequit", showsAvatar: true),
        Credit(name: "0xjohnny", detail: "worse_query 沙盒逃逸漏洞作者", githubUser: "0xjohnny", showsAvatar: true),
        Credit(name: "Skadz", detail: "漏洞集成、后端核心功能与项目维护", githubUser: "Skadz", showsAvatar: true),
        Credit(name: "roooootdev", detail: "多项后端组件支持", githubUser: "roooootdev", showsAvatar: true),
        Credit(name: "neonmodder123", detail: "WebView 免越狱注销方案作者", githubUser: "neonmodder123", showsAvatar: true),
        Credit(name: "huamidev — GestaltX", detail: "本机系统库动态缓存偏移解析、变更对比预览、写后校验与重签 App Group 探测等优秀设计参考", githubUser: "huamidev", showsAvatar: false),
        Credit(name: "kolbicz — WQFiles", detail: "LaunchServices CSStore2 (bdsl) 容器快速映射与跨容器只读遥测架构设计参考", githubUser: "kolbicz", showsAvatar: false),
    ]

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()

            ScrollView {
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
                    .groupedCard()

                    // 分组标题
                    HStack(spacing: 8) {
                        Image(systemName: "star")
                            .font(.system(size: 20))
                        Text("致谢与开源参考")
                            .font(.system(size: 20, weight: .semibold))
                    }
                    .foregroundStyle(.secondary)
                    .padding(.leading, 6)
                    .padding(.top, 14)

                    // 致谢列表
                    VStack(spacing: 0) {
                        ForEach(Array(credits.enumerated()), id: \.element.id) { index, credit in
                            Button {
                                if let user = credit.githubUser,
                                   let url = URL(string: "https://github.com/\(user)") {
                                    openURL(url)
                                }
                            } label: {
                                HStack(alignment: .center, spacing: 16) {
                                    if credit.showsAvatar, let user = credit.githubUser {
                                        AsyncImage(url: URL(string: "https://github.com/\(user).png?size=120")) { phase in
                                            if let image = phase.image {
                                                image
                                                    .resizable()
                                                    .scaledToFill()
                                            } else {
                                                Circle()
                                                    .fill(Color(.tertiarySystemGroupedBackground))
                                                    .overlay {
                                                        Text(String(credit.name.prefix(1)).uppercased())
                                                            .font(.headline)
                                                            .foregroundStyle(.secondary)
                                                    }
                                            }
                                        }
                                        .frame(width: 56, height: 56)
                                        .clipShape(Circle())
                                    }

                                    VStack(alignment: .leading, spacing: 3) {
                                        Text(credit.name)
                                            .font(.system(size: 20, weight: .semibold))
                                            .foregroundStyle(.primary)
                                            .multilineTextAlignment(.leading)
                                        Text(credit.detail)
                                            .font(.system(size: 17))
                                            .foregroundStyle(.primary.opacity(0.85))
                                            .multilineTextAlignment(.leading)
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)

                                    Image(systemName: "chevron.right")
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundStyle(.tertiary)
                                }
                                .padding(.horizontal, 20)
                                .padding(.vertical, 16)
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)

                            if index < credits.count - 1 {
                                Divider()
                                    .padding(.leading, credit.showsAvatar ? 92 : 20)
                                    .padding(.trailing, 20)
                            }
                        }
                    }
                    .groupedCard()
                    .padding(.bottom, 32)
                }
                .padding(.horizontal, 20)
            }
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
    func groupedCard() -> some View {
        self.background(
            Color(.secondarySystemGroupedBackground),
            in: RoundedRectangle(cornerRadius: 26)
        )
    }
}

#Preview {
    ContentView()
}
