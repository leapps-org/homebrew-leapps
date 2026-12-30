cask "rleapp" do
  version "v2026.5.2"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/RLEAPP/releases/download/v2026.5.2/RLEAPP-2026.5.2-macos-x64.dmg"
    sha256 "64793439904130fc195ae3b7a4f2d6526c708886d670d09c283b49861de466c0"
  else
    url "https://github.com/abrignoni/RLEAPP/releases/download/v2026.5.2/RLEAPP-2026.5.2-macos-arm64.dmg"
    sha256 "e0fba1ec05ec4fb906e364053e58ca3f077d7f1e7f012a887df9cf5484efe3b9"
  end

  name "RLEAPP"
  desc "Digital forensics tool for parsing service provider warrant or data return files"
  homepage "https://github.com/abrignoni/RLEAPP"

  app "RLEAPP.app"
  binary "#{appdir}/RLEAPP.app/Contents/MacOS/rleapp"
end
