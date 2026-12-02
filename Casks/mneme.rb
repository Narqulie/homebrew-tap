cask "mneme" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/Narqulie/mneme/releases/download/v#{version}/Mneme-#{version}.zip"
  name "Mneme"
  desc "Game library for native games, ROMs and games streamed from Sunshine"
  homepage "https://github.com/Narqulie/mneme"

  depends_on macos: :tahoe

  app "Mneme.app"

  zap trash: "~/Library/Application Support/Mneme"

  caveats <<~EOS
    Mneme is not notarized yet, so macOS blocks the first launch.
    Allow it once with either:
      xattr -dr com.apple.quarantine #{appdir}/Mneme.app
    or System Settings > Privacy & Security > Open Anyway.
  EOS
end
