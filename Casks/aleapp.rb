cask "aleapp" do
  version "v2026.5.2"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/ALEAPP/releases/download/v2026.5.2/ALEAPP-2026.5.2-macos-x64.dmg"
    sha256 "efcb8b8aa043b7ba50e24d0f26c804141feac1fdb7d089aad9ef3a3f5eb1daa6"
  else
    url "https://github.com/abrignoni/ALEAPP/releases/download/v2026.5.2/ALEAPP-2026.5.2-macos-arm64.dmg"
    sha256 "0a385023db10ce90d90c78507c6bcb541e469d528571c4745dbee728dfb9fc76"
  end

  name "ALEAPP"
  desc "Digital forensics tool for parsing Android backup files, images, and artifacts"
  homepage "https://github.com/abrignoni/ALEAPP"

  app "ALEAPP.app"
  binary "#{appdir}/ALEAPP.app/Contents/MacOS/aleapp"
end
