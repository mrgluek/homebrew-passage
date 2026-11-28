class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.10/passage-cli-0.9.10-darwin-arm64.tar.gz"
      sha256 "6d83193de34b397b2f5eaff70eb1458c2307a9a71f72b1b73d4656997c6630f6"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.10/passage-cli-0.9.10-darwin-amd64.tar.gz"
      sha256 "1ee7af464fef3657e75ccb32ec493b90b717c02baba7b46960fa4207574bf90f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.10/passage-cli-0.9.10-linux-arm64.tar.gz"
      sha256 "41610bf425b7686242578fccd54f8f889be880464ff1ee10940258db92707359"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.10/passage-cli-0.9.10-linux-amd64.tar.gz"
      sha256 "0067cd254389d174e430b989600f22e555459209fac72dde5fe1cd65694ac171"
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
