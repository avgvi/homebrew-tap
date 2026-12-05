class Hopback < Formula
  desc "Find, resume and fork coding-agent sessions across Claude Code, Codex and more"
  homepage "https://github.com/avgvi/hopback"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/avgvi/hopback/releases/download/v0.2.1/hopback-aarch64-apple-darwin.tar.xz"
      sha256 "234af12367e8c88a9493e1843f9269a7534a0e00a6fee365cd357c258fc1da58"
    end
    if Hardware::CPU.intel?
      url "https://github.com/avgvi/hopback/releases/download/v0.2.1/hopback-x86_64-apple-darwin.tar.xz"
      sha256 "9f19afa4aaefc11426a22e742750b09e0530a47a08f88cf019fe0c0bac0922a5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/avgvi/hopback/releases/download/v0.2.1/hopback-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "753c4f785e2c965d47ecb5664fd6977c1af0082add2ba7b30dfb45f2537417b0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/avgvi/hopback/releases/download/v0.2.1/hopback-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a0a6f92e2df97aaa08667c7823a136b720b5a5d384668b96f1a81042a67bf1ab"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "hb", "hopback"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "hb", "hopback"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "hb", "hopback"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "hb", "hopback"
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
