cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.20.0"
  sha256 arm:   "4d76b04e952f455d07f37fb1f3a306604df9fd85eef6c230cf125177a206225d",
         intel: "9fbc7f7f4daab88faafc5382f4214054982c89c1c2487aa243b85aef7d5ad21f"

  release_tag = version.to_s.end_with?(".0") ? version.major_minor : version
  url "https://github.com/arazgray/coffee/releases/download/v#{release_tag}/coffee-#{version}-macos-#{arch}.zip"
  name "Coffee"
  desc "Native player for video, music, and photos"
  homepage "https://github.com/arazgray/coffee"

  depends_on :macos
  depends_on formula: %w[ffmpeg libheif mpv]

  app "Coffee.app"

  uninstall quit: "com.arazgray.coffee"

  caveats "Coffee is not notarized. macOS may block it on first launch."
end
