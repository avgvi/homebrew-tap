class Hopback < Formula
  desc "Find, resume and fork coding-agent sessions across Claude Code, Codex and more"
  homepage "https://github.com/avgvi/hopback"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/avgvi/hopback/releases/download/v0.2.2/hopback-aarch64-apple-darwin.tar.xz"
      sha256 "9c61c696bf502a617736593763d4600365bdb04bcf176ab80a4103304010286e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/avgvi/hopback/releases/download/v0.2.2/hopback-x86_64-apple-darwin.tar.xz"
      sha256 "fb82352b95342440cb8d6ce59e5da662af68f2677dd6513836b2f3fef00de297"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/avgvi/hopback/releases/download/v0.2.2/hopback-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7b768a9e051420df06f17b4f7824188def0f0796a5e9fc5fa35a244f8316f076"
    end
    if Hardware::CPU.intel?
      url "https://github.com/avgvi/hopback/releases/download/v0.2.2/hopback-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4d5033552c92e9b5c16d11666a2d9daed5d19907ea5dcf37f0cb8e67342d18ae"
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
