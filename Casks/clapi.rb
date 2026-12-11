cask "clapi" do
  version "1.1.0"
  sha256 "4273024b175a02524859d1a4a8e84ecdf51ad38a064832c02b21e0e806d6152f"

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
