# SPDX-License-Identifier: GPL-3.0-or-later
cask "keyvi" do
  version "1.0.1"
  sha256 "574a27e823a6c3e7c4957e8b841d9aa89bedbae50d1877a3149a6053e42061be"

  url "https://keyvi.kal.vn/download/keyvi-1.0.1.dmg"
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
