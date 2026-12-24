cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.22.2"
  sha256 arm:   "348e709c8c66dc997b98b0bdf2f8138a3c5becf75676846581657bcab8a06df6",
         intel: "9d79f7fa1a2d6ade943d7f585e5a5c766f38ee6bc62edf59fa49786ad98e7300"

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
