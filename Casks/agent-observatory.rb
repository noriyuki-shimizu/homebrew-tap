cask "agent-observatory" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "0b03ff0cc34532f6e976fc218211898d1a164174d8a1ced9cd3c5efbda83352f",
         intel: "79406c2d8e9b0eab0c3195b67dbf302f5788256127931e531a1416bb1360278e"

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
