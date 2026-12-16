cask "agent-observatory" do
  arch arm: "arm64", intel: "x64"

  version "0.1.5"
  sha256 arm:   "856d8ac3a6c8bdcf04ce8f0c50a4368a2395ef825de660db926acb4b5f37f36a",
         intel: "9fb91f7116b77fdc293df99c9b65a1372285168ad4cb5ea2b05d718ff296b413"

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
