cask "xdrives" do
  arch arm: "arm64", intel: "x64"

  version "2.0.0"
  sha256 arm:   "e7ef1a787160d775ee98a6208b90e9449c614c18519894be6420160c2effc4b7",
         intel: "4dcb34330c9ff11d6fa2ff1cbb244618a233b930dddd95c86abb60258ef8ed99"

  url "https://github.com/ItsSKYT/xDrives/releases/download/v#{version}/xDrives-#{version}-macos-#{arch}.dmg"
  name "xDrives"
  desc "Mount remote servers and cloud storage as regular drives"
  homepage "https://github.com/ItsSKYT/xDrives"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "xDrives.app"

  caveats <<~EOS
    xDrives is not notarized. If macOS blocks it, allow it in
    System Settings > Privacy & Security.
  EOS
end
