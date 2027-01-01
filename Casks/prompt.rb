cask "prompt" do
  version "2.7.10101"
  sha256 "1bec447c31229efbb62e8f5658aeadb9e98f0a71b9de1f1758b85dfcbd780304"

  url "https://github.com/RUNNERS-IM/prompt/releases/download/v#{version}/prompt-macos-arm64.dmg"
  name "Prompt"
  desc "Terminal that runs many Claude sessions in one window, grouped by project"
  homepage "https://github.com/RUNNERS-IM/prompt"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Prompt.app"

  zap trash: [
    "~/Library/Application Support/Prompt",
    "~/Library/Caches/im.runners.prompt.ShipIt",
    "~/Library/Caches/orca-updater",
    "~/Library/HTTPStorages/im.runners.prompt",
    "~/Library/Preferences/im.runners.prompt.plist",
    "~/Library/Saved Application State/im.runners.prompt.savedState",
  ]
end
