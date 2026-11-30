# frozen_string_literal: true

cask "dashyear" do
  version "1.0.0"
  sha256 "1458133b620fc3e34c8fc78893a1d1e4291d4ad4e289a49b5d29498a2c3881f4"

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
