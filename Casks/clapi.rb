cask "clapi" do
  version "1.1.1"
  sha256 "b6500d92bddedad25e10c5a5cf4c03701044aa2b22fd069cd65174fa61bee6ae"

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
