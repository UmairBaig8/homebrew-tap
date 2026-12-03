class Tapy < Formula
  desc "Universal zero-config Rust wiretap, 0 ms safety gate, and 27-driver sidecar agent"
  homepage "https://umairbaig8.github.io/tapy/"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.3.0/tapy-aarch64-apple-darwin.tar.gz"
      sha256 "6d3a3b8c407f465d34f71b098adb87185d85bbb082d2b6728524d47c896d91a2"
    else
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.3.0/tapy-x86_64-apple-darwin.tar.gz"
      sha256 "71f8e27d010be87d2c2aee610a8650bab80bc8975be484195f9d765eb8a61fa3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.3.0/tapy-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3012d44517f3a0fe59b9adca1ac3fce982083663a9e6aec39ef661e5c44ba6d6"
    else
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.3.0/tapy-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "998321682a9cc58e45896ad12f8d6abb0e9eade2b6d5c532ff2d0c7631ddc153"
    end
  end

  def install
    bin.install "tapy"
  end

  def caveats
    <<~EOS
      Get started in seconds:
        tapy tap                 # scan MCP servers, coding agents & open local ports
        tapy tap on              # wrap Claude Code, Cursor, Gemini, AGY & MCPs (.tapy.bak)
        tapy setup               # detect installed AI brains & configure routing
        tapy dock                # launch macOS Menu Bar + floating sidecar (⌘⇧T)
    EOS
  end

  test do
    assert_match "tapy", shell_output("#{bin}/tapy --help")
  end
end
