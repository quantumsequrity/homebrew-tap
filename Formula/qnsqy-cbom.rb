# Formula for Homebrew on Linux. scripts/build-release.sh fills in the words
# between two signs % from the release that it built.
class QnsqyCbom < Formula
  desc "Lists the cryptography in files as a CBOM, offline"
  homepage "https://github.com/quantumsequrity/qnsqy-cbom"
  url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.0.0/qnsqy-cbom-1.0.0-linux-x86_64.tar.gz"
  sha256 "9ef9a06ac8174795a8bfaea3457b003979c8e4ad8d5cd0ef0e019124f9df9c77"
  license "Apache-2.0"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.0.0/qnsqy-cbom-1.0.0-linux-aarch64.tar.gz"
      sha256 "bf1dde05c9ba1a681a905162d3516fd4f23197349be185d7ff9cacb53db83e28"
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
