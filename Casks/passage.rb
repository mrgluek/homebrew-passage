cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.19"
  sha256 arm:   "e6256212e19a909f3a48ab0c7613c562a7cbc94046bdefd407102d1715911445",
         intel: "d768c066a982e579d5d5e31a428a3bb9405d7328c5ca053a8afcd58fd75f6093"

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
