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
    url "https://github.com/moeru-ai/auv/releases/download/v0.0.41/auv-aarch64-apple-darwin.tar.gz"
    sha256 "4f5b06cc56dd1c126d3e549649e9a7abc0d9b4ae1071c5216d6cbbbe15c452dd"
  elsif Hardware::CPU.intel?
    url "https://github.com/moeru-ai/auv/releases/download/v0.0.41/auv-x86_64-apple-darwin.tar.gz"
    sha256 "258d7195acf1455c2a95170bc15bd0954558ebe0b74017fad2686a1f1fb0f012"
  end

  def install
    bin.install "auv"
  end

  test do
    assert_equal "auv 0.0.41", shell_output("#{bin}/auv --version").strip
  end
end
