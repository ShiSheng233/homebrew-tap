cask "xhpc" do
  version "0.2.0"
  sha256 "9fcfdd2d2bbe85e47a685f50c9ded1d6badb78507524e3e14284d93fd4436331"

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
