cask "mailconnector" do
  version "1.0"
  sha256 "584e6cbfadacaceb5a2d16a7da21d4a63c37920080af7cdc36d96e69d036b241"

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
