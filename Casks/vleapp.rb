cask "vleapp" do
  version "v2026.5.3"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/VLEAPP/releases/download/v2026.5.3/VLEAPP-2026.5.3-macos-x64.dmg"
    sha256 "5b12de5e5a802df173e376b018f73817fad40363ef7b0c64f4c95f892ebda8b7"
  else
    url "https://github.com/abrignoni/VLEAPP/releases/download/v2026.5.3/VLEAPP-2026.5.3-macos-arm64.dmg"
    sha256 "503c15e2f02ee9c6d09df2274d81247275ae6cb6652f4513e141cba3fef6828e"
  end

  name "VLEAPP"
  desc "Digital forensics tool for parsing vehicle infotainment system backup files, images, and artifacts"
  homepage "https://github.com/abrignoni/VLEAPP"

  app "VLEAPP.app"
  binary "#{appdir}/VLEAPP.app/Contents/MacOS/vleapp"
end
