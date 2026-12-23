cask "oxytone" do
  version "0.3.0"
  sha256 "7943bb4d7ed977d923e6ab3847143e6e4f70439946748f5049075d0fc8003cbe"

  url "https://github.com/ItsSKYT/Oxytone/releases/download/v#{version}/Oxytone-macos-arm64.zip"
  name "Oxytone"
  desc "Lightweight Spotify client (unofficial)"
  homepage "https://github.com/ItsSKYT/Oxytone"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Oxytone.app"

  zap trash: [
    "~/Library/Caches/oxytone",
    "~/Library/Caches/rustify",
  ]

  caveats <<~EOS
    Oxytone is not notarized. If macOS blocks it, allow it in
    System Settings > Privacy & Security.
  EOS
end
