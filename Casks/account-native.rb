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

  zap trash: [
    "~/Library/Application Support/AccountNative/preferences.json",
    "~/Library/Application Support/AccountNative/identity-labels.json",
  ]

  caveats <<~EOS
    Account Native is an open-source ad-hoc signed build (not Apple notarized).
    Install with `--no-quarantine` to avoid macOS Gatekeeper blocking the first launch:
      brew install --cask --no-quarantine nerkeler/tap/account-native

    If already installed without `--no-quarantine`, run once:
      xattr -cr "/Applications/Account Native.app"
  EOS
end
