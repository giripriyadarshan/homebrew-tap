class Grafr < Formula
  desc "Single-binary CLI, per-worktree daemon, MCP server, and embedded visual studio for Grafr"
  homepage "https://giripriyadarshan.github.io/grafr/"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.2/grafr-cli-aarch64-apple-darwin.tar.xz"
      sha256 "23ab4a5e45f41f160d6ab6cc61b29eedbfe3c2fbce09c261a383f24f3be3b3ec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.2/grafr-cli-x86_64-apple-darwin.tar.xz"
      sha256 "fe9d3431f1a2e497185c5460261243b1189e6eb993514f994d60c51375036e57"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.2/grafr-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7e2412454b16871183bc22640e7c3831f3f1136f9eb82e1f1bbb8f4680d3c3a3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.2/grafr-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "59c8598501c95bac3568b98fb90c0d7f45c128769cb43b606ad81aa336dfb5d3"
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
