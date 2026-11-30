cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.10.0"
  sha256 arm:   "cd266d1af5722a609d34050451f4793e615f43d306d092b90b58f8636a58d33b",
         intel: "1be9d13065b54d60ff5dcabd1b87153ec37415e2e0cc1388c39a38f54a54eec4"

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
