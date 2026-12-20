cask "portvolt" do
  version "1.0"
  sha256 "53b024668ac36eafeef6aa37c05dc49e199a769d83d06f5c4284918e1d2a818e"

  url "https://downloads.syrens.dev/PortVolt-#{version}.dmg"
  name "PortVolt"
  desc "Native macOS menu bar utility for local dev ports, Docker containers, and crash logs"
  homepage "https://portvolt.syrens.dev/"

  depends_on macos: ">= :sonoma"

  app "PortVolt.app"

  zap trash: [
    "~/Library/Preferences/com.syrens.portvolt.plist",
    "/tmp/portvolt-*",
  ]
end
