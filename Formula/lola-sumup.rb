class LolaSumup < Formula
  desc "A cli program to create LoLa specific exports from monthly SumUp reports"
  homepage "https://github.com/jococo-ch/lola-sumup"
  version "0.5.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jococo-ch/lola-sumup/releases/download/v0.5.6/lola-sumup-aarch64-apple-darwin.tar.xz"
      sha256 "95b77de2b83bf1e5204ecff356245d8f297537e4445c7d90087e6a07419b3001"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jococo-ch/lola-sumup/releases/download/v0.5.6/lola-sumup-x86_64-apple-darwin.tar.xz"
      sha256 "a38e26f3cdc5df71661b934e561b4aa39a19c773eecf8eb727977376288ff8d5"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jococo-ch/lola-sumup/releases/download/v0.5.6/lola-sumup-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "d5d22dc7e3a3a99175968c14f5684582c7b943681c2c283327e018ad6d0401d4"
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-unknown-linux-gnu": {},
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
      bin.install "lola-sumup"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lola-sumup"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lola-sumup"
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
