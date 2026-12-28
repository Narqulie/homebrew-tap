cask "nolla-mail" do
  version "0.2.0"
  sha256 "547d5442a2d0fdb9f8515a9baa273fc614c1f78a80cc78647b887f82094da24c"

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
