class PassageCli < Formula
  desc "Local SOCKS5 proxy for messaging apps (command-line)"
  homepage "https://passage.gluek.info"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.24/passage-cli-0.9.24-darwin-arm64.tar.gz"
      sha256 "3ef8f7de246d10cbb1f940c2660a68fcd7bf920dfd517204ceba6677b32f129b"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.24/passage-cli-0.9.24-darwin-amd64.tar.gz"
      sha256 "9e170902e036ace580fb877ce23221a972c9608796b7ea3dbbb1cfb24405eaaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.24/passage-cli-0.9.24-linux-arm64.tar.gz"
      sha256 "a3b9bd8b0872aa54856c3855bdbd5dc2797d12dd1879604eebcafed6ca4645b2"
    end
    on_intel do
      url "https://github.com/mrgluek/passage/releases/download/v0.9.24/passage-cli-0.9.24-linux-amd64.tar.gz"
      sha256 "5b0f40c10c295ca64746ab72c8e6d96c5a95271755f8fb5e960c79eaadf2a6f7"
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
