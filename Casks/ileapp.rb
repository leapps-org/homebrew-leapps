cask "ileapp" do
  version "v2026.5.3"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/iLEAPP/releases/download/v2026.5.3/iLEAPP-2026.5.3-macos-x64.dmg"
    sha256 "49b64c026c3e65c7da86dd8838da77a1e63d79567b7f57e01b38e300a02c90a0"
  else
    url "https://github.com/abrignoni/iLEAPP/releases/download/v2026.5.3/iLEAPP-2026.5.3-macos-arm64.dmg"
    sha256 "6dcdc1e6ed670906b081c92ab80b843edca1134dfac1a9d254ab7fb1e51a989d"
  end

  name "iLEAPP"
  desc "Digital forensics tool for parsing iOS backup files, images, and artifacts"
  homepage "https://github.com/abrignoni/iLEAPP"

  app "iLEAPP.app"
  binary "#{appdir}/iLEAPP.app/Contents/MacOS/ileapp"
end
