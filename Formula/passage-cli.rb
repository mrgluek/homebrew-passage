class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.17/passage-cli-0.9.17-darwin-arm64.tar.gz"
      sha256 "707e76fcb70fa7947596ce6309f30fe5c71af537fe11fdc8055e6cd24eb347a0"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.17/passage-cli-0.9.17-darwin-amd64.tar.gz"
      sha256 "e20a498073c4004f28b8accdd79cab4f656f8546146e33e93def70ac632766f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.17/passage-cli-0.9.17-linux-arm64.tar.gz"
      sha256 "b0a59c2383db60a2df962858f42b8677bd64e32c1a91fdc9e756eef8c1310429"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.17/passage-cli-0.9.17-linux-amd64.tar.gz"
      sha256 "c43b56ed0a45649040f3ffa1da0e4feab6cc926685d6dfd57c3e98a764886bd9"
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
