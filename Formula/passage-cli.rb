class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.20/passage-cli-0.9.20-darwin-arm64.tar.gz"
      sha256 "dbda8412da48dfa14a622a5d93f878f470a4e69f78edaeeb52ce2241614a36b9"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.20/passage-cli-0.9.20-darwin-amd64.tar.gz"
      sha256 "1f7d1045677d6703a151bff8f66b2ce56ffe34bdba5afdd6f2b6e85ea824cba2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.20/passage-cli-0.9.20-linux-arm64.tar.gz"
      sha256 "91ae76aeb91d9c3c0d0075fc10d83e47d5a0e5f24cc834a9dd28bab522df54f3"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.20/passage-cli-0.9.20-linux-amd64.tar.gz"
      sha256 "b6d0d19af65b26c04f6cc7c4dabd98bd1472582bbc7ea6ee1042c2097db7f704"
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
