cask "clash-verge-rev-caibitv" do
  version "2.6.0-caibitv.1"
  sha256 "e8704d13932249ea317680f0df59682564f9332142da4f9a1993d2a5ac65baa3"

  url "https://github.com/CAIBITV/clash-verge-rev/releases/download/v#{version}/Clash-Verge_#{version}_aarch64.dmg"
  name "Clash Verge Rev (CAIBITV)"
  desc "基于 Clash Verge Rev 2.6.0 的修复版：托盘显示订阅节点延迟"
  homepage "https://github.com/CAIBITV/clash-verge-rev"

  depends_on arch: :arm64

  conflicts_with cask: "clash-verge-rev"

  app "Clash Verge.app"

  # 未经 Apple 公证，去掉隔离标记，避免 Gatekeeper 拦截
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Clash Verge.app"]
  end
end
