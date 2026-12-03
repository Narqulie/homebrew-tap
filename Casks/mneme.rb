cask "mneme" do
  version "0.4.0"
  sha256 "3b0aeb05e15bcbff8b31de70caa29806e7f07339f43dc287c00cdabc5bea8d9f"

  url "https://github.com/Narqulie/mneme/releases/download/v#{version}/Mneme-#{version}.zip"
  name "Mneme"
  desc "Game library for native games, ROMs and games streamed from Sunshine"
  homepage "https://github.com/Narqulie/mneme"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Mneme.app"

  zap trash: "~/Library/Application Support/Mneme"
end
