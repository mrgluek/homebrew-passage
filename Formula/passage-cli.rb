class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.25/passage-cli-0.9.25-darwin-arm64.tar.gz"
      sha256 "10d2e003112d9578a2f0159f7c1c64250b5e4e202ae2ebc99185cdab8c64457d"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.25/passage-cli-0.9.25-darwin-amd64.tar.gz"
      sha256 "d1ca0d24d9e0a2790ccff88bf040f84a1feaf092c889923ac4abb85a7c627df5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.25/passage-cli-0.9.25-linux-arm64.tar.gz"
      sha256 "80c006886f086ca0b63249968dae305c4f5664c8140ef691d216844a182b7c66"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.25/passage-cli-0.9.25-linux-amd64.tar.gz"
      sha256 "e1016aec91f79d0f684db07ad0259512c2986bf2043474f8a70558cad76a3bd8"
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
