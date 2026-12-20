cask "lava" do
  version "v2026.1.4"

  if Hardware::CPU.intel?
    url "https://github.com/leapps-org/LAVA-releases/releases/download/v2026.1.4/LAVA-2026.1.4-macOS-Mac_Intel.dmg"
    sha256 "9e1b24449408c80296690ace48f067b0be4140b2a538211ee80a4f76243f2818"
  else
    url "https://github.com/leapps-org/LAVA-releases/releases/download/v2026.1.4/LAVA-2026.1.4-macOS-Apple_Silicon.dmg"
    sha256 "6b3d3c7120d085084ad5c690d97c063379982cea352c3ff0101589e48f4787f8"
  end

  name "LAVA"
  desc "LEAPP Artifact Viewer App for reviewing and exploring LEAPP output"
  homepage "https://github.com/leapps-org/LAVA-releases"

  app "LAVA.app"
end
