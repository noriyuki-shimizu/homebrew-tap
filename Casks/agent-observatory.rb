cask "agent-observatory" do
  arch arm: "arm64", intel: "x64"

  version "0.1.7"
  sha256 arm:   "4d25cefd714d7d204c54345601c4156bf361cdbf1d9f6a797b2262b9e5451464",
         intel: "43f6b58d2dd67102e3d13489e71f554f031571b91fb44ca121d9a1721063901c"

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
