cask "agent-observatory" do
  arch arm: "arm64", intel: "x64"

  version "0.1.3"
  sha256 arm:   "ee651e74a3c7b89d7c37befd8be97e55f527dd1cb67fd435196f76d22fb0d7de",
         intel: "89f9a3705c5db7ef6ae47b6fc7146dbb143067cd2579bd12c2eb81d1131f2701"

  url "https://github.com/noriyuki-shimizu/agent-observatory/releases/download/v#{version}/Agent-Observatory-#{version}-#{arch}.zip"
  name "Agent Observatory"
  desc "Claude Code / Chat の作業を可視化するローカル専用のデスクトップアプリ"
  homepage "https://github.com/noriyuki-shimizu/agent-observatory"

  app "Agent Observatory.app"

  # 署名・公証をしていないため、そのままでは初回起動が macOS にブロックされる。検疫の印を外して開けるようにする
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Agent Observatory.app"]
  end

  zap trash: "~/.agent-observatory"
end
