cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.17"
  sha256 arm:   "ab5b091aaae0d89b959a0bd91356236f035a3b3b2465b1be6363414883febad7",
         intel: "fe7aa5d3fa473519a2942dced79459a9f79b159b8dbea04da83739f364a1514e"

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
