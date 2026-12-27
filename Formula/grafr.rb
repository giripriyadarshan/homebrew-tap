class Grafr < Formula
  desc "Single-binary CLI, per-worktree daemon, MCP server, and embedded visual studio for Grafr"
  homepage "https://giripriyadarshan.github.io/grafr/"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.3/grafr-cli-aarch64-apple-darwin.tar.xz"
      sha256 "f3b61dc8a6d5e20bc7ad6cb62858ce39b07c0eed24971972085cc6ee8ee52a89"
    end
    if Hardware::CPU.intel?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.3/grafr-cli-x86_64-apple-darwin.tar.xz"
      sha256 "49e3164f9fe3131c7aa99f827fc8384c6bb98fb930e957ac5ab2ff150804061d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.3/grafr-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e44b46f50a877cb0d067ac472e8174349b5050a214e82e42062b4600bdc88f6f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/giripriyadarshan/grafr/releases/download/v0.1.3/grafr-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c1aa5588baadd6607616cc8dd6f894f7b1e6de5c5b57ba5807657f49ba616608"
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
