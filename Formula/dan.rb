# typed: false
# frozen_string_literal: true

# This formula is regenerated automatically by the release workflow in
# dfallman/dan (.github/workflows/release.yml) on every tagged release.
class Dan < Formula
  desc "Fast, friendly, zero-fuss terminal text editor"
  homepage "https://github.com/dfallman/dan"
  version "0.6.1"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/dan/releases/download/0.6.1/dan-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "13ea55372d132ccbd998b800a8bc8e05c34bed11dcf290eac2d8e0a31db21028"
    else
      url "https://github.com/dfallman/dan/releases/download/0.6.1/dan-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "26386d530774a461e02b166e0746a52bafe225c93455732c85d4ece5c7648dfd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/dan/releases/download/0.6.1/dan-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d570935a97e649be80476d18490c1f9fb8e00ae8dd1a918f5c967e656c99db4"
    else
      url "https://github.com/dfallman/dan/releases/download/0.6.1/dan-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c75e08056afa0a98e43f9eeb2fba1f07a927d5f07d25962f553e5624d4abe20"
    end
  end

  def install
    bin.install "dan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dan --version")
  end
end
