cask "nolla-mail" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/Narqulie/nolla-mail/releases/download/v#{version}/Nolla-#{version}.zip"
  name "Nolla"
  desc "Mail app for a self-hosted Inbox Zero server"
  homepage "https://github.com/Narqulie/nolla-mail"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Nolla.app"

  zap trash: [
    "~/Library/Application Support/Nolla",
    "~/Library/Preferences/com.narqulie.nolla.plist",
  ]
end
