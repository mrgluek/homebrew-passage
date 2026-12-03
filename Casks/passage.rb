cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.16"
  sha256 arm:   "b54433e43fc6aae3a63b06233f0e1fb780f12b291160dbb01beb0bc0b593c306",
         intel: "098bb82dfa9af8ddd6116097821a9fad060d1d81b00e3bcf7eb3ff41d4ee916f"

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
