cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.21.4"
  sha256 arm:   "127f29bce4ee0b6a3f2445ea4d004703afe0a2b0fee1abded2eeb1f808affb26",
         intel: "857d47d856d5733c0d02281cb05afe293ec755b39d1ae868e76fdda6b8df6c10"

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
