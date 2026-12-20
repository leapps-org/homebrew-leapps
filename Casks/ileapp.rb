cask "ileapp" do
  version "v2026.5.1"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/iLEAPP/releases/download/v2026.5.1/iLEAPP-2026.5.1-macos-x64.dmg"
    sha256 "23eb4ac78a4efcdef709692932b4b6fd83ce50175181b18c91fd42ec32e33f17"
  else
    url "https://github.com/abrignoni/iLEAPP/releases/download/v2026.5.1/iLEAPP-2026.5.1-macos-arm64.dmg"
    sha256 "6308ab2e10335240a03f3a7d3a92f7d75c8e324dfee4e7ed18ee8e6ce1380cf8"
  end

  name "iLEAPP"
  desc "Digital forensics tool for parsing iOS backup files, images, and artifacts"
  homepage "https://github.com/abrignoni/iLEAPP"

  app "iLEAPP.app"
  binary "#{appdir}/iLEAPP.app/Contents/MacOS/ileapp"
end
