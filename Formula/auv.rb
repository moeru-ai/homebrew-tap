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
    url "https://github.com/moeru-ai/auv/releases/download/v0.0.44/auv-aarch64-apple-darwin.tar.gz"
    sha256 "3d858778395c356e57c3eb1ddac1efcf334c09fad8ac6475d1054880c5c25885"
  elsif Hardware::CPU.intel?
    url "https://github.com/moeru-ai/auv/releases/download/v0.0.44/auv-x86_64-apple-darwin.tar.gz"
    sha256 "04c1b8e5840e5c3cd12a17a93df2498dc563a1897749625a76ee057e4ebcd2cf"
  end

  def install
    bin.install "auv"
  end

  test do
    assert_equal "auv 0.0.44", shell_output("#{bin}/auv --version").strip
  end
end
