cask "codeisland-caibitv" do
  version "1.0.43.1"
  sha256 "93ee1744d3a041f6c820fc8d2ea4840b51cf7d609f8f500a2695c78a0f06f4ad"

  url "https://github.com/CAIBITV/CodeIsland/releases/download/v#{version}/CodeIsland.dmg"
  name "CodeIsland (CAIBITV)"
  desc "刘海屏 AI 编程助手状态面板（基于上游 main 构建，含 Antigravity PreToolUse 修复）"
  homepage "https://github.com/CAIBITV/CodeIsland"

  depends_on arch: :arm64

  conflicts_with cask: "wxtsky/tap/codeisland"

  app "CodeIsland.app"

  # 未经 Apple 公证，去掉隔离标记，避免 Gatekeeper 拦截
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/CodeIsland.app"]
  end

  zap trash: [
    "~/.codeisland",
  ]
end
