cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.22.0"
  sha256 arm:   "0ccf58a084f772ec4d1dc81194c066fb4fa4909761fc3d6c263d6bb55f2c60f3",
         intel: "f651995576777af5e48f89df0cb4e8354fc33440f95f8eaada55bfaeb36c8dd5"

  release_tag = version.to_s.end_with?(".0") ? version.major_minor : version
  url "https://github.com/arazgray/coffee/releases/download/v#{release_tag}/coffee-#{version}-macos-#{arch}.zip"
  name "Coffee"
  desc "Native player for video, music, and photos"
  homepage "https://github.com/arazgray/coffee"

  depends_on :macos
  depends_on formula: %w[ffmpeg libheif libraw mpv]

  app "Coffee.app"

  uninstall quit: "com.arazgray.coffee"

  caveats "Coffee is not notarized. macOS may block it on first launch."
end
