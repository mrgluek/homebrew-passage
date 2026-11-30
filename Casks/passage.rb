cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.13"
  sha256 arm:   "411c01444ed74c637a982b7052a7ba63e10240f9dba592c0f954858c3e1a6486",
         intel: "56eff07fc3b64a86b46a52d4c35c526dd080e67127816be4829d57c686f84aa6"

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
