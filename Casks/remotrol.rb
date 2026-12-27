cask "remotrol" do
  arch arm: "arm64", intel: "x64"

  version "2.6.122801"
  sha256 arm:   "081974580346a2893c7f7b269590a97c24d3644e18c52450440dbe3d32c6d83d",
         intel: "e6bbc004622d167fb0e8bb28ab1c7687ccf1b174695002d599592924b5998017"

  url "https://github.com/RUNNERS-IM/remotrol/releases/download/v#{version}/Remotrol-#{version}-mac-#{arch}.dmg"
  name "Remotrol"
  desc "See and click the screens of other computers, from the menu bar"
  homepage "https://github.com/RUNNERS-IM/remotrol"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Remotrol.app"

  zap trash: [
    "~/Library/Application Support/Remote",
    "~/Library/Application Support/im.runners.remote",
    "~/Library/Caches/im.runners.remote",
    "~/Library/Caches/im.runners.remote.ShipIt",
    "~/Library/Logs/Remote",
    "~/Library/Preferences/im.runners.remote.plist",
    "~/Library/Saved Application State/im.runners.remote.savedState",
    "~/Library/WebKit/im.runners.remote",
  ]
end
