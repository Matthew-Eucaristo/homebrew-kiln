class Kiln < Formula
  desc "Rust agent harness: terminal UI, native provider features, open standards"
  homepage "https://github.com/Matthew-Eucaristo/homebrew-kiln"
  version "0.1.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Matthew-Eucaristo/homebrew-kiln/releases/download/v0.1.6/kiln-0.1.6-macos-arm64.tar.gz"
      sha256 "c204de917df62153baf5a57e588b5051bc83f493396903bfc8da584fb5f738ac"
    end
  end

  def install
    bin.install "kiln"
  end

  test do
    assert_match "kiln 0.1.6", shell_output("#{bin}/kiln --version")
  end
end
