# typed: false
# frozen_string_literal: true

# This formula is regenerated automatically by the release workflow in
# dfallman/dan (.github/workflows/release.yml) on every tagged release.
class Dan < Formula
  desc "Fast, friendly, zero-fuss terminal text editor"
  homepage "https://github.com/dfallman/dan"
  version "0.6.2"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/dan/releases/download/0.6.2/dan-0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "73b8d5506392b313ef20b9e646f08d3e5e78d5413cf059d84c3b64f1897ce1b7"
    else
      url "https://github.com/dfallman/dan/releases/download/0.6.2/dan-0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "5747f84e61c0f1e8d8cdd50e1a8f7391887265bc4eab259d9585037360774b2b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/dan/releases/download/0.6.2/dan-0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "26313a7b99f9fec1ddcf0c08748452298be6ce6a8302c260fcc92c6da6744634"
    else
      url "https://github.com/dfallman/dan/releases/download/0.6.2/dan-0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "725528fca9b31f2ff31c463905756c8a920516c4dcecc99eb3b189bb79eda1f3"
    end
  end

  def install
    bin.install "dan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dan --version")
  end
end
