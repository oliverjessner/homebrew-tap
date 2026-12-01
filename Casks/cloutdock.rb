# frozen_string_literal: true

cask "cloutdock" do
  version "0.1.0"
  sha256 "eee63436d3f626fb2f9afca6fb0f01dc8c33b769298d4d92b47d2ce6f4533069"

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
