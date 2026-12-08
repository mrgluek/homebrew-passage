class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.19/passage-cli-0.9.19-darwin-arm64.tar.gz"
      sha256 "d7080d537f9c8360bfe83d5b04701e4246a2e5eb9cb71373c251c8b0b33d2315"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.19/passage-cli-0.9.19-darwin-amd64.tar.gz"
      sha256 "80c56a0de4bae7005f0d924ff60f177b14463931f0f968cdf451f33d3fc485ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.19/passage-cli-0.9.19-linux-arm64.tar.gz"
      sha256 "7815540e10c3721104897d1d6a77d7a5dfc003fdc533765235638e9d13447a26"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.19/passage-cli-0.9.19-linux-amd64.tar.gz"
      sha256 "7ebd410f8891edc4bab382fc471c9b141af2074c9f3f9643b6f2e0f19d1a55b4"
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
