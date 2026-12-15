class Kiln < Formula
  desc "Rust agent harness: terminal UI, native provider features, open standards"
  homepage "https://github.com/Matthew-Eucaristo/homebrew-kiln"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Matthew-Eucaristo/homebrew-kiln/releases/download/v0.1.3/kiln-0.1.3-macos-arm64.tar.gz"
      sha256 "9f7fd8f8bfe063de38d3972263cc2e5756b6b528c9d19a022a0385197013fd59"
    end
  end

  def install
    bin.install "kiln"
  end

  test do
    assert_match "kiln 0.1.3", shell_output("#{bin}/kiln --version")
  end
end
