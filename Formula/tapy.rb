class Tapy < Formula
  desc "Universal zero-config Rust wiretap, Shadow Git undo, 0-byte SQLite CoW & 27+ driver sidecar"
  homepage "https://umairbaig8.github.io/tapy/"
  version "0.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.4.2/tapy-aarch64-apple-darwin.tar.gz"
      sha256 "75d31efe3c8d44b828a1337580142c865b9b338626d3d6c36f914b72dea02f49"
    else
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.4.2/tapy-x86_64-apple-darwin.tar.gz"
      sha256 "6b6ab24a6377a0d0e71a3c53550ea3e2f540fae332e7f02a520abc51dc774dfd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.4.2/tapy-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7bd269d62a04b64ba25016aaa7204397bc88e8f22d5b91952e89250330a1009a"
    else
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.4.2/tapy-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "348eb38525729380b2fc4c034238d1f3058cf497f200489414f441705c6863c1"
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
