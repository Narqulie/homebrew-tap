cask "mneme" do
  version "0.1.0"
  sha256 "ab8938bb604ec580e5438c7f5cbd8551cc57c7fefdb2c718fcfd78b2bb35569f"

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
