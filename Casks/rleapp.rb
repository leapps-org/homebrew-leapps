cask "rleapp" do
  version "v2026.5.3"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/RLEAPP/releases/download/v2026.5.3/RLEAPP-2026.5.3-macos-x64.dmg"
    sha256 "95710d130dce3ea8578dd5389d6f69298e4bbcca7d761c1df0f6a3bee31c3aa6"
  else
    url "https://github.com/abrignoni/RLEAPP/releases/download/v2026.5.3/RLEAPP-2026.5.3-macos-arm64.dmg"
    sha256 "6912152c82ae4235449d6dcdf47d3eaa09b64d800957efc9843db3c21028e036"
  end

  name "RLEAPP"
  desc "Digital forensics tool for parsing service provider warrant or data return files"
  homepage "https://github.com/abrignoni/RLEAPP"

  app "RLEAPP.app"
  binary "#{appdir}/RLEAPP.app/Contents/MacOS/rleapp"
end
