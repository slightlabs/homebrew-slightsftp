cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.23.0"
  sha256 arm:   "c1b3588be7454ed8cec8d847140bdc5b9e0ae5136c20d782cb2b59b510d6bb56",
         intel: "35c4ee0b0489e6f4007f307c33779eb388c862cf98b02a2b8573fbcac582b501"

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
