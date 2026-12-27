class Kiln < Formula
  desc "Terminal coding agent with isolated proposals, checks and reversible edits"
  homepage "https://github.com/Matthew-Eucaristo/homebrew-kiln"
  url "https://github.com/Matthew-Eucaristo/homebrew-kiln/releases/download/v0.2.0/kiln-0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "9b36e66bdddb859c349b6a1f4a8cecea1b099a21e9d27ece2aa787d722958f2f"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "kiln"
    pkgshare.install "licenses"
  end

  test do
    assert_match "kiln #{version}", shell_output("#{bin}/kiln --version")
    system "/usr/bin/git", "init", "-q"
    (testpath/"hello.txt").write "hello\n"
    system "/usr/bin/git", "add", "hello.txt"
    output = shell_output("#{bin}/kiln run --dry-run --json 'Inspect hello.txt'")
    preview = JSON.parse(output)
    assert_equal 1, preview.fetch("files")
    assert_equal false, preview.fetch("remote")
    assert_equal "hello\n", (testpath/"hello.txt").read
  end
end
