# Formula for Homebrew on Linux. scripts/build-release.sh fills in the words
# between two signs % from the release that it built.
class QnsqyCbom < Formula
  desc "Lists the cryptography in files as a CBOM, offline"
  homepage "https://github.com/quantumsequrity/qnsqy-cbom"
  url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v0.1.0/qnsqy-cbom-0.1.0-linux-x86_64.tar.gz"
  version "0.1.0"
  sha256 "07826fda400fb572ba564337503b38306f359fb0d43bfd615825aabbdebd45c1"
  license "Apache-2.0"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v0.1.0/qnsqy-cbom-0.1.0-linux-aarch64.tar.gz"
      sha256 "cda4b844ce4dbbdd4fbcf7972fe10b92a8b052c4604f3140c65df36648aa4d78"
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
