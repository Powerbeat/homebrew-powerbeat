# frozen_string_literal: true

cask "dashyear" do
  version "1.3.0"
  sha256 "b1c92314582310f0e274b57140dd23de8e132ae6b5fa30e0627debc5e98f040b"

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
