# SPDX-License-Identifier: GPL-3.0-or-later
cask "keyvi" do
  version "1.0.2"
  sha256 "3a227654c25c50658aa6aa096ad20e978044c8c8d9142738a2b7d156ae402a88"

  url "https://keyvi.kal.vn/download/keyvi-1.0.2.dmg"
  name "KeyVi"
  desc "Vietnamese input method (Telex and VNI)"
  homepage "https://keyvi.kal.vn/"

  livecheck do
    url "https://keyvi.kal.vn/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "KeyVi.app"

  zap trash: [
    "~/Library/Application Support/KeyVi",
    "~/Library/Logs/KeyVi",
    "~/Library/Preferences/vn.kal.keyvi.plist",
    "~/Library/Caches/vn.kal.keyvi",
    "~/Library/HTTPStorages/vn.kal.keyvi",
    "~/Library/HTTPStorages/vn.kal.keyvi.binarycookies",
    "~/Library/Saved Application State/vn.kal.keyvi.savedState",
  ]
end
