cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.6.0"
  sha256 arm:   "ba3a0554c4cdb6756da782e95f291a235f6eeaf1e1f83f1fc710c26b732cfa53",
         intel: "aaa3cba9767d34e3bdd5cdd8b12dc10b4827d64f82261378a083a5bf64b744e0"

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
