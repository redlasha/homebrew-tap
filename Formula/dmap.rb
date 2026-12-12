class Dmap < Formula
  desc "Disk usage and safe cleanup for macOS, built for coding agents"
  homepage "https://github.com/redlasha/dmap"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/redlasha/dmap/releases/download/v0.1.0/dmap-aarch64-apple-darwin.tar.xz"
      sha256 "d941fd4ad17db3b84a7bcbf70f08c97c8317717bc868a57050b8c53917e6bce4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/redlasha/dmap/releases/download/v0.1.0/dmap-x86_64-apple-darwin.tar.xz"
      sha256 "0f1658b38e7c516c853f7facfad3fac8567135aff5e9755dd6751121ea61fc8c"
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
