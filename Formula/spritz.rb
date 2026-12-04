# typed: false
# frozen_string_literal: true

# This formula is regenerated automatically by the release workflow in
# dfallman/spritz (.github/workflows/release.yml) on every tagged release.
class Spritz < Formula
  desc "Nano DLNA media server — run in any folder to share it on the LAN"
  homepage "https://github.com/dfallman/spritz"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/spritz/releases/download/v0.4.0/spritz-aarch64-apple-darwin.tar.xz"
      sha256 "5d8e1b3c19780ebf506468f182f0fbcf3f65a2399e75674e9e43c54f26918c02"
    else
      url "https://github.com/dfallman/spritz/releases/download/v0.4.0/spritz-x86_64-apple-darwin.tar.xz"
      sha256 "3ea42ab392f9a179fb853278cb6243a71ce4b7f19c6f2cdb4e9355b125ca4d2f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/spritz/releases/download/v0.4.0/spritz-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "992f1700234456c711cec3120deb4e90a1194dac907affdbb1ed1da07772b7d5"
    else
      url "https://github.com/dfallman/spritz/releases/download/v0.4.0/spritz-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "510378159a515545446b2c3d3cdbc6621ade288091b48c013b0a029d583e40aa"
    end
  end

  def install
    bin.install "spritz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spritz --version")
  end
end
