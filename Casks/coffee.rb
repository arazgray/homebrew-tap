cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.11.0"
  sha256 arm:   "8fc329ed14f650be82679aeb9910595020b314cd222d95709db5b7cb68bad7d0",
         intel: "1fa1f36807eba9d8363c5a371014a4c5b7fe0184b176728133d027351ef50af1"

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
