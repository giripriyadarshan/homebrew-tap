class Grafr < Formula
  desc "Single-binary CLI, per-worktree daemon, MCP server, and embedded visual studio for Grafr"
  homepage "https://grafr.giripriyadarshan.com/"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.2.1/grafr-cli-aarch64-apple-darwin.tar.xz"
      sha256 "c29d1bd24c9de9f00536ceacafb3ee5c931cda5fedbca48f65dab31df29daaaa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.2.1/grafr-cli-x86_64-apple-darwin.tar.xz"
      sha256 "85761cbe19d8d8b97c5f58ff42b13e4a072afde60b7b4693c0fe4a402061e319"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.2.1/grafr-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b224e000cfada80f204a0ba3cc3740526f6ec724f1edb074cc58eb129678e96a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.2.1/grafr-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "41bd10ce763e08cf4919da221a025f8f76d6cc68b5670d6a39f52ef1c277572f"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "grafr"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "grafr"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "grafr"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "grafr"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
