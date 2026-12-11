cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.20"
  sha256 arm:   "f4659ad6bffeb5591aff05793d87a8cbc8eb65ca085b09ae42022e2766263f22",
         intel: "2deb9f5a3b81a017946987a2875cf00d739f7cda3fe9a45b8d3f01ce940cfbe6"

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
