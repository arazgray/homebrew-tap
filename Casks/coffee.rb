cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.5.0"
  sha256 arm:   "6f971f85221299e47f3823b179a38b5b9a2f7ba49e9505b9368148104bcf6679",
         intel: "a2ded2a73d8cb27ccb894ebba04b1cf0e0b5c7d08a43ea57e779d2ef65859fbb"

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
