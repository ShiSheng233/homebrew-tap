cask "xhpc" do
  version "0.1.1"
  sha256 "fa2c6c12c74756851e40da5303589ba5f6e5dd3696969a31d89b417c2380e4ca"

  url "https://github.com/ShiSheng233/xhpc/releases/download/v#{version}/xhpc-#{version}.zip"
  name "XJTLU HPC"
  desc "SSH and Slurm client for XJTLU HPC with a dashboard, CLI and MCP server"
  homepage "https://github.com/ShiSheng233/xhpc"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "XJTLU HPC.app"
  binary "XJTLU HPC.app/Contents/Helpers/xhpc"

  uninstall quit: "dev.shisheng.xhpc"

  zap trash: [
    "~/Library/Caches/dev.shisheng.xhpc",
    "~/Library/Preferences/dev.shisheng.xhpc.plist",
    "~/Library/Saved Application State/dev.shisheng.xhpc.savedState",
  ]
end
