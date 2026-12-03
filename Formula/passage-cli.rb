class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.16/passage-cli-0.9.16-darwin-arm64.tar.gz"
      sha256 "ea7bd612722bdf4ae830b4ca19de6f1b9f69343c1bd6fa6c706d8d39ea9a24f7"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.16/passage-cli-0.9.16-darwin-amd64.tar.gz"
      sha256 "acc1d9ab0f7c305a906a06495c5e75c7cbfc349de217bd52a007a8f3925c6b09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.16/passage-cli-0.9.16-linux-arm64.tar.gz"
      sha256 "19a692f720d1ecb9319ec7e67cd8c04989bf4c5c69a6f8cf8e45642346ec6aad"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.16/passage-cli-0.9.16-linux-amd64.tar.gz"
      sha256 "858114f4b2453adb993e4ad1c6a29ddd403247f5578493b046eb14a83afc337f"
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
