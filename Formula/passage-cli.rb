class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.18/passage-cli-0.9.18-darwin-arm64.tar.gz"
      sha256 "3c10ea753354ca81fff18f8a9e61fc1c0f7f946a3601c4f827eec8e836851993"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.18/passage-cli-0.9.18-darwin-amd64.tar.gz"
      sha256 "c601fc560ae132845822971cb1041fd0720b37e5e662c8dcfec0f8c94bb72aa6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.18/passage-cli-0.9.18-linux-arm64.tar.gz"
      sha256 "108cb5ee4c9660cc3570d3fb34db9f1885a71b58e12215c2d90f94729e7704ce"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.18/passage-cli-0.9.18-linux-amd64.tar.gz"
      sha256 "2d9c506277d793dc8588a840e54030077ff26d8964d7602697f67f41635d2efe"
    end
  end

  def install
    # passage-iroh must stay next to passage-cli, which finds it by its real path.
    libexec.install "passage-cli", "passage-iroh"
    bin.install_symlink libexec/"passage-cli"
  end

  test do
    assert_predicate libexec/"passage-iroh", :executable?
    assert_match "-link-file", shell_output("#{bin}/passage-cli -h 2>&1")
  end
end
