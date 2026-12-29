cask "account-native" do
  version "1.1.0"
  sha256 "7e0684d09c3e6c7d4358b5455988cc8f3bea642f9d62c5b3fd8b7e0a5cc164a5"

  url "https://github.com/nerkeler/account-native/releases/download/v#{version}/Account-Native-arm64.dmg"
  name "Account Native"
  desc "Native offline-first password manager for Apple Silicon macOS"
  homepage "https://github.com/nerkeler/account-native"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Account Native.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Account Native.app"],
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
