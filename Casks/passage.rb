cask "passage" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.24"
  sha256 arm:   "761a4969708f4f414330ad28ccbee6e8578734dae115b28d5f200d010ac89370",
         intel: "60fcafcb5fbb9b3e9793a12b7bf7415df96c317f52062fcb5e9c695e150b6c4d"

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
