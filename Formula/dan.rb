# typed: false
# frozen_string_literal: true

# This formula is regenerated automatically by the release workflow in
# dfallman/dan (.github/workflows/release.yml) on every tagged release.
class Dan < Formula
  desc "Fast, friendly, zero-fuss terminal text editor"
  homepage "https://github.com/dfallman/dan"
  version "0.6.3"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/dan/releases/download/0.6.3/dan-0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "ca01f521c7d0ed5da58d6119b17909529937fbd48871d4937a3c4736563dc0fe"
    else
      url "https://github.com/dfallman/dan/releases/download/0.6.3/dan-0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "7cb22cc19f56db9318b9949471ee8c550e1b0c22ee1b10a351aca6f3d391311d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/dan/releases/download/0.6.3/dan-0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf51d55dc965730e39a0be78922a07b3cf8a3ab96a1f18757421a63a579ea8fc"
    else
      url "https://github.com/dfallman/dan/releases/download/0.6.3/dan-0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f48fd3cb7b98d7a56263d501b7a135a9057c15a301b7f061fa15230ae3f4a057"
    end
  end

  def install
    bin.install "dan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dan --version")
  end
end
