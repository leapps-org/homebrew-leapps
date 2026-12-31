cask "aleapp" do
  version "v2026.5.3"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/ALEAPP/releases/download/v2026.5.3/ALEAPP-2026.5.3-macos-x64.dmg"
    sha256 "b072d3f5162f4e40f9d96ab02951217e350f5ef929d30183b7d7e79c272c8a14"
  else
    url "https://github.com/abrignoni/ALEAPP/releases/download/v2026.5.3/ALEAPP-2026.5.3-macos-arm64.dmg"
    sha256 "fecf01aa16f4ca1c4c866e2f3507e8878ec55143c2de7036a9b9921873a4a96a"
  end

  name "ALEAPP"
  desc "Digital forensics tool for parsing Android backup files, images, and artifacts"
  homepage "https://github.com/abrignoni/ALEAPP"

  app "ALEAPP.app"
  binary "#{appdir}/ALEAPP.app/Contents/MacOS/aleapp"
end
