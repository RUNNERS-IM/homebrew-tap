cask "prompt" do
  version "2.6.123104"
  sha256 "52e92c5bc5728000852035e8f501362744c9eb7b978827be0402a732930df4ec"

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
