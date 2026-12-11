# frozen_string_literal: true

cask "cloutdock" do
  version "0.3.1"
  sha256 "3c2390ae477aa7dc9f2831b4bc7d77ad4557c502d6e143929cb914ff1604ecd5"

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
