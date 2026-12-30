cask "dleapp" do
  version "v2026.5.2"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/DLEAPP/releases/download/v2026.5.2/DLEAPP-2026.5.2-macos-x64.dmg"
    sha256 "9bc3f231a21a3217131e1d9b834ee64ec7bb405cf0758883d8c15458d6b2fb44"
  else
    url "https://github.com/abrignoni/DLEAPP/releases/download/v2026.5.2/DLEAPP-2026.5.2-macos-arm64.dmg"
    sha256 "a4e84ef12c151f3345ecc327abbcc0b2e29a50f4a0edec42e354aebbad0aad4a"
  end

  name "DLEAPP"
  desc "Digital forensics tool for parsing desktop operating system artifacts"
  homepage "https://github.com/abrignoni/DLEAPP"

  app "DLEAPP.app"
  binary "#{appdir}/DLEAPP.app/Contents/MacOS/dleapp"
end
