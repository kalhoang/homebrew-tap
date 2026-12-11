# SPDX-License-Identifier: GPL-3.0-or-later
cask "keyvi" do
  version "1.1.1"
  sha256 "f449f893da9e072c708f0fb5d4dca41abf596679eab0427ffffa69bd2747b783"

  url "https://keyvi.kal.vn/download/keyvi-1.1.1.dmg"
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
