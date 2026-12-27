class McpGate < Formula
  desc "Zero-trust local firewall, secret redactor, and flight recorder for AI Agents & MCP servers"
  homepage "https://github.com/0718lol/mcp-gate"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/0718lol/mcp-gate/releases/download/v#{version}/mcp-gate-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "156aa8b1096cab011e7cbf899adf2e0fbb5f8d7ac24d911227e74f63bdf37367"
    else
      url "https://github.com/0718lol/mcp-gate/releases/download/v#{version}/mcp-gate-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "db3fa5f733188057fb8300b083ed94689b7eee8914e319ecce24a8dd8e0e1b86"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/0718lol/mcp-gate/releases/download/v#{version}/mcp-gate-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49bd7774b4b439f5cabc715ba2bb185ad8c43fc747f8d5c38b3a2b4f555e815c"
    end
  end

  def install
    bin.install "mcp-gate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcp-gate --version")
  end
end
