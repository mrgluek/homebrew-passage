cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.21"
  sha256 arm:   "873443132ef5caf48ae88f81202df7a7648cc2bd8c1c2bfd85b3883c618a6cbf",
         intel: "14bfb306e9d45f2c2c5086b6568befa64d39c97e79f82749f7a05bb02357ff8f"

  url "https://github.com/mrgluek/passage/releases/download/v#{version}/passage-#{version}-darwin-#{arch}.zip"
  name "Passage"
  desc "Local SOCKS5 proxy for messaging apps"
  homepage "https://passage.gluek.info"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Passage.app"

  # The app is signed ad hoc, not notarized: remove the download quarantine.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Passage.app"],
                   must_succeed: false
  end

  zap trash: "~/Library/Application Support/Passage"
end
