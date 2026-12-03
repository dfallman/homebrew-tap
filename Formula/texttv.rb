# typed: false
# frozen_string_literal: true

# This formula is regenerated automatically by the release workflow in
# dfallman/texttv (.github/workflows/release.yml) on every tagged release.
class Texttv < Formula
  desc "Render SVT Text-TV (Swedish teletext) pages in the terminal"
  homepage "https://github.com/dfallman/texttv"
  version "0.1.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/texttv/releases/download/v0.1.12/texttv-v0.1.12-aarch64-apple-darwin.tar.gz"
      sha256 "cbeb274ff742fb0ef5597e022b5db39cf6a397e3a03f36625c1774536f2a10e0"
    else
      url "https://github.com/dfallman/texttv/releases/download/v0.1.12/texttv-v0.1.12-x86_64-apple-darwin.tar.gz"
      sha256 "094a5d38d4d85d24d138e432bcc048629d59dfcbc507000316ca6020d625bc59"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dfallman/texttv/releases/download/v0.1.12/texttv-v0.1.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "69dfce8c190d6b50327cf8bcea015cc2c4b65228e09027794dc5e5c81da61160"
    else
      url "https://github.com/dfallman/texttv/releases/download/v0.1.12/texttv-v0.1.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f0c79a661bc2a060db23bc73b738cd12dcadbd3e86b0282d1c1ba405aefaea8"
    end
  end

  def install
    bin.install "texttv"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/texttv --version")
  end
end
