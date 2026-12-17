cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.17.0"
  sha256 arm:   "76410e9319160841370549ce2379a3d01e17b6dde60e3d7f715d69ff627ad48b",
         intel: "6ad11820a50d1af625f227d4e4d2ede2630ee9416c74b6882e2702db71044f25"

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
