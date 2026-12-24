cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.21.1"
  sha256 arm:   "4d15f9000fa7a40eabe53fb4a50805709acbfbef9f5c9687a473ab51148af01f",
         intel: "12dac480dfd143a28f5b5723cb396f605538bd1a385f87f4fc66cd9133694875"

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
