class GitWeld < Formula
  desc "A semantic Git merge driver with a safe manual-conflict fallback"
  homepage "https://giripriyadarshan.github.io/git-weld/"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/giripriyadarshan/git-weld/releases/download/v0.1.0/git-weld-aarch64-apple-darwin-v0.1.0.tgz"
      sha256 "9df3ac0c424f820900d7040372bacf45a369249a390603345f8bad9f03ef28a5"
    end

    on_intel do
      url "https://github.com/giripriyadarshan/git-weld/releases/download/v0.1.0/git-weld-x86_64-apple-darwin-v0.1.0.tgz"
      sha256 "69d1f9918f7f79b4fe7010a29cff733da9ea566201741e79cc6da06f8fe84d10"
    end
  end

  on_linux do
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/giripriyadarshan/git-weld/releases/download/v0.1.0/git-weld-aarch64-unknown-linux-musl-v0.1.0.tgz"
        sha256 "3e0e5851f2f0360fc7de0efa95a056179174cd67c1db5bbdadaa63900f57e57b"
      end
    end

    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/giripriyadarshan/git-weld/releases/download/v0.1.0/git-weld-x86_64-unknown-linux-musl-v0.1.0.tgz"
        sha256 "bfde3b816b0138e7011b3d8644b18076c8d0002e50750c30abe5dad670afc93a"
      end
    end
  end

  def install
    bin.install "git-weld"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-weld --version")
  end
end
