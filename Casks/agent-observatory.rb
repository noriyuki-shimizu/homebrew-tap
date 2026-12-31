cask "agent-observatory" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "0820be494856cbb122a01025b168095f02eb3677ff1a62c33376915d842400b7",
         intel: "e491f1db998bb72d09cb5bed582ae73fa3a67db10a64fd78332dfc8ea16c9f1e"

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
