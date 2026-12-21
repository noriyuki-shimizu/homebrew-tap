cask "agent-observatory" do
  arch arm: "arm64", intel: "x64"

  version "0.1.8"
  sha256 arm:   "fdf3b9f5047f8b57e10f5384b94147d38a6f8b496b094c35a7ab7f3d69d6ad19",
         intel: "af76a6048d0df717bc23520a96f7651ad68f24522dbb0f37c7204bb5d7d51f2a"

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
