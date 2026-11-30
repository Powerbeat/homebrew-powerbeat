# frozen_string_literal: true

cask "dashyear" do
  version "1.0.0"
  sha256 "60515ae2f89caa33acf91ffbf745b2732640b6d2e5ff8ec4a41ebac5d2a92ce3"

  url "https://github.com/Powerbeat/Dashyear-Releases/releases/download/#{version}/Dashyear_#{version}_universal.dmg"
  name "Dashyear"
  desc "Review Tesla dashcam and Sentry footage on a map"
  homepage "https://github.com/Powerbeat/Dashyear-Releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Dashyear.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Dashyear.app"],
        writable_paths: ["Dashyear.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Application Support/ai.powerbeat.dashyear",
    "~/Library/Caches/ai.powerbeat.dashyear",
    "~/Library/HTTPStorages/ai.powerbeat.dashyear",
    "~/Library/Preferences/ai.powerbeat.dashyear.plist",
    "~/Library/Saved Application State/ai.powerbeat.dashyear.savedState",
    "~/Library/WebKit/ai.powerbeat.dashyear",
  ]
end
