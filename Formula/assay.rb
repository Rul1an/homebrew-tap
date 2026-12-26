class Assay < Formula
  desc "Check MCP tool calls against a policy and review the decisions offline"
  homepage "https://github.com/Rul1an/assay"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Rul1an/assay/releases/download/v9.2.0/assay-v9.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "fa5d8a2d6fc04a296a3530ec7f636775881c973e493dd0fe1e722228a4139935"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v9.2.0/assay-v9.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "2abd87f899faab092cca249b7850dae5e4601b701bdc744e405650946fef2eee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rul1an/assay/releases/download/v9.2.0/assay-v9.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ebf2bbdd92f540a9afaca2a77fed9bcff3b37f8f2f3e79e2534652b234f0edde"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v9.2.0/assay-v9.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79841c64a233cc2a4daf27d4d2da7c4a01e3ff27ec8969042c81984919e21b35"
    end
  end

  def install
    bin.install "assay", "assay-mcp-server"
  end

  test do
    assert_match "assay #{version}", shell_output("#{bin}/assay --version")
    assert_match "assay-mcp-server #{version}", shell_output("#{bin}/assay-mcp-server --version")
  end
end
