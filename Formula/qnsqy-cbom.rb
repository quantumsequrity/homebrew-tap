# Formula for Homebrew on macOS and Linux. scripts/build-release.sh fills in the
# words between two signs % from the release that it built.
class QnsqyCbom < Formula
  desc "Lists the cryptography in files as a CBOM, offline"
  homepage "https://github.com/quantumsequrity/qnsqy-cbom"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.2.0/qnsqy-cbom-1.2.0-macos-aarch64.tar.gz"
      sha256 "e009a99428981cd764d7640a06f5535f2b75d301812355cb5c3b9de0a8d427f3"
    end
    on_intel do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.2.0/qnsqy-cbom-1.2.0-macos-x86_64.tar.gz"
      sha256 "884304e69c9bd9bd7e2f432033b38416544f01411336e2d13fd1b310ce0ddacb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.2.0/qnsqy-cbom-1.2.0-linux-aarch64.tar.gz"
      sha256 "022b4a124c4fa23f5f8574a6c33b9df8668cce1e98b09b638da9526cf4faca8f"
    end
    on_intel do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.2.0/qnsqy-cbom-1.2.0-linux-x86_64.tar.gz"
      sha256 "307f3950d947d11b5547bb4abc7be6e6a8366344c933adf94c7daf3fb3ee8410"
    end
  end

  def install
    bin.install "qnsqy-cbom"
    man1.install "qnsqy-cbom.1"
    bash_completion.install "completions/qnsqy-cbom.bash" => "qnsqy-cbom"
    zsh_completion.install "completions/_qnsqy-cbom"
    fish_completion.install "completions/qnsqy-cbom.fish"
    doc.install "README.md", "NOTICE", "THIRD-PARTY-LICENSES.txt", "docs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qnsqy-cbom --version")
  end
end
