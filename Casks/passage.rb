cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.15"
  sha256 arm:   "28bb0d2a737cb8e069c3f24f9f09cfa1ea4f47fe6b6ac98284b601eb497f6dcb",
         intel: "4d8f79be9c1cc2ca9ae6e6ba7a71e4d1fd8be219c0b91574c63df07fd75a0620"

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
