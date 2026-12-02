cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.14"
  sha256 arm:   "ed399d2aecdac0a2af57f973dec5a586a1d9197ca31f39dea1816d93089d79b9",
         intel: "95889fc6ba34a4902c24b33805d18a2b3c8e65cd1c6fa42597a32a6bc685547f"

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
