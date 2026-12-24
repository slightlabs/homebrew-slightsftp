cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.21.2"
  sha256 arm:   "1158fbc1ebcba7da31f4758b942cc802baceb6c4d9a3cfe47a40fbb119a5e6d4",
         intel: "555cb744cc502df661cd3d93120978076de50e6550ee314efd70b764f016cdda"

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
