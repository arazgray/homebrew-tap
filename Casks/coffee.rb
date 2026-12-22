cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.18.0"
  sha256 arm:   "e51af82de63cd9774ab02e071548a968b3275ae4cb51daaca8bd5de8fabf5f4c",
         intel: "1800e94ddebec38b96477f0f5da65581498dc469bddcf7ab2886e51ec2de90a9"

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
