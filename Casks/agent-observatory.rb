cask "agent-observatory" do
  arch arm: "arm64", intel: "x64"

  version "0.1.2"
  sha256 arm:   "2b1fbc4bcc6abd96547fffa26caddfcde0f642bdfbb1c2ca9d24bd05b7e4150a",
         intel: "6ac8eab5693d5b72aef167781106eec1a556df912872e588705158badfac9f1d"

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
