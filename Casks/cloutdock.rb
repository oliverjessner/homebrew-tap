# frozen_string_literal: true

cask "cloutdock" do
  version "0.3.0"
  sha256 "796c8eb26d8b0fba319bab5b1956832519e63dcc4c8e24513d9d75356fdf33f8"

  url "https://github.com/oliverjessner/CloutDock/releases/download/v#{version}/CloutDock-#{version}-arm64.dmg"
  name "CloutDock"
  desc "Social audience counts in your menu bar"
  homepage "https://github.com/oliverjessner/CloutDock"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CloutDock.app"

  uninstall quit: "at.oliverjessner.cloutdock"

  zap trash: [
    "~/Library/Application Support/CloutDock",
    "~/Library/Preferences/at.oliverjessner.cloutdock.plist",
  ]
end
