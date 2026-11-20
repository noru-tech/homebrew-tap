class Crisk < Formula
  desc "Deterministic change risk tiers from changed paths, a sensitivity map and declared facts, as an in-toto predicate."
  homepage "https://github.com/noru-tech/change-risk"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/noru-tech/change-risk/releases/download/v0.3.0/change-risk-aarch64-apple-darwin.tar.xz"
      sha256 "430c03e16d5599b6003de913f8348ceadab97b8d6e4cdd14c480c7c9db259a58"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noru-tech/change-risk/releases/download/v0.3.0/change-risk-x86_64-apple-darwin.tar.xz"
      sha256 "5acf7b30c323ae4020c4000b7b44ab11ce564c930afe3becb19a16d4fce1690b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/noru-tech/change-risk/releases/download/v0.3.0/change-risk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "13b01845781b65b9c98d8ed30d1f848fa013c39e48f5c3b54397572426939c13"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noru-tech/change-risk/releases/download/v0.3.0/change-risk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "d52dda4a9f3af447ff8054185ec2939e77d8d280d44b65b6df5ec0b80d8142ff"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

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
      bin.install "crisk"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "crisk"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "crisk"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "crisk"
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
