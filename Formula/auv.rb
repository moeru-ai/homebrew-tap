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
    url "https://github.com/moeru-ai/auv/releases/download/v0.0.43/auv-aarch64-apple-darwin.tar.gz"
    sha256 "838c3e962ea53b3ef42a64ef6ebf07471740aae9286b34bf0f03a781fc490cc8"
  elsif Hardware::CPU.intel?
    url "https://github.com/moeru-ai/auv/releases/download/v0.0.43/auv-x86_64-apple-darwin.tar.gz"
    sha256 "b53531da7d6dc007079fd3fed74a350a87765b0f0bfd3f2c4281b522e5657268"
  end

  def install
    bin.install "auv"
  end

  test do
    assert_equal "auv 0.0.43", shell_output("#{bin}/auv --version").strip
  end
end
