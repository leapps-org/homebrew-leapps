cask "dleapp" do
  version "v2026.5.1"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/DLEAPP/releases/download/v2026.5.1/DLEAPP-2026.5.1-macos-x64.dmg"
    sha256 "e18d5c43954ac63db5b4e308dd65db76195e441ab04258f9c1bd66d3ede175a3"
  else
    url "https://github.com/abrignoni/DLEAPP/releases/download/v2026.5.1/DLEAPP-2026.5.1-macos-arm64.dmg"
    sha256 "8da02e22529f9a2e108470eab1569beb806a42996078eb21541fb769a919cf90"
  end

  name "DLEAPP"
  desc "Digital forensics tool for parsing desktop operating system artifacts"
  homepage "https://github.com/abrignoni/DLEAPP"

  app "DLEAPP.app"
  binary "#{appdir}/DLEAPP.app/Contents/MacOS/dleapp"
end
