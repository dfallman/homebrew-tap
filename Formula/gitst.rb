# typed: false
# frozen_string_literal: true

# This formula is regenerated automatically by the release workflow in
# dfallman/gitst (.github/workflows/release.yml) on every tagged release.
class Gitst < Formula
  desc "Live, glanceable git status TUI for small terminal panes"
  homepage "https://github.com/dfallman/gitst"
  version "0.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/gitst/releases/download/0.2.3/gitst-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "cd16a97bd16e255b4fbe519085941569fd7ae08876ad4de19421e8217cbced3c"
    else
      url "https://github.com/dfallman/gitst/releases/download/0.2.3/gitst-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "ecfbc9467e2b609907e559e7be2a577303c44d36d6b7d00c9d52c4392a263aef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/gitst/releases/download/0.2.3/gitst-0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de764054a71ef785d2e6cfdf4c6e76eac388fc3207d21b591c4ce7131d500a08"
    else
      url "https://github.com/dfallman/gitst/releases/download/0.2.3/gitst-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "efc23b489a0a8992c24471129ca4473f847ce3c857d77d3cb948e238128f7bb7"
    end
  end

  def install
    bin.install "gitst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitst --version")
  end
end
