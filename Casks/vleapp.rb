cask "vleapp" do
  version "v2026.5.1"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/VLEAPP/releases/download/v2026.5.1/VLEAPP-2026.5.1-macos-x64.dmg"
    sha256 "db0cdbf00d20ec22148fa4c872f576016ea493a902acf003846177bc5c84f398"
  else
    url "https://github.com/abrignoni/VLEAPP/releases/download/v2026.5.1/VLEAPP-2026.5.1-macos-arm64.dmg"
    sha256 "93ff6c8422c423dca90eb05de31f37390bcc556f0c2239f5e8598ca1af2a2f52"
  end

  name "VLEAPP"
  desc "Digital forensics tool for parsing vehicle infotainment system backup files, images, and artifacts"
  homepage "https://github.com/abrignoni/VLEAPP"

  app "VLEAPP.app"
  binary "#{appdir}/VLEAPP.app/Contents/MacOS/vleapp"
end
