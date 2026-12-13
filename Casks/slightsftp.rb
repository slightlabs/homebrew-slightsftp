cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.16.3"
  sha256 arm:   "409f421d729daad750a6702029d99db87f2ee386007074b52069a478e6586b87",
         intel: "7d0fb55434e2bf005651629d4f6b7552895c61f272d0be451ad691cbed14cf0b"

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
