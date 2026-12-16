class Kiln < Formula
  desc "Rust agent harness: terminal UI, native provider features, open standards"
  homepage "https://github.com/Matthew-Eucaristo/homebrew-kiln"
  version "0.1.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Matthew-Eucaristo/homebrew-kiln/releases/download/v0.1.4/kiln-0.1.4-macos-arm64.tar.gz"
      sha256 "de279baef5c6d8c92f6913340fe81edac6ab012184b5d4a28fa0dd9737c64c6f"
    end
  end

  def install
    bin.install "kiln"
  end

  test do
    assert_match "kiln 0.1.4", shell_output("#{bin}/kiln --version")
  end
end
