cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.12.0"
  sha256 arm:   "4ed5069712b13c014da7e609ecf233485b59fbeb0c09ad5f04c6bfaa3878641d",
         intel: "ec61d585b6ee8c1f49134cbba3a5ea017b9a67622c3de84820da0a6261effb62"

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
