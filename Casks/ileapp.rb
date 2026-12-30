cask "ileapp" do
  version "v2026.5.2"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/iLEAPP/releases/download/v2026.5.2/iLEAPP-2026.5.2-macos-x64.dmg"
    sha256 "86641e31efd9fe4a256c5e66ba332d54419283fbe600f0c9d16ec3a1df4ab174"
  else
    url "https://github.com/abrignoni/iLEAPP/releases/download/v2026.5.2/iLEAPP-2026.5.2-macos-arm64.dmg"
    sha256 "d312ff79dd1fb4d9271e4785705db254a1d80ceaae6b8cdd90e4f53dd54f8752"
  end

  name "iLEAPP"
  desc "Digital forensics tool for parsing iOS backup files, images, and artifacts"
  homepage "https://github.com/abrignoni/iLEAPP"

  app "iLEAPP.app"
  binary "#{appdir}/iLEAPP.app/Contents/MacOS/ileapp"
end
