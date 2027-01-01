cask "nolla-mail" do
  version "0.7.1"
  sha256 "14635329b7ddb76c527068f69a58f77ade78c34a8f63704f8f31226387f9bb9f"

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
