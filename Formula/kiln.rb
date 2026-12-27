class Kiln < Formula
  desc "Terminal coding agent with isolated proposals, checks and reversible edits"
  homepage "https://github.com/Matthew-Eucaristo/homebrew-kiln"
  url "https://github.com/Matthew-Eucaristo/homebrew-kiln/releases/download/v0.3.0/kiln-0.3.0-macos-arm64.tar.gz"
  sha256 "3f44c43bdd210c080a2f7efd1081d1ef1e3634eb5c506bbaa9547193fa602d0b"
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
    plan = JSON.parse(shell_output("#{bin}/kiln run --plan --dry-run --json 'Explain hello.txt'"))
    assert_equal true, plan.fetch("plan")
    answer = JSON.parse(shell_output("#{bin}/kiln ask --dry-run --json 'Explain a shell pipeline'"))
    assert_equal true, answer.fetch("dry_run")
    assert_equal "hello\n", (testpath/"hello.txt").read
  end
end
