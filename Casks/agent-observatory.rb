cask "agent-observatory" do
  arch arm: "arm64", intel: "x64"

  version "0.1.4"
  sha256 arm:   "bc5f8fb1fa0c5550ceb0568432c73693c59acea90a1e09341af1fcafdb2cfd44",
         intel: "7395dda53ad503a27e7f9b4c37c8e6f15e1a18902550eb29d8e97e54842e661e"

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
