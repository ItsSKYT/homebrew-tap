cask "oxytone" do
  version "0.2.0"
  sha256 "3beb0cee8ab93e535bfc0347b7ef1e829ee1e4c75dbbda3f3774814f0463daef"

  url "https://github.com/ItsSKYT/Oxytone/releases/download/v#{version}/Rustify-macos-arm64.zip"
  name "Oxytone"
  desc "Lightweight Spotify client (unofficial)"
  homepage "https://github.com/ItsSKYT/Oxytone"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Rustify.app"

  zap trash: [
    "~/Library/Caches/oxytone",
    "~/Library/Caches/rustify",
  ]

  caveats <<~EOS
    Oxytone is not notarized. If macOS blocks it, allow it in
    System Settings > Privacy & Security.
    Version 0.2.0 is still called Rustify in Applications. It needs
    Spotify Premium and Spotify's Soloist player:
      https://github.com/ItsSKYT/Oxytone/blob/main/docs/soloist.md
  EOS
end
