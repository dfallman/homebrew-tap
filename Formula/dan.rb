# typed: false
# frozen_string_literal: true

# This formula is regenerated automatically by the release workflow in
# dfallman/dan (.github/workflows/release.yml) on every tagged release.
class Dan < Formula
  desc "Fast, friendly, zero-fuss terminal text editor"
  homepage "https://github.com/dfallman/dan"
  version "0.6.0"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/dan/releases/download/0.6.0/dan-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "db01d4392e89ece43eafecb647d31b4ea6ed8af82c02a46f35a92f0df1f68791"
    else
      url "https://github.com/dfallman/dan/releases/download/0.6.0/dan-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "2b4163c853ddd8641de925b9139a2bdfaba76a99e313f4949a0e36577ae8fbca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/dan/releases/download/0.6.0/dan-0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b8c340cde43b6432eef9c0076053b9f3a58a6ac7721950a97a5ea88d2f4c64fd"
    else
      url "https://github.com/dfallman/dan/releases/download/0.6.0/dan-0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "efd9c4b846d26a019cd13c5883b8b8cd86953c8eba0ae62dbd12ffad74589e2d"
    end
  end

  def install
    bin.install "dan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dan --version")
  end
end
