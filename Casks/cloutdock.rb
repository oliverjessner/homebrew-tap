# frozen_string_literal: true

cask "cloutdock" do
  version "0.2.0"
  sha256 "d606b03562be8005a7f45ec9a15d407733cb3f496bcba91528e0e7ecd07e7a4a"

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
