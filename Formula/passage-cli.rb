class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.11/passage-cli-0.9.11-darwin-arm64.tar.gz"
      sha256 "be7bae948c7e0d318834bb86cbd6f97a8ce0c55efb31692e553eb7107c9d97b2"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.11/passage-cli-0.9.11-darwin-amd64.tar.gz"
      sha256 "b232b782c1f47414e6b53d4bf38d31c99e5e2a980fbb51fe519660ca0fb68e25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.11/passage-cli-0.9.11-linux-arm64.tar.gz"
      sha256 "8bccd0b88ebd2bd50a1b0c757e6d37016d1742020017bde087e0eac815300dcf"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.11/passage-cli-0.9.11-linux-amd64.tar.gz"
      sha256 "78b31b28bdea71780a69b7717ff67a30a662f17b694add5b77db3e5d44ec3742"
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
