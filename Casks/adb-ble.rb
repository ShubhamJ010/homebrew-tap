cask "adb-ble" do
  version "0.0.64"
  sha256 "23f50f717313c060444d2b372a673707ae4b196e7e49c8416975b6eb553a47f5"

  url "https://github.com/ShubhamJ010/adb-ble/releases/download/v#{version}/AdbBle.dmg"
  name "ADB BLE"
  desc "Menu bar companion for clipboard, alerts, media, and wireless ADB"
  homepage "https://github.com/ShubhamJ010/adb-ble"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "AdbBle.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-r", "-d", "com.apple.quarantine", "{{appdir}}/AdbBle.app"]
  end

  uninstall quit: "in.sj010.adbble.mac"

  zap trash: "~/Library/Preferences/in.sj010.adbble.mac.plist"

  caveats <<~EOS
    ADB BLE requires Bluetooth permission on macOS and bundles the signed Android APK for phone setup.
    Grant Bluetooth permission in:
      System Settings → Privacy & Security → Bluetooth
  EOS
end
