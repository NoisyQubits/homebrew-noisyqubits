# Homebrew formula for Asterism.
#
# Asterism is a source-only build that requires Xcode and XcodeGen.
# Install with:  brew install --HEAD NoisyQubits/noisyqubits/asterism
class Asterism < Formula
  desc "Private macOS vault for banks, cards, passwords and IDs"
  homepage "https://github.com/NoisyQubits/asterism"
  license "MIT"
  head "https://github.com/NoisyQubits/asterism.git", branch: "main"

  depends_on "xcodegen" => :build
  depends_on :macos => :sequoia
  depends_on :xcode => ["16.0", :build]

  def install
    system "xcodegen", "generate"
    system "xcodebuild",
           "-scheme", "BankVault",
           "-configuration", "Release",
           "-destination", "platform=macOS",
           "ONLY_ACTIVE_ARCH=NO",
           "CODE_SIGN_IDENTITY=-",
           "CODE_SIGNING_ALLOWED=NO",
           "CONFIGURATION_BUILD_DIR=#{buildpath}/build"
    (prefix/"Applications").mkpath
    (prefix/"Applications").install "build/BankVault.app" => "Asterism.app"
  end

  def caveats
    <<~EOS
      Asterism was installed to:
        #{opt_prefix}/Applications/Asterism.app

      To add it to your Applications folder run:
        ln -sf "#{opt_prefix}/Applications/Asterism.app" ~/Applications/Asterism.app

      If macOS quarantines the app (unsigned local build), remove the flag with:
        sudo xattr -rd com.apple.quarantine "#{opt_prefix}/Applications/Asterism.app"

      Requires a Mac with Touch ID and macOS 15 (Sequoia) or later.
    EOS
  end

  test do
    assert_predicate opt_prefix/"Applications/Asterism.app", :directory?
  end
end
