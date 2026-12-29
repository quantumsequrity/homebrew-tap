# Formula for Homebrew on macOS and Linux. scripts/build-release.sh fills in the
# words between two signs % from the release that it built.
class QnsqyCbom < Formula
  desc "Lists the cryptography in files as a CBOM, offline"
  homepage "https://github.com/quantumsequrity/qnsqy-cbom"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.1.0/qnsqy-cbom-1.1.0-macos-aarch64.tar.gz"
      sha256 "854b611cf9d20598b8d51a0c2fffa9bd4ccb4239048ca45cb9768f29a1c821a5"
    end
    on_intel do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.1.0/qnsqy-cbom-1.1.0-macos-x86_64.tar.gz"
      sha256 "b434f4b21027826c03d08f313ef8b19804f499242c06973ae0eb05dc00ca973e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.1.0/qnsqy-cbom-1.1.0-linux-aarch64.tar.gz"
      sha256 "b7fc393c107d9e1c16f1428bd92c0809f39651e33646820e70266836d58fd79d"
    end
    on_intel do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.1.0/qnsqy-cbom-1.1.0-linux-x86_64.tar.gz"
      sha256 "a0abfdfa132a7ecd033b436d0a1970b2e708a6122f04b6fe838281bd02fc4ab0"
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
