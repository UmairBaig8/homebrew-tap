class Tapy < Formula
  desc "Universal zero-config Rust wiretap, Shadow Git undo, 0-byte SQLite CoW & 27+ driver sidecar"
  homepage "https://umairbaig8.github.io/tapy/"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.4.0/tapy-aarch64-apple-darwin.tar.gz"
      sha256 "97e7375f3c3eab890a203ad06c97c0ce5f77ccf28e518550a0763c610b849b12"
    else
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.4.0/tapy-x86_64-apple-darwin.tar.gz"
      sha256 "fa178e4c6da23663ab77cbf04c68b72a6276def7dcbdc328e1067d0bb046919f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.4.0/tapy-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a2df302cacc4ddfc94d1c808124812303d73f27406b0d5e748f686e98097b206"
    else
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.4.0/tapy-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1bbad39794a5c1ee7529776ec84f9a6ff37f30add54d3a2725435d9ea233f3bb"
    end
  end

  def install
    bin.install "tapy"
  end

  def caveats
    <<~EOS
      Get started in seconds:
        tapy demo list           # explore 10 SHA-256 verified live demos
        tapy tap                 # scan MCP servers, coding agents & open local ports
        tapy tap on              # wrap Claude Code, Cursor, Gemini, AGY & MCPs (.tapy.bak)
        tapy drivers search      # install verified community TOML drivers on demand
        tapy dock                # launch macOS Menu Bar + floating sidecar (⌘⇧T)
    EOS
  end

  test do
    assert_match "tapy", shell_output("#{bin}/tapy --help")
  end
end
