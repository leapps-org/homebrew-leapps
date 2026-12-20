cask "aleapp" do
  version "v2026.5.1"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/ALEAPP/releases/download/v2026.5.1/ALEAPP-2026.5.1-macos-x64.dmg"
    sha256 "d1420b72db4a8ae6927e07bf00d687adc2429ba791bf8fb471b39fec3944c87b"
  else
    url "https://github.com/abrignoni/ALEAPP/releases/download/v2026.5.1/ALEAPP-2026.5.1-macos-arm64.dmg"
    sha256 "bf63bc872f9ccc7b99462d90df96d8232867368a07175d845ae08078b56b9497"
  end

  name "ALEAPP"
  desc "Digital forensics tool for parsing Android backup files, images, and artifacts"
  homepage "https://github.com/abrignoni/ALEAPP"

  app "ALEAPP.app"
  binary "#{appdir}/ALEAPP.app/Contents/MacOS/aleapp"
end
