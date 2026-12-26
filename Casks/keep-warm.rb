cask "keep-warm" do
  version "1.0.0"
  sha256 "6c8299b34da2ff9f2fb3db0a8e46a7e39aab8baa2d145d98b01ab9a66172f1f9"

  url "https://github.com/NoisyQubits/keep-my-mac-warm/releases/download/v#{version}/KeepWarm-#{version}.zip"
  name "Keep Warm"
  desc "Menu bar app that keeps the palm rest at a chosen temperature"
  homepage "https://github.com/NoisyQubits/keep-my-mac-warm"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Keep Warm.app"

  uninstall quit: "local.keepwarm"

  zap trash: "~/Library/Preferences/local.keepwarm.settings.plist"

  caveats <<~EOS
    Keep Warm runs in the menu bar. Launch it with:
      open -a "Keep Warm"

    "Match the weather" needs Location Services. The sliders work without it.

    The app is ad hoc signed and is not notarized. If macOS blocks the first
    launch, allow it in System Settings > Privacy & Security > Open Anyway.
  EOS
end
