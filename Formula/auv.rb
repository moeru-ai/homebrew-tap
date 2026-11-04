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
    url "https://github.com/moeru-ai/auv/releases/download/v0.0.40/auv-aarch64-apple-darwin.tar.gz"
    sha256 "e65f27f3838d78ff5681543fd1c0c06d97e66e320b61d76ab27ca7a1bcee4503"
  elsif Hardware::CPU.intel?
    url "https://github.com/moeru-ai/auv/releases/download/v0.0.40/auv-x86_64-apple-darwin.tar.gz"
    sha256 "b5ab681c4ef6db4c46abfd31a7d5dde23de9a9e982c2ee4a849692518e073e71"
  end

  def install
    bin.install "auv"
  end

  test do
    assert_equal "auv 0.0.40", shell_output("#{bin}/auv --version").strip
  end
end
