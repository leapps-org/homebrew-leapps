cask "dleapp" do
  version "v2026.5.3"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/DLEAPP/releases/download/v2026.5.3/DLEAPP-2026.5.3-macos-x64.dmg"
    sha256 "4adda3b66ffe5fc207194821cb901a86500d40fb6e585b7a3b3839d49cb293f4"
  else
    url "https://github.com/abrignoni/DLEAPP/releases/download/v2026.5.3/DLEAPP-2026.5.3-macos-arm64.dmg"
    sha256 "b4a08a48ce79614dc79760e54026d9c1d6c4de6937ac1b9fbde0d6631d250643"
  end

  name "DLEAPP"
  desc "Digital forensics tool for parsing desktop operating system artifacts"
  homepage "https://github.com/abrignoni/DLEAPP"

  app "DLEAPP.app"
  binary "#{appdir}/DLEAPP.app/Contents/MacOS/dleapp"
end
