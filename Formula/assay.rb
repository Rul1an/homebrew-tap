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
      url "https://github.com/Rul1an/assay/releases/download/v9.4.0/assay-v9.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "4a6ea577ed0703e36abce618d8dd68985127c25fc38dbd6dacb2015c8fd02c4d"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v9.4.0/assay-v9.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "14a2892700af3297bf1b7c685d3bb9bba0a513094d1dae9e10684835d5ea9df1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rul1an/assay/releases/download/v9.4.0/assay-v9.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "309e69470edd758c50500e505199da29e5a0b81ddfa553098502696bf3640840"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v9.4.0/assay-v9.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c77447746a7e2a17d7631b3e9eca96215b66d01ba40dae4d5d67743fd1d747f"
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
