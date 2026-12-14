class Grafr < Formula
  desc "Single-binary CLI, per-worktree daemon, MCP server, and embedded visual studio for Grafr"
  homepage "https://giripriyadarshan.github.io/grafr/"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.0/grafr-cli-aarch64-apple-darwin.tar.xz"
      sha256 "dda7bac87ed0a5c61d3bf7ea2d8d6cf7defacb324fae139240e65066067692d9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.0/grafr-cli-x86_64-apple-darwin.tar.xz"
      sha256 "bf006bc53c27f3208f439bae91916f10442825352b8b1256ea7ca571401739d9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.0/grafr-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4d8ccf6fdcac7f3d8aa48ca4f57bab629abc4e4c9233deaa33abd8a802dd9d23"
    end
    if Hardware::CPU.intel?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.0/grafr-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2f4fb3156021f341e1f1f64893e76d0e0ecbadef8aad30fdfa94698bab95be9f"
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
