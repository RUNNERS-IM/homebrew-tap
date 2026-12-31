cask "prompt" do
  version "2.6.123103"
  sha256 "26433f28c0db4374a7cf388d9fec9f08ea7d40471959630cb339bd088c8a2dda"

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
