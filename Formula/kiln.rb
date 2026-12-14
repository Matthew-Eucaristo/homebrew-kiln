class Kiln < Formula
  desc "Rust agent harness: terminal UI, native provider features, open standards"
  homepage "https://github.com/Matthew-Eucaristo/homebrew-kiln"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Matthew-Eucaristo/homebrew-kiln/releases/download/v0.1.1/kiln-0.1.1-macos-arm64.tar.gz"
      sha256 "3e1a137193470951c1b30ba5a05bb5a24c0f2af0994e1a3bf8888779d65076de"
    end
  end

  def install
    bin.install "kiln"
  end

  test do
    assert_match "kiln 0.1.1", shell_output("#{bin}/kiln --version")
  end
end
