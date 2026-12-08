cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.18"
  sha256 arm:   "1e620af2723830ec9470bc97ef73863d777ea57ee64a3e7f5b34b36fd36001a1",
         intel: "c7f7eaa82fbfcbd36d73688c9943a0eaaf90303da321a14031600517a207310b"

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
