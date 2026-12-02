class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.14/passage-cli-0.9.14-darwin-arm64.tar.gz"
      sha256 "88fd4e6e92df8895af7517da0874e9f99ed74ad600d8f8b8c98aaae331df19df"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.14/passage-cli-0.9.14-darwin-amd64.tar.gz"
      sha256 "7a5bc3892c67a831550b8dd5c4d81c9badbabc00e886f63f5d9418864a46786b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.14/passage-cli-0.9.14-linux-arm64.tar.gz"
      sha256 "6077e7d9b579635a1f84360930569ffd03a9d1488d5502ece25707d073f05a74"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.14/passage-cli-0.9.14-linux-amd64.tar.gz"
      sha256 "49c85408a34e41073ce305f80272e6532ee5b76768092be9a107181f7e7ee9d2"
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
