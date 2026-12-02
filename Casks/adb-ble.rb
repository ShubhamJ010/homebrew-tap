cask "adb-ble" do
  version "0.0.50"
  sha256 "b709891efff966c25201e77ac25d39053d4540e9c489a2acaf18f313f6442528"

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
