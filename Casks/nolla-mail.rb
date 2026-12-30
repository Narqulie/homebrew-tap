cask "nolla-mail" do
  version "0.3.0"
  sha256 "e5061991f7192e1655ebb60e52b9064f44e93d76501592ef41908628151a16cd"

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
