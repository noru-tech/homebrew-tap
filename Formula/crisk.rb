class Crisk < Formula
  desc "Deterministic change risk tiers from changed paths, a sensitivity map and declared facts, as an in-toto predicate."
  homepage "https://github.com/noru-tech/change-risk"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/noru-tech/change-risk/releases/download/v0.3.1/change-risk-aarch64-apple-darwin.tar.xz"
      sha256 "d8abcb96500d433b616e015ea318e397d76b1d6cf5a72b770ee4f8632fa2f62b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noru-tech/change-risk/releases/download/v0.3.1/change-risk-x86_64-apple-darwin.tar.xz"
      sha256 "979b4825fc239c41f16ee1d468f116f0940a2fec40f9d23924f1524b5b00f0ad"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/noru-tech/change-risk/releases/download/v0.3.1/change-risk-aarch64-unknown-linux-musl.tar.xz"
      sha256 "ebb0f5e8480219312a669cb492e555780a68c95ac5fa10a27404b93052ff4d8c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/noru-tech/change-risk/releases/download/v0.3.1/change-risk-x86_64-unknown-linux-musl.tar.xz"
      sha256 "9cd55130aeba2179d15c4aaf48e5c2ada7ea2a4843ed4b2de6fdbeb931da924f"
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
