class Kiln < Formula
  desc "Rust agent harness: terminal UI, native provider features, open standards"
  homepage "https://github.com/Matthew-Eucaristo/homebrew-kiln"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Matthew-Eucaristo/homebrew-kiln/releases/download/v0.1.2/kiln-0.1.2-macos-arm64.tar.gz"
      sha256 "7d7bc8eb6748b2497adda5773fa32d0b48abdd04a329bc34cd11d99616f96a60"
    end
  end

  def install
    bin.install "kiln"
  end

  test do
    assert_match "kiln 0.1.2", shell_output("#{bin}/kiln --version")
  end
end
