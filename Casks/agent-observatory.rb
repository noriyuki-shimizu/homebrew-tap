cask "agent-observatory" do
  arch arm: "arm64", intel: "x64"

  version "0.1.9"
  sha256 arm:   "94c4dcaa164cbfc0cb28543b8d71d880eb318abdaa4de57eb91179cc8a7a7482",
         intel: "27d78612a2dafe52c47fa653b4569098aa92a18a1399a13273ae6a61396ac60e"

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
