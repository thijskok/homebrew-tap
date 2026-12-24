class Gituppa < Formula
  desc "Your GitHub pull requests, grouped by what to do next, in your terminal"
  homepage "https://gituppa.thijskok.nl"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/thijskok/gituppa/releases/download/v0.2.2/gituppa-aarch64-apple-darwin.tar.xz"
      sha256 "7002dbaff9e076bd651e35988cbe1118398fac24f04196f88c2e451445be8c7a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/thijskok/gituppa/releases/download/v0.2.2/gituppa-x86_64-apple-darwin.tar.xz"
      sha256 "628ad2cb4160aa33d5434ad07acef0a13157d5489c31e04b78bbb2feb9838b67"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/thijskok/gituppa/releases/download/v0.2.2/gituppa-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6eafb6c43833dec180997522f553c027b83f0fd1da765b708d0fb5f5c175b1ec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/thijskok/gituppa/releases/download/v0.2.2/gituppa-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6ccb69cb7f791cab19d5138323645076df177c6d3629940d25503fec6c04b5a1"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "gituppa"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "gituppa"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "gituppa"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "gituppa"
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
