class Lately < Formula
  desc "Update all your command-line tools at once, with release notes, breaking changes, and what affects your config"
  homepage "https://github.com/dobsontom/lately"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dobsontom/lately/releases/download/v0.3.0/lately-aarch64-apple-darwin.tar.xz"
      sha256 "bc2e662e38aa7823b611f2752b1afb4e0531eb3a6514f3012dd155b63bfe25e3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobsontom/lately/releases/download/v0.3.0/lately-x86_64-apple-darwin.tar.xz"
      sha256 "907cdcceb3f12cb5a2fc6dc3ce292cc145a5edb06749e5f53c3b6a0ad0f57ae3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dobsontom/lately/releases/download/v0.3.0/lately-aarch64-unknown-linux-musl.tar.xz"
      sha256 "7eff5d16b3deb6ff81d44051e993ee3c66dea321b88c63af7c02d1e22ed81709"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobsontom/lately/releases/download/v0.3.0/lately-x86_64-unknown-linux-musl.tar.xz"
      sha256 "61e378dbd08b5a01894da48338bca2c946e23497f6fddb50deeed349adf36934"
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
