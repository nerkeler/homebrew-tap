cask "account-native" do
  version "1.0.0"
  sha256 "05668651f385b0116acf32cbfc2b1222641560e2dafaaf13cb22d72698de7c9f"

  url "https://github.com/nerkeler/account-native/releases/download/v#{version}/Account-Native-arm64.dmg"
  name "Account Native"
  desc "Native offline-first password manager for Apple Silicon macOS"
  homepage "https://github.com/nerkeler/account-native"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Account Native.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Account Native.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/AccountNative/preferences.json",
    "~/Library/Application Support/AccountNative/identity-labels.json",
    "~/Library/Application Support/AccountNative/identity-profiles.json",
  ]

  caveats <<~EOS
    Account Native is an open-source ad-hoc signed build (not Apple notarized).
    If macOS Gatekeeper blocks the first launch, run once:
      xattr -cr "/Applications/Account Native.app"
  EOS
end
