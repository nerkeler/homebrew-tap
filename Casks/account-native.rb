cask "account-native" do
  version "1.1.1"
  sha256 "0652809aa05c582e47e9d9c88e9d3f0e7bc703c9961ecfd565e21cdb5479f431"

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
