class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.21/passage-cli-0.9.21-darwin-arm64.tar.gz"
      sha256 "7ec7676028a150240f8ef3b75a41a6d9d5673f041f691430ad98ced980354012"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.21/passage-cli-0.9.21-darwin-amd64.tar.gz"
      sha256 "df5f4d31e15ed4dfe014588dc936d44ed7e43617f7a2e80dd5bcc06bca4a964e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.21/passage-cli-0.9.21-linux-arm64.tar.gz"
      sha256 "abea31ef8725fc444e7b2ffaf0ab41f72250d6a37efbca43f8873a82d5690998"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.21/passage-cli-0.9.21-linux-amd64.tar.gz"
      sha256 "f4407c5318966a601597503ea9899854156d99ba8b289daddfd1f072843af6ab"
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
