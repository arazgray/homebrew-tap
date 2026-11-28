cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.0"
  sha256 arm:   "a813d45b1a8a5618f14ad751701d7735e9d70ce851e9ab614c26e9abc7fdabe0",
         intel: "4e620e5e84821a56d63be33903deceeda26bf7683eb5311f250b5802e9866d40"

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
