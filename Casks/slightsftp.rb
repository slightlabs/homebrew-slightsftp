cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.21.0"
  sha256 arm:   "4a161bf3cac8b8f25bef2a3d0cc45d0bc66949914cdbd651308d5755b615f2dc",
         intel: "73f2be55d0a62b5b5318adbe7914a16d3da493a44a55d730c5ae7c10871e32df"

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
