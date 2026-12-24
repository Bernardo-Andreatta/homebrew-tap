class ClaudeTokens < Formula
  include Language::Python::Virtualenv

  desc "Live terminal TUI tracking Claude Code token usage and cost estimates"
  homepage "https://github.com/Bernardo-Andreatta/terminal-claude-token-usage"
  url "https://github.com/Bernardo-Andreatta/terminal-claude-token-usage/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "43bbc995e0a17cac01f262d59fde12967c00f46ed218e12bc7cb66d6d27d534b"
  license "MIT"
  head "https://github.com/Bernardo-Andreatta/terminal-claude-token-usage.git", branch: "main"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
    bin.install_symlink Dir[libexec/"bin/claude-tokens*"]
  end

  test do
    assert_predicate bin/"claude-tokens", :exist?
  end
end
