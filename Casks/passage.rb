cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.10"
  sha256 arm:   "7bf8a6dce07007459e3a8e2a4e927c753682f22e0c42de2f20a4389def349dfe",
         intel: "61787687a0f6d27b592030dd7487f3d6f25e80244fa8d8eaa0d4944bb672faf6"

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
