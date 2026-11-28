cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.11"
  sha256 arm:   "d6ab30968d9c7725206fa8a0413a636e1c4ad72ec6bbef773bf6deee8d051838",
         intel: "52f327ce1df09bc5b0f217288ef75992530aa7bd3a40f4afd89009ef094351d2"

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
