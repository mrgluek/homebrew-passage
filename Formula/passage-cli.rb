class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.13/passage-cli-0.9.13-darwin-arm64.tar.gz"
      sha256 "1cbdf1567eead617a3f5e26ca598b0b36193fb24993422e15a3b9de6e19f1c39"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.13/passage-cli-0.9.13-darwin-amd64.tar.gz"
      sha256 "747f65e7cde847c1cada1816fb916efa0d184f9166fb910431a58e264ede1baa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.13/passage-cli-0.9.13-linux-arm64.tar.gz"
      sha256 "b65913586ba210ba405d420843558c20a1564802b207b5eb4c0ed21b5659df7a"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.13/passage-cli-0.9.13-linux-amd64.tar.gz"
      sha256 "227a5672b91c093840f40ae09f37eacddf4f199788ec042b577b43cc13f2a982"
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
