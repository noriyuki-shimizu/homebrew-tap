cask "agent-observatory" do
  arch arm: "arm64", intel: "x64"

  version "0.1.10"
  sha256 arm:   "08f257aa073de04392afcdaa61ac631f3b5c72e944628d54667a65c37efc8bd4",
         intel: "a06f04e54e70537c13175012d76c42df9ff1d4dd784923c0843f1e6059250241"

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
