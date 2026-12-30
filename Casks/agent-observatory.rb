cask "agent-observatory" do
  arch arm: "arm64", intel: "x64"

  version "0.1.11"
  sha256 arm:   "c5217ef2a8b05a681a6c422992ffe78bff1c1871a19b7648985205ea42085ee2",
         intel: "cd062b3fd335d4a504ccd58248538af7870c15c96f65e167969c15af08507243"

  url "https://github.com/noriyuki-shimizu/agent-observatory/releases/download/v#{version}/Agent-Observatory-#{version}-#{arch}.zip"
  name "Agent Observatory"
  desc "Claude Code / Chat の作業を可視化するローカル専用のデスクトップアプリ"
  homepage "https://github.com/noriyuki-shimizu/agent-observatory"

  app "Agent Observatory.app"

  # 署名・公証をしていないため、そのままでは初回起動が macOS にブロックされる。検疫の印を外して開けるようにする
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Agent Observatory.app"],
        must_succeed: false
  end

  zap trash: "~/.agent-observatory"
end
