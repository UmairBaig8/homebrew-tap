class Tapy < Formula
  desc "Universal zero-config Rust sidecar agent — tap into anything and talk to it"
  homepage "https://umairbaig8.github.io/tapy/"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.1.0/tapy-aarch64-apple-darwin.tar.gz"
      sha256 "d16c6a55e717b06a70f2933863f804f806986043e249c816f48f49cc0838d0dd"
    else
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.1.0/tapy-x86_64-apple-darwin.tar.gz"
      sha256 "641c988458c7efa95dea87a9b540164e7f53b4f64e0309015c3d4378b98f3bd7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.1.0/tapy-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "09a46717c8cc2d8b001c53f7832d4ed3c6b31028fe75d7d80d32bb67feb086ac"
    else
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.1.0/tapy-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8223622c0f4e49842c672cf08d700e7474f5563f23ebb074f127b4a15b2390af"
    end
  end

  def install
    bin.install "tapy"
  end

  test do
    assert_match "tapy", shell_output("#{bin}/tapy --help")
  end
end
