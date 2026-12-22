cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.18.1"
  sha256 arm:   "81057a4a8d3eebcbe8759a616eb917ee7f9b9bdc306a0e3de34fce7440437699",
         intel: "f551b84751a1082e17e107a7cfd62aa55089767fbc49c5bfb6204975df4095ed"

  release_tag = version.to_s.end_with?(".0") ? version.major_minor : version
  url "https://github.com/arazgray/coffee/releases/download/v#{release_tag}/coffee-#{version}-macos-#{arch}.zip"
  name "Coffee"
  desc "Native player for video, music, and photos"
  homepage "https://github.com/arazgray/coffee"

  depends_on :macos
  depends_on formula: %w[ffmpeg libheif mpv]

  app "Coffee.app"

  uninstall quit: "com.arazgray.coffee"

  caveats "Coffee is not notarized. macOS may block it on first launch."
end
