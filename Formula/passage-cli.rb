class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.12/passage-cli-0.9.12-darwin-arm64.tar.gz"
      sha256 "95023df492341ae0218fb80c67b33704201e67a7c077b04e7e0044a497feaad2"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.12/passage-cli-0.9.12-darwin-amd64.tar.gz"
      sha256 "7c7b2950a9cff42bf25327f693dede78f6d49022e9d0c1669e60ab0a6bdb8dbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.12/passage-cli-0.9.12-linux-arm64.tar.gz"
      sha256 "0df0bb8cb14a0fbe23fe640c071c54559e55dc371e35dea8d68445f0ed3053eb"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.12/passage-cli-0.9.12-linux-amd64.tar.gz"
      sha256 "2b3309d68da6f3227792d240ab1af8cd1a3e45c15918c6ddf09ba551c6ea6ad3"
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
