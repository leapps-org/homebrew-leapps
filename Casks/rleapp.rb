cask "rleapp" do
  version "v2026.5.1"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/RLEAPP/releases/download/v2026.5.1/RLEAPP-2026.5.1-macos-x64.dmg"
    sha256 "bd2dcdb3e2bae9d4398b5d098ae1ab0099b20eb0097a382c8c1c419167c6e298"
  else
    url "https://github.com/abrignoni/RLEAPP/releases/download/v2026.5.1/RLEAPP-2026.5.1-macos-arm64.dmg"
    sha256 "a3b8bedb412081b030184b8e4e78edd22b3ab6ab56758dde50b8b5aa4ea8e686"
  end

  name "RLEAPP"
  desc "Digital forensics tool for parsing service provider warrant or data return files"
  homepage "https://github.com/abrignoni/RLEAPP"

  app "RLEAPP.app"
  binary "#{appdir}/RLEAPP.app/Contents/MacOS/rleapp"
end
