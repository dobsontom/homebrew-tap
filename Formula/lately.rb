class Lately < Formula
  desc "Update all your command-line tools at once, with release notes, breaking changes, and what affects your config"
  homepage "https://github.com/dobsontom/lately"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dobsontom/lately/releases/download/v0.3.1/lately-aarch64-apple-darwin.tar.xz"
      sha256 "69d12af1ce9b7dc09b6263e79c6dc57499437915aeb9888287a40d637d90f0fe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobsontom/lately/releases/download/v0.3.1/lately-x86_64-apple-darwin.tar.xz"
      sha256 "f229ad5398986501aa4b8d72b589672545b7d9163eae752ce062b9645c8f075b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dobsontom/lately/releases/download/v0.3.1/lately-aarch64-unknown-linux-musl.tar.xz"
      sha256 "9e8722557c1540474df5ac4c205551120a1f7ed1c286fffabbbfee19aedecd7b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobsontom/lately/releases/download/v0.3.1/lately-x86_64-unknown-linux-musl.tar.xz"
      sha256 "33cca20eab335a2cee03c820ba394a05d865c983c709b15a7e622e2f881d67fd"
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
      bin.install "lately"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lately"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lately"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lately"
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
