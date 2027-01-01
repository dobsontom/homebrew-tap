class Lately < Formula
  desc "Update all your developer tools with one command, and know what each release means for your config"
  homepage "https://github.com/dobsontom/lately"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dobsontom/lately/releases/download/v0.4.1/lately-aarch64-apple-darwin.tar.xz"
      sha256 "4f997432aa28eae64da664c448a51e0528c33758c0653c4888e756f3e18f4511"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobsontom/lately/releases/download/v0.4.1/lately-x86_64-apple-darwin.tar.xz"
      sha256 "553c55a2ba4f504de19a5360023a91d42f320ca27eaca2b499ade04526f91353"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dobsontom/lately/releases/download/v0.4.1/lately-aarch64-unknown-linux-musl.tar.xz"
      sha256 "674ec08697e93b1c74471eb9bb8d9365a5cffcfd106080dd70e1550f142b9fa1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dobsontom/lately/releases/download/v0.4.1/lately-x86_64-unknown-linux-musl.tar.xz"
      sha256 "2722f283cd559b94053b5ab41d0c9e32516f7f914ae664487a589f76db450b00"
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
