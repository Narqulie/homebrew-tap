cask "mneme" do
  version "0.3.0"
  sha256 "63fbbcaccf2a915a565212286828498bbef72e454eb847f491a9b83c38bf2a0a"

  url "https://github.com/Narqulie/mneme/releases/download/v#{version}/Mneme-#{version}.zip"
  name "Mneme"
  desc "Game library for native games, ROMs and games streamed from Sunshine"
  homepage "https://github.com/Narqulie/mneme"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Mneme.app"

  zap trash: "~/Library/Application Support/Mneme"
end
