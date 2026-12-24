cask "coffee" do
  arch arm: "arm64", intel: "x86_64"

  version "1.23.0"
  sha256 arm:   "0ce6e67c22ef85fed7048ea3db1fa3bc41de804c30513c0feaaf839330cdaac4",
         intel: "1cd6bb54a9b76b4c4c48e386a6f01cf1a34d65c4e0661b13e0c78cdbd9c155cf"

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
