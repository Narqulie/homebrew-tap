cask "mneme" do
  version "0.7.0"
  sha256 "6dc3a806c101215ac169455599b7a5ac968c8b3c8aab9919ea1b27996f9ee4ba"

  url "https://github.com/Narqulie/mneme/releases/download/v#{version}/Mneme-#{version}.zip"
  name "Mneme"
  desc "Game library for native games, ROMs and games streamed from Sunshine"
  homepage "https://github.com/Narqulie/mneme"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Mneme.app"

  zap trash: "~/Library/Application Support/Mneme"
end
