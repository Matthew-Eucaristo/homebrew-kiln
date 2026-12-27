class Kiln < Formula
  desc "Terminal coding agent with isolated proposals, checks and reversible edits"
  homepage "https://github.com/Matthew-Eucaristo/homebrew-kiln"
  url "https://github.com/Matthew-Eucaristo/homebrew-kiln/releases/download/v0.4.0/kiln-0.4.0-macos-arm64.tar.gz"
  sha256 "9a34f314c228332d0b5b3b56ea556e1d314ba3cb7ecf6f5b1d565b3b4e887bcb"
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
    search = JSON.parse(shell_output("#{bin}/kiln web --provider openai --model gpt-6-luna " \
                                     "--site example.org --dry-run --json 'Find the release notes'"))
    assert_equal true, search.dig("answer", "dry_run")
    assert_equal "example.org", search.dig("web", "site")
    assert_equal 0, search.dig("web", "calls")
    assert_equal 1, search.dig("web", "max_calls")
    assert_equal "hello\n", (testpath/"hello.txt").read
  end
end
