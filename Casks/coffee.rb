cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.16.0"
  sha256 arm:   "edfbe0d6df7e4bad74e5e1ae15b3195cac728620629264378958ee3a525dfed5",
         intel: "c6b9c6da6e0b85f53ef9c86baffbfc5e23615453ee6ede8249e59107c625ad70"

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
