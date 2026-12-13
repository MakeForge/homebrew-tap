cask "clapi" do
  version "1.2.0"
  sha256 "4a0d09788ec537a7be187b998db19d4bf6683d4aa7208441be54f94666c23ad9"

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
