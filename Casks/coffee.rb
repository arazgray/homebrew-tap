cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.15.0"
  sha256 arm:   "748270f5be26199ed01978d70e65ab0fd74a17cb756dfd9c12625892f5c21aee",
         intel: "0dc504ac6f2f418b6ee3b4cea3c7ece3af27b3308b55b2f89428cccac2dd5e9b"

  url "https://github.com/arazgray/coffee/releases/download/v#{version.major_minor}/coffee-#{version}-macos-#{arch}.zip"
  name "Coffee"
  desc "Native player for video, music, and photos"
  homepage "https://github.com/arazgray/coffee"

  depends_on :macos
  depends_on formula: %w[ffmpeg libheif mpv]

  app "Coffee.app"

  uninstall quit: "com.arazgray.coffee"

  caveats "Coffee is not notarized. macOS may block it on first launch."
end
