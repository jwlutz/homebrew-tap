class ClaudeOMeter < Formula
  desc "Native menu-bar meter for Claude Code and Codex usage"
  homepage "https://github.com/jwlutz/claude-o-meter"
  url "https://github.com/jwlutz/claude-o-meter/releases/download/v0.2.3/claude-o-meter-macos-arm64.tar.gz"
  version "0.2.3"
  sha256 "3670aa9517f50b8705e786ac28b3b171786115aa3f39bd457847d8288d103198"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    libexec.install "claude-o-meter"
    libexec.install "install.sh", "launch-agent.sh", "uninstall.sh"
    doc.install "README.md"
    bin.write_exec_script libexec/"claude-o-meter"
  end

  service do
    run [opt_libexec/"claude-o-meter"]
    keep_alive true
    process_type :interactive
    log_path var/"log/claude-o-meter.log"
    error_log_path var/"log/claude-o-meter.log"
  end

  def caveats
    <<~EOS
      Start Claude-o-Meter now and at login with:
        brew services start claude-o-meter

      Stop it with:
        brew services stop claude-o-meter

      On first launch, macOS may prompt for access to "Claude Safe Storage".
      Choose "Always Allow" so Claude-o-Meter can read Claude usage.

      Codex usage requires Codex.app to be installed and signed in.
    EOS
  end

  test do
    assert_predicate libexec/"claude-o-meter", :executable?
  end
end
