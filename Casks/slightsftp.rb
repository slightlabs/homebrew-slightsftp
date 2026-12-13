cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.16.4"
  sha256 arm:   "34025d627c20b221d479aaceceab39faafb439a0407045e71f48998472ed504a",
         intel: "bfd028067bdaf8f44f48c775454b625e1ad92525a75628ec75ddbc00743743e8"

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
