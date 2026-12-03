class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.15/passage-cli-0.9.15-darwin-arm64.tar.gz"
      sha256 "85d88a4902cddd62c39bfa756fcbb901472b6585a900260eac7aa396640c36b5"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.15/passage-cli-0.9.15-darwin-amd64.tar.gz"
      sha256 "4ec008b0e051c32770313933ae4d1790b74cbbde8f9eb110927a0f6d568f6f41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.15/passage-cli-0.9.15-linux-arm64.tar.gz"
      sha256 "6e15f08f409831449db5e9c1451cd39ee8a090db4e04e33f16e799b07edb4736"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.15/passage-cli-0.9.15-linux-amd64.tar.gz"
      sha256 "be514738d16753c08a51f441abc7ee325edee24c3b491768ba70d7750a3011bd"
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
