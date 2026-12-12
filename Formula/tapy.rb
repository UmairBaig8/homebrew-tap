class Tapy < Formula
  desc "Universal zero-config Rust wiretap, Shadow Git undo, 0-byte SQLite CoW & 27+ driver sidecar"
  homepage "https://umairbaig8.github.io/tapy/"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.5.1/tapy-aarch64-apple-darwin.tar.gz"
      sha256 "f9aa68d23a166a5c84966386418f263f1397266c0eebe0983377c2856e60f47a"
    else
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.5.1/tapy-x86_64-apple-darwin.tar.gz"
      sha256 "586dd715114fd8e5380ee728c7544364ba66be468363ef188796685356aebd13"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.5.1/tapy-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9b32dddce5d4f93e6a84a72419cb49e4b3741b729e50261d42e06a20fdc0379"
    else
      url "https://github.com/UmairBaig8/tapy/releases/download/v0.5.1/tapy-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ded35ce2776d753f231c7fcb8166df67156fe3cf3adc52d6242a2e99587d4a77"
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
