class Kiln < Formula
  desc "Rust agent harness: terminal UI, native provider features, open standards"
  homepage "https://github.com/Matthew-Eucaristo/homebrew-kiln"
  version "0.1.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Matthew-Eucaristo/homebrew-kiln/releases/download/v0.1.5/kiln-0.1.5-macos-arm64.tar.gz"
      sha256 "d70423e0595dae46f30c1db1dba9471e06d66db7b1318fdc72026ab528d60209"
    end
  end

  def install
    bin.install "kiln"
  end

  test do
    assert_match "kiln 0.1.5", shell_output("#{bin}/kiln --version")
  end
end
