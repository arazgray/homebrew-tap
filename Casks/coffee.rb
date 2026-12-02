cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.13.0"
  sha256 arm:   "1621573721c62d83ba560c81b1b8852472296d46458b2ecb8897eca56d4cb4f3",
         intel: "de5b7e7e6aff80819600df4001736b9b950397d1c467d445ca3a2682ce6dba51"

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
