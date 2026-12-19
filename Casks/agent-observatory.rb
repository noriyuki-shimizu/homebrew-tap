cask "agent-observatory" do
  arch arm: "arm64", intel: "x64"

  version "0.1.6"
  sha256 arm:   "68387bab5e458c0b713ae157bd663bb13edb8383ae825d4fefeb275db29801df",
         intel: "b9aeae71459560f975817b15a0b6bb79f5a659892657838d6f298957e05ad5ad"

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
