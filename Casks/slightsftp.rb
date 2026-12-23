cask "slightsftp" do
  arch arm: "arm64", intel: "x64"

  version "1.19.0"
  sha256 arm:   "8c4fb2b9c9628fb1091bf2343971fbe0905bf426d0576152e293ec2b6d7038c0",
         intel: "7609851e08666e6d0c92ec3c834ae108671c863b9533b2321b132ab215368dbd"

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
