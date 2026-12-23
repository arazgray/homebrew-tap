cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.21.0"
  sha256 arm:   "25421d1a0025e6b942f653b727f57aa88c7b5f9ad93ce505291ce608c1bac41b",
         intel: "1a378d307d8f8d1a185cfbe9943ae386f2bbdc50175858eec46d73a67c135ae0"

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
