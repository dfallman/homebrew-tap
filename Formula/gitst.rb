# typed: false
# frozen_string_literal: true

# This formula is regenerated automatically by the release workflow in
# dfallman/gitst (.github/workflows/release.yml) on every tagged release.
class Gitst < Formula
  desc "Live, glanceable git status TUI for small terminal panes"
  homepage "https://github.com/dfallman/gitst"
  version "0.2.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/gitst/releases/download/0.2.4/gitst-0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "11a4eaf4216b9fa2224e1ce8f0aacee1525d1da32baff6574e16b1fc4b5d455a"
    else
      url "https://github.com/dfallman/gitst/releases/download/0.2.4/gitst-0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "6d06591308c1309abe5c976703550ad4e943d15df447920f95493408eda5790c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/gitst/releases/download/0.2.4/gitst-0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b911ead8ed8943750c529a9e7b13b0c135c5d4f2f3e37710143db079424a5ab"
    else
      url "https://github.com/dfallman/gitst/releases/download/0.2.4/gitst-0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4b60f9c1622edb55b8eca0a0b5f2e368bb1e643a4213bfe53e03bb83dfd9f9f9"
    end
  end

  def install
    bin.install "gitst"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitst --version")
  end
end
