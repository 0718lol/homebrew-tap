class McpGate < Formula
  desc "Zero-trust local firewall, secret redactor, and flight recorder for AI Agents & MCP servers"
  homepage "https://github.com/0718lol/mcp-gate"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/0718lol/mcp-gate/releases/download/v#{version}/mcp-gate-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "df661eb8f2ebb3d1268816fb03a773ea52f03f06753ee714913937bed2be9f35"
    else
      url "https://github.com/0718lol/mcp-gate/releases/download/v#{version}/mcp-gate-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "f4e6ac4c322069e8818f87fc3931be0a532057cb166f55e0ae125a97f251ba98"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/0718lol/mcp-gate/releases/download/v#{version}/mcp-gate-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "91c44f32ea74d32edbed479bc4dccccb36fcf534e300458a6d7f4030836a7f06"
    else
      url "https://github.com/0718lol/mcp-gate/releases/download/v#{version}/mcp-gate-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a38cf2391f830a9c16a8d03662a47de314033ad20ef9f47fa15a2796bcbe97f4"
    end
  end

  def install
    bin.install "mcp-gate"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mcp-gate --version")
  end
end
