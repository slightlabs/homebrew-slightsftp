cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.22.3"
  sha256 arm:   "84148d9f72fabd799f0dd5471de0f1dec5c396af5f4bcd45d104c27729016eb4",
         intel: "3e84554e8aaddf7005f1595ee544f599b24f2c87375034319e19ad8f933bbdaa"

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
