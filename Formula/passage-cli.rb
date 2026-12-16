class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.23/passage-cli-0.9.23-darwin-arm64.tar.gz"
      sha256 "de5da404db355022c413f90985fadecb54968bafcdda0efe31ec17ebd45a029e"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.23/passage-cli-0.9.23-darwin-amd64.tar.gz"
      sha256 "fe2bb1a5c1d73dd67a933a80eab9c62f46ea77ba366a58daaa703d5911eeef3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.23/passage-cli-0.9.23-linux-arm64.tar.gz"
      sha256 "9ac62976b9bfae49fda9c4c7478504e67aca4e3f83e283bd814909a16d8a5e01"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.23/passage-cli-0.9.23-linux-amd64.tar.gz"
      sha256 "55b421793496fa76ce224cc2d4d638ccaea573bc5249c8cff35f8e6d92a04ff2"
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
