class Auv < Formula
  desc "Invoke and inspect core computer-use capabilities"
  homepage "https://github.com/moeru-ai/auv"
  license "Apache-2.0"

  # TODO(homebrew-linux): Linuxbrew is deferred until both Linux artifacts have
  # tap-side installation evidence and an owner-approved support slice.
  depends_on :macos

  # NOTICE: Homebrew loads tap formulae under Linux architecture contexts
  # during validation. Select the archive by CPU here; the macOS requirement
  # rejects Linux installation before it can use this URL.
  if Hardware::CPU.arm?
    url "https://github.com/moeru-ai/auv/releases/download/v0.0.46/auv-aarch64-apple-darwin.tar.gz"
    sha256 "04fe66aaaa1e6781786f925c32488c5807972de10fd7d96c8ce22fb4c70bb3b2"
  elsif Hardware::CPU.intel?
    url "https://github.com/moeru-ai/auv/releases/download/v0.0.46/auv-x86_64-apple-darwin.tar.gz"
    sha256 "3e8510414a1214650f5c5ab24cdf7b6d16247858d856c7bacea81478b3b5721e"
  end

  def install
    bin.install "auv"
  end

  test do
    assert_equal "auv 0.0.46", shell_output("#{bin}/auv --version").strip
  end
end
