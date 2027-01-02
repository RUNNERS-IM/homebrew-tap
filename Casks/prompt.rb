cask "prompt" do
  version "2.7.10201"
  sha256 "b1e8a3d1b80cb1ef36909f9a66f73d8e0d7fd8284be9b495b75d7f531e327473"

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
