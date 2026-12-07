# frozen_string_literal: true

cask "dashyear" do
  version "1.2.0"
  sha256 "3ee9e91c68bc2fbd330e85c53ad9e8935b484743b69a92a7eb19aa3a7198d17a"

  url "https://github.com/Powerbeat/Dashyear-Releases/releases/download/#{version}/Dashyear_#{version}_universal.dmg"
  name "Dashyear"
  desc "Review Tesla dashcam and Sentry footage on a map"
  homepage "https://github.com/Powerbeat/Dashyear-Releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Dashyear.app"

  zap trash: [
    "~/Library/Application Support/ai.powerbeat.dashyear",
    "~/Library/Caches/ai.powerbeat.dashyear",
    "~/Library/HTTPStorages/ai.powerbeat.dashyear",
    "~/Library/Preferences/ai.powerbeat.dashyear.plist",
    "~/Library/Saved Application State/ai.powerbeat.dashyear.savedState",
    "~/Library/WebKit/ai.powerbeat.dashyear",
  ]
end
