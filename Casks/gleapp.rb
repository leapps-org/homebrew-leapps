cask "gleapp" do
  version "v2026.5.10"

  if Hardware::CPU.intel?
    url "https://github.com/abrignoni/GLEAPP/releases/download/v2026.5.10/GLEAPP-2026.5.10-macos-x64.dmg"
    sha256 "6aba58e784f2845729a97d405428f847c691cf3704d6c4bd87a9ed699aded090"
  else
    url "https://github.com/abrignoni/GLEAPP/releases/download/v2026.5.10/GLEAPP-2026.5.10-macos-arm64.dmg"
    sha256 "82afef6675567e0472eb72cf934b2ed01a3a963a087bb8ddb8bf372ca1e68e15"
  end

  name "GLEAPP"
  desc "Image and video forensic triage toolkit"
  homepage "https://github.com/abrignoni/GLEAPP"

  app "GLEAPP.app"
  binary "#{appdir}/GLEAPP.app/Contents/MacOS/GLEAPP", target: "gleapp"
end
