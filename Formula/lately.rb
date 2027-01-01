class Lately < Formula
  desc "Update all your developer tools with one command, and know what each release means for your config"
  homepage "https://github.com/dobsontom/lately"
  version "0.4.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dobsontom/lately/releases/download/v0.4.2/lately-aarch64-apple-darwin.tar.xz"
      sha256 "71aeb971124ace8e0a83df2b1ec31e1c05d3f8cc1f65dd8aa8bd8f310cec2f06"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobsontom/lately/releases/download/v0.4.2/lately-x86_64-apple-darwin.tar.xz"
      sha256 "2e6a2a39819f261a4844c902c406e8890613774afee3b5e2e46bfa74eb02263f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dobsontom/lately/releases/download/v0.4.2/lately-aarch64-unknown-linux-musl.tar.xz"
      sha256 "09f58d83eadee6c8c0b4d63e3dcc06a88221c11026e00aa5dc7abcffd7bee1e8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobsontom/lately/releases/download/v0.4.2/lately-x86_64-unknown-linux-musl.tar.xz"
      sha256 "d0f2e77474ceb893b2a370ee9f193bed7de5a013f7f6117dd13d69406093dc27"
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
