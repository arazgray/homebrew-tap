cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.24.0"
  sha256 arm:   "370b41fa9e84f6eb425142ebd4166e34a2b9bfc4e44d686e81f3781b027b5861",
         intel: "b0f02f23ddba096169892244c1ae7fca40a354455d3d55c93f9a7d22fde775bf"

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
