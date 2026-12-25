class Gituppa < Formula
  desc "Your GitHub pull requests, grouped by what to do next, in your terminal"
  homepage "https://gituppa.thijskok.nl"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/thijskok/gituppa/releases/download/v0.3.0/gituppa-aarch64-apple-darwin.tar.xz"
      sha256 "bab08a4f9421a7b1c520e395be275933e3e073944249dcae38b6986df560fdb9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/thijskok/gituppa/releases/download/v0.3.0/gituppa-x86_64-apple-darwin.tar.xz"
      sha256 "a5ac37e7edc0faf8fdca1ed1b950bb0fecda2dd4825f138ef043879129ef12a5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/thijskok/gituppa/releases/download/v0.3.0/gituppa-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "200b0fe8b23f275d8377c010142f927a0938e810c9e08206261a40de68416835"
    end
    if Hardware::CPU.intel?
      url "https://github.com/thijskok/gituppa/releases/download/v0.3.0/gituppa-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8ec6ee80b1ae062a14ef65c7e95b307c90b81cf39740562ec5c800a25289811e"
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
