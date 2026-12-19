# typed: false
# frozen_string_literal: true

# This formula is regenerated automatically by the release workflow in
# dfallman/dan (.github/workflows/release.yml) on every tagged release.
class Dan < Formula
  desc "Fast, friendly, zero-fuss terminal text editor"
  homepage "https://github.com/dfallman/dan"
  version "0.6.5"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/dan/releases/download/0.6.5/dan-0.6.5-aarch64-apple-darwin.tar.gz"
      sha256 "41355da7899bea3f32c24bfc991e11a6e41fd307a2f9f5c9cb91009d6ad6492b"
    else
      url "https://github.com/dfallman/dan/releases/download/0.6.5/dan-0.6.5-x86_64-apple-darwin.tar.gz"
      sha256 "0eac80217d34e51e84009231a137615f4033d2e5997754ab51a226276fd67813"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/dan/releases/download/0.6.5/dan-0.6.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b019e5a16ac8f6d0042e26c2a0978d8c7e2afdde22ace353d2d31ed76f7bfdd9"
    else
      url "https://github.com/dfallman/dan/releases/download/0.6.5/dan-0.6.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "750e58da15166a70a5178b30a24a56ee93e1e73bd76e5a965e6766614778c353"
    end
  end

  def install
    bin.install "dan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dan --version")
  end
end
