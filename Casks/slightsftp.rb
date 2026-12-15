cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.16.5"
  sha256 arm:   "adbda36f78bbff9dad62f0fc27fc8b745f42a703cbdb7977653c3f2166c6205d",
         intel: "55b8d45efffa2f5c50a730bd1b9445c373a91ed3adb43fc4afa972b85f5cefcd"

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
