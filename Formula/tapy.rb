class Tapy < Formula
  desc "Universal zero-config Rust sidecar agent — tap into anything and talk to it"
  homepage "https://umairbaig8.github.io/tapy/"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.2.0/tapy-aarch64-apple-darwin.tar.gz"
      sha256 "2f77f904fae8f4ea678d07e00a2b1c562961d3c300deee0999a0d8a5cf83817a"
    else
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.2.0/tapy-x86_64-apple-darwin.tar.gz"
      sha256 "37083392fc20121b3fe08b546ec7b02339acb97d4d0e8e22b7787188768f7df1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.2.0/tapy-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de8feb8c9ab1bd99a34af2aea19437df12846310343ce93c9f34513fcffdff67"
    else
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.2.0/tapy-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3216f480ea504a381bc8434619f9a1cce44d52182d773e553bf252fe3d6b16d9"
    end
  end

  def install
    bin.install "tapy"
  end

  def caveats
    <<~EOS
      Get started in seconds:
        tapy setup               # detect installed AI brains & configure routing
        tapy dock                # launch macOS Menu Bar + floating sidecar (⌘⇧T)
        tapy dock --autostart    # start automatically on login (macOS)
    EOS
  end

  test do
    assert_match "tapy", shell_output("#{bin}/tapy --help")
  end
end
