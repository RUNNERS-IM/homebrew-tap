cask "remotrol" do
  arch arm: "arm64", intel: "x64"

  version "2.6.120501"
  sha256 arm:   "899603ff19efb87cd89878c14f4bfc63587cf0838dd54a32457986ad0b025c7f",
         intel: "c986630d793ec68e62e51b7e4f07c6d3bebdfc7c85c38c7138235000a2001a75"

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
