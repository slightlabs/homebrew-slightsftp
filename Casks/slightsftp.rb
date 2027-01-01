cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.23.1"
  sha256 arm:   "d982d09c887a9ef5c6d833bfdeb873c9c95b6dc8fa26c71385e5d89a8b0e5732",
         intel: "83f203bfe2bc0dfa670453437ec3ee229a04cedfad90d621ac0fefb925f1f975"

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
