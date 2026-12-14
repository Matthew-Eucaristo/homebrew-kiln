class Kiln < Formula
  desc "Rust agent harness: terminal UI, native provider features, open standards"
  homepage "https://github.com/Matthew-Eucaristo/homebrew-kiln"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Matthew-Eucaristo/homebrew-kiln/releases/download/v0.1.0/kiln-0.1.0-macos-arm64.tar.gz"
      sha256 "4233b678732cecfa3a8aae38ee6c016e3782fb36ade4f63c40ccf5b769ed025d"
    end
  end

  def install
    bin.install "kiln"
  end

  test do
    assert_match "kiln 0.1.0", shell_output("#{bin}/kiln --version")
  end
end
