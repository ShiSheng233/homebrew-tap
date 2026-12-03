cask "mailconnector" do
  version "1.1"
  sha256 "8d940557b5900919f5f7c91939980d2a1bea5d7cefc431252b8c784b92082c5f"

  url "https://github.com/ShiSheng233/MailConnector/releases/download/v#{version}/MailConnector-#{version}.zip"
  name "MailConnector"
  desc "Connects Apple Mail to MCP clients through a secure tunnel"
  homepage "https://github.com/ShiSheng233/MailConnector"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "MailConnector.app"

  uninstall quit: "dev.shisheng.mailconnector"

  # The tunnel runtime key stays in the login keychain.
  zap trash: "~/Library/Preferences/dev.shisheng.mailconnector.plist"
end
