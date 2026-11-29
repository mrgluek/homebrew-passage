cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.12"
  sha256 arm:   "6c065c278829dd080f72f88e34d8218a3e41c7dc8377493a318c074c2bdbaead",
         intel: "16d86a1eb921faca459eb970a27851047f43996aff505a9030219275595ccd16"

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
