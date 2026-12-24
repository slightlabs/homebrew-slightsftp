cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.21.3"
  sha256 arm:   "4d0f6cb0feb7274ae36fef738e6decaabf7610ae7fa198ac0abf294cca4630e8",
         intel: "b43ed047a45aef89f3b9dfce0297591b7e543873be7009b6bbb0e3332b80b84d"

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
