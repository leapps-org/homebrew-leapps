cask "gleapp" do
  version "v2026.5.11"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/GLEAPP/releases/download/v2026.5.11/GLEAPP-2026.5.11-macos-x64.dmg"
    sha256 "d835d333148dc38ec2be287c3d250663739c9f78e86f1406bd06a5032cc2de6c"
  else
    url "https://github.com/abrignoni/GLEAPP/releases/download/v2026.5.11/GLEAPP-2026.5.11-macos-arm64.dmg"
    sha256 "8b2d73ca72b1e9fcb6a53ec29a551c6ceefef00547ea5503d62376c8ff310914"
  end

  name "GLEAPP"
  desc "Image and video forensic triage toolkit"
  homepage "https://github.com/abrignoni/GLEAPP"

  app "GLEAPP.app"
  binary "#{appdir}/GLEAPP.app/Contents/MacOS/GLEAPP", target: "gleapp"
end
