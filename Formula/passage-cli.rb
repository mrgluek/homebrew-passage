class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.22/passage-cli-0.9.22-darwin-arm64.tar.gz"
      sha256 "bb14026c4494ca2a0446b462b02ae797b5b78f3922bf06492f893086d43feb0f"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.22/passage-cli-0.9.22-darwin-amd64.tar.gz"
      sha256 "0758b296e17a06a09dbba8247b69db2b1d46e938421b25ad0f6ce29488264d0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.22/passage-cli-0.9.22-linux-arm64.tar.gz"
      sha256 "aed382b7a0e62802e4304b0aad96f8ab697ccc37f727659347b9a32dfb81a6b1"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.22/passage-cli-0.9.22-linux-amd64.tar.gz"
      sha256 "c9f61be2ba6a3273e6e7ca93eba90ddc0ba197125e520ecc284fdf22f78ac4bf"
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
