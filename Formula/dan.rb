# typed: false
# frozen_string_literal: true

# This formula is regenerated automatically by the release workflow in
# dfallman/dan (.github/workflows/release.yml) on every tagged release.
class Dan < Formula
  desc "Fast, friendly, zero-fuss terminal text editor"
  homepage "https://github.com/dfallman/dan"
  version "0.6.4"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/dan/releases/download/0.6.4/dan-0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "1d3d2cd66e241ee21316c525c4da2d482c2b1e0241bb7843b9c062a163d884ab"
    else
      url "https://github.com/dfallman/dan/releases/download/0.6.4/dan-0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "7b55d37b371852e0f0dfad2295b4a95c21737ab7fbc43f7895f17d7525b8ab60"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/dan/releases/download/0.6.4/dan-0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "21bd8d4e6b0d736b3c63cc971b44beda36e52b0716f09b3029b41c800da262ea"
    else
      url "https://github.com/dfallman/dan/releases/download/0.6.4/dan-0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93d6693f34267c79a9c90360e12f6255fee7a4f8ce57eb457d2ebb42f3abd18e"
    end
  end

  def install
    bin.install "dan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dan --version")
  end
end
