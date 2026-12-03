cask "mneme" do
  version "0.6.0"
  sha256 "fe2154e618b3b4a891e704ba092248bcde0910ac46e87413cf8d7ea8b439dbbb"

  url "https://github.com/Narqulie/mneme/releases/download/v#{version}/Mneme-#{version}.zip"
  name "Mneme"
  desc "Game library for native games, ROMs and games streamed from Sunshine"
  homepage "https://github.com/Narqulie/mneme"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Mneme.app"

  zap trash: "~/Library/Application Support/Mneme"
end
