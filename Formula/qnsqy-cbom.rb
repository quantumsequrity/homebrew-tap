# Formula for Homebrew on macOS and Linux. scripts/build-release.sh fills in the
# words between two signs % from the release that it built.
class QnsqyCbom < Formula
  desc "Lists the cryptography in files as a CBOM, offline"
  homepage "https://github.com/quantumsequrity/qnsqy-cbom"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.2.1/qnsqy-cbom-1.2.1-macos-aarch64.tar.gz"
      sha256 "026cf8af9a840618d8c4a029e1a273f31343dcb1e2386636db5f83993a08ef50"
    end
    on_intel do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.2.1/qnsqy-cbom-1.2.1-macos-x86_64.tar.gz"
      sha256 "c285d737fce134f5344f8984c7b517825632e4ad8028332ce9743f963752db60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.2.1/qnsqy-cbom-1.2.1-linux-aarch64.tar.gz"
      sha256 "64a799cd8759a86a90d356c2726b7ab613879e1e1edf345139e45572a55e390f"
    end
    on_intel do
      url "https://github.com/quantumsequrity/qnsqy-cbom/releases/download/v1.2.1/qnsqy-cbom-1.2.1-linux-x86_64.tar.gz"
      sha256 "e7b4997bb8a77fa1ff2a42b660ad99077deec865573ecf4a9b067a36d12705c3"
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
