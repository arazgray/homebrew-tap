cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.9.0"
  sha256 arm:   "67ecb6dd8158e8bbb806dba371a7fda298fcb1c7464e95804ed402422721b153",
         intel: "eae6f4e73bbc4f67139be60d9f78380b81c5d70f14eac091f3adc8ebdb8fa7b3"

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
