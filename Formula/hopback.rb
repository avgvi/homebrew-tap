class Hopback < Formula
  desc "Find, resume and fork coding-agent sessions across Claude Code, Codex and more"
  homepage "https://github.com/avgvi/hopback"
  version "0.2.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/avgvi/hopback/releases/download/v0.2.3/hopback-aarch64-apple-darwin.tar.xz"
      sha256 "b8af4472573ddb2b7aca8a45ee3919a4f0fffb431e902f05ad4268db4589457b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/avgvi/hopback/releases/download/v0.2.3/hopback-x86_64-apple-darwin.tar.xz"
      sha256 "045d4882fa9c0350968fd92af338996940d61bae8ef7fde41b1d24b19d232ad5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/avgvi/hopback/releases/download/v0.2.3/hopback-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "398c27700f36e43d33492943ced2eae612e7e639554692ecfa443be0097c89f6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/avgvi/hopback/releases/download/v0.2.3/hopback-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4ab80e823845645e5be7df1e2654d4de5ea91e4a4211a1e70e16b342b7be9e1c"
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
