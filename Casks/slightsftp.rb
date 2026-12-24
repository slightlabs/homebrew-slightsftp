cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.22.0"
  sha256 arm:   "17d88d37cb81dd3ed74c744aa9a5f353983493e1283a333ed4b21db0456a73a2",
         intel: "a9546fc412c9d48693d6b907498374bb512044ca785620535c3c284c4a7029f9"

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
