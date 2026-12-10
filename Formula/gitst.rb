# typed: false
# frozen_string_literal: true

# This formula is regenerated automatically by the release workflow in
# dfallman/gitst (.github/workflows/release.yml) on every tagged release.
class Gitst < Formula
  desc "Live, glanceable git status TUI for small terminal panes"
  homepage "https://github.com/dfallman/gitst"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/gitst/releases/download/0.2.2/gitst-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "8fd539f5ae1c8fc446893fd95d384afd2b130990d699857bfd1babf71c90ef9b"
    else
      url "https://github.com/dfallman/gitst/releases/download/0.2.2/gitst-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "5e1092fe05306e0253c5e3c27e182166f734159bc07cb7b8f71c9033020cb1f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/gitst/releases/download/0.2.2/gitst-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2a1019fc7825a0005c7c15c764fc9bb690e0056c1290e2625d464a9489047152"
    else
      url "https://github.com/dfallman/gitst/releases/download/0.2.2/gitst-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f9cbbaf5578f59699fa104128404b3046f12461c9f6709de2635f3f748b0aa36"
    end
  end

  def install
    bin.install "gitst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitst --version")
  end
end
