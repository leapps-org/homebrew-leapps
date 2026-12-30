cask "vleapp" do
  version "v2026.5.2"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/VLEAPP/releases/download/v2026.5.2/VLEAPP-2026.5.2-macos-x64.dmg"
    sha256 "082de76ee69612d45e9ed8866eb5afd4d9edf5811d14fa86a265f5aa068088ac"
  else
    url "https://github.com/abrignoni/VLEAPP/releases/download/v2026.5.2/VLEAPP-2026.5.2-macos-arm64.dmg"
    sha256 "a066d09fc360c3d82880ed709f2bcd82257a45254a46e974edf5a92d4c82c69a"
  end

  name "VLEAPP"
  desc "Digital forensics tool for parsing vehicle infotainment system backup files, images, and artifacts"
  homepage "https://github.com/abrignoni/VLEAPP"

  app "VLEAPP.app"
  binary "#{appdir}/VLEAPP.app/Contents/MacOS/vleapp"
end
