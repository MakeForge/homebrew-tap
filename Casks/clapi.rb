cask "clapi" do
  version "1.0.1"
  sha256 "4a808ddde660beb9d37a112ea8decb1ff920d8774eb917f501fa6bf17392f0c5"

  url "https://github.com/MakeForge/Clapi/releases/download/v#{version}/Clapi-#{version}-macos-arm64.dmg"
  name "Clapi"
  desc "Open-source multi-protocol desktop API client"
  homepage "https://github.com/MakeForge/Clapi"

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
