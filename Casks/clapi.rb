cask "clapi" do
  version "1.1.1"
  sha256 "153c5b8b2d58de2982f49d27be9654ee808815932cb981248b50d8cd51529b67"

  url "https://github.com/MakeForge/Clapi-Desktop/releases/download/v#{version}/Clapi-#{version}-macos-arm64.dmg"
  name "Clapi"
  desc "Open-source multi-protocol desktop API client"
  homepage "https://github.com/MakeForge/Clapi-Desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Clapi.app"

  zap trash: [
    "~/.clapi",
    "~/Library/Preferences/io.github.makeforge.clapi.plist",
    "~/Library/Saved Application State/io.github.makeforge.clapi.savedState",
  ]

  caveats <<~EOS
    Clapi is not signed with a paid Apple Developer certificate, so macOS Gatekeeper
    will warn you on first launch. To allow it, run:
      xattr -dr com.apple.quarantine /Applications/Clapi.app
    or open System Settings → Privacy & Security → Open Anyway after attempting to launch.
  EOS
end
