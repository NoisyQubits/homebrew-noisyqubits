cask "tidylater" do
  version "1.0.0"
  sha256 "a26f3efaec1bbabcbd25e6a2c58fb3cf7d9eb147d703c202a7ce9253a5cd6d8a"

  url "https://github.com/NoisyQubits/TidyLater/releases/download/v#{version}/TidyLater-#{version}.zip"
  name "TidyLater"
  desc "Menu bar app that renames and files downloads after a while"
  homepage "https://github.com/NoisyQubits/TidyLater"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "TidyLater.app"

  uninstall quit: "io.github.noisyqubits.tidylater"

  zap trash: [
    "~/Library/Application Support/TidyLater",
    "~/Library/Preferences/io.github.noisyqubits.tidylater.plist",
  ]

  caveats <<~EOS
    TidyLater runs in the menu bar. Launch it with:
      open -a TidyLater

    It needs Apple Intelligence, and asks once for access to your Downloads folder.

    The app is ad hoc signed and is not notarized. If macOS blocks the first
    launch, allow it in System Settings > Privacy & Security > Open Anyway.
  EOS
end
