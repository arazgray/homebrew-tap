cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.14.0"
  sha256 arm:   "f4f6a856fb584d4ce4a9c31c1433dbb8401c9f7b94d380f227fa6f98f6942c3c",
         intel: "d3607fd0205028edfc33f9efad1ac5bee55f0a6807a5e2a4b8158316d4eb0b17"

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
