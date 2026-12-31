class Lately < Formula
  desc "Update your tools, and see what changed and whether it matters to you"
  homepage "https://github.com/dobsontom/lately"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dobsontom/lately/releases/download/v0.1.0/lately-aarch64-apple-darwin.tar.xz"
      sha256 "f58f9ea744b4d321fc80cf239c524fc2e06712123fbf8f9482e28378f9b4d054"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobsontom/lately/releases/download/v0.1.0/lately-x86_64-apple-darwin.tar.xz"
      sha256 "d52a2f2542fdef1b781e8492de6458e307059a37eac29e3e9b2e92fa38a32e1c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dobsontom/lately/releases/download/v0.1.0/lately-aarch64-unknown-linux-musl.tar.xz"
      sha256 "5e727acffeecce0ea354501a71dc48e49ce2a84c2d4ca701c1dfe67c16057550"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobsontom/lately/releases/download/v0.1.0/lately-x86_64-unknown-linux-musl.tar.xz"
      sha256 "438e8b6e6976b1bb3026b4f056123cbbc37959f195772f125bfa6a989e2eb521"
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
