cask "mneme" do
  version "0.8.0"
  sha256 "5b5e0b6ee3a683e8394459ddf83591a9e2cc823cc6c7bb07216177ba3abdee57"

  url "https://github.com/Narqulie/mneme/releases/download/v#{version}/Mneme-#{version}.zip"
  name "Mneme"
  desc "Game library for native games, ROMs and games streamed from Sunshine"
  homepage "https://github.com/Narqulie/mneme"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Mneme.app"

  zap trash: "~/Library/Application Support/Mneme"
end
