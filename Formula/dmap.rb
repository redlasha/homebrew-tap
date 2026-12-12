class Dmap < Formula
  desc "Disk usage and safe cleanup for macOS, built for coding agents"
  homepage "https://github.com/redlasha/dmap"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/redlasha/dmap/releases/download/v0.1.1/dmap-aarch64-apple-darwin.tar.xz"
      sha256 "9ac937c7944de22934abe12da84bb66875df8d8c244786ac3630d98d503130ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/redlasha/dmap/releases/download/v0.1.1/dmap-x86_64-apple-darwin.tar.xz"
      sha256 "080522f8b8a078a886839a85f0bb670c35f9b62872b8b882d48f214cb7c59571"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin": {}
  }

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
      bin.install "dmap"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "dmap"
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
