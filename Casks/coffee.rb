cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.7.0"
  sha256 arm:   "d2016f6a755407efbb2accfbfdd2e19ebd9153ab2501986d7dc99f69613e721b",
         intel: "560a73df28099adda72b7d3f1340b0dbd7a85292e636f93cedc01df54cc08b36"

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
