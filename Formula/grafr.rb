class Grafr < Formula
  desc "Single-binary CLI, per-worktree daemon, MCP server, and embedded visual studio for Grafr"
  homepage "https://giripriyadarshan.github.io/grafr/"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.1/grafr-cli-aarch64-apple-darwin.tar.xz"
      sha256 "477e4a6453c90fff6c3576d41bc57dabbdaa4c996f4510688825f62a5a400ae9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.1/grafr-cli-x86_64-apple-darwin.tar.xz"
      sha256 "6254af60309f757d6f83b73c6139b2c509b83186fdfce092ebe89c3fafd5097e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.1/grafr-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c0ddd9799deb6dadb083622924067a378336152703f33bd888ab9a5809838ccd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.1/grafr-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cd2bf666b467214e53cb4dbdaf19823fa4c9b714afd5b2ed9736c69f560626af"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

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
