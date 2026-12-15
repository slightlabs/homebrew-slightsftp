cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.16.6"
  sha256 arm:   "8f24af3d0a953ba5669fe3aa00ae5da8f26366ca074309c8edd378103d8dbab7",
         intel: "8d007da9ce0dbfb894e66d0cf47afd832e6775c99eda9a0beef5f439fcff8af4"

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
