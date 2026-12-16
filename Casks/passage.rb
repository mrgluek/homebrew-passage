cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.23"
  sha256 arm:   "5c8eb1bee453aaec40533436ee1db749f8c6d6966576c72f6375fc4d4643c7ec",
         intel: "6403c4c2b25af88ae1c102ecdf62cf2100a5ddc8a11198e88b612151dce4bb77"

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
