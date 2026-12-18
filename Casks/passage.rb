cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.25"
  sha256 arm:   "88ca3f70930d58eb28a85859a602c9cac3f579aa5c78096f830411c8532a74d4",
         intel: "80fb17fc2ed4fa3525ad09008ccbec3cc5a5ba76e141966c624f50562e1625d5"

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
