cask "xhpc" do
  version "0.2.1"
  sha256 "5d3360f18606f0621f8810df4be5e746a72f73abf1206c20685a212bf0987813"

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
