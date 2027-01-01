cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.22.4"
  sha256 arm:   "019ef79fd25f4b6ba6814e5af7d09103160f20ed1d9b7bc3f103ce134ab057be",
         intel: "794a70755b4153396da09d5ad182e58dd8b5e914e51b283ce7d52eb9a8d66c91"

  url "https://github.com/slightlabs/slightsftp/releases/download/v#{version}/SLightSFTP-#{version}-#{arch}.dmg"
  name "SLightSFTP"
  desc "Open-source SFTP, FTPS and WebDAV server with a point-and-click GUI"
  homepage "https://slightsftp.download/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "SLightSFTP.app"

  zap trash: "~/Library/Application Support/SLightSFTP"

  caveats <<~EOS
    SLightSFTP is not notarized by Apple yet. If macOS says it cannot be opened,
    open it once, then click Open Anyway in System Settings > Privacy & Security,
    or run:
      xattr -dr com.apple.quarantine /Applications/SLightSFTP.app
  EOS
end
