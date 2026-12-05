# Homebrew formula for Asterism.
#
# Asterism is a source-only build that requires Xcode and XcodeGen.
# Install with:  brew install --HEAD NoisyQubits/noisyqubits/asterism
class Asterism < Formula
  desc "Private macOS vault for banks, cards, passwords and IDs"
  homepage "https://github.com/NoisyQubits/asterism"
  license "MIT"
  head "https://github.com/NoisyQubits/asterism.git", branch: "main"

  depends_on xcode: ["16.0", :build]
  depends_on "xcodegen" => :build
  depends_on macos: :sequoia

  def install
    system "xcodegen", "generate"
    # Homebrew builds inside sandbox-exec, and macOS refuses a nested sandbox, so swiftc's own
    # sandbox for macro plugins fails ("swift-plugin-server produced malformed response" on every
    # @State). -disable-sandbox turns off only that inner sandbox; Homebrew's still applies.
    # DerivedData stays in the build directory because Homebrew's sandbox blocks writes to ~/Library.
    # Ad hoc signing keeps the app's sandbox entitlements (no Apple Developer account needed).
    # No injected get-task-allow: debuggers must not attach to a password vault.
    xcodebuild "-project", "BankVault.xcodeproj",
               "-scheme", "BankVault",
               "-configuration", "Release",
               "-destination", "generic/platform=macOS",
               "-derivedDataPath", buildpath/"DerivedData",
               "ONLY_ACTIVE_ARCH=NO",
               "CODE_SIGN_IDENTITY=-",
               "CODE_SIGN_STYLE=Manual",
               "CODE_SIGN_INJECT_BASE_ENTITLEMENTS=NO",
               "DEVELOPMENT_TEAM=",
               "OTHER_SWIFT_FLAGS=$(inherited) -Xfrontend -disable-sandbox",
               "build"
    (prefix/"Applications").install buildpath/"DerivedData/Build/Products/Release/Asterism.app"
  end

  def caveats
    <<~EOS
      Asterism was installed to:
        #{opt_prefix}/Applications/Asterism.app

      To add it to your Applications folder run:
        ln -sf "#{opt_prefix}/Applications/Asterism.app" ~/Applications/Asterism.app

      If macOS quarantines the app (ad hoc signed local build), remove the flag with:
        sudo xattr -rd com.apple.quarantine "#{opt_prefix}/Applications/Asterism.app"

      Requires a Mac with Touch ID and macOS 15 (Sequoia) or later.
    EOS
  end

  test do
    assert_predicate opt_prefix/"Applications/Asterism.app", :directory?
  end
end
