class Assay < Formula
  desc "Policy-as-code gate for MCP agent tool calls with verifiable evidence"
  homepage "https://github.com/Rul1an/assay"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Rul1an/assay/releases/download/v8.1.0/assay-v8.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "adafc6ade9c29b9ab35f60f4f316d243569e95a9f0664e2ab22fb5a8d45b8d29"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v8.1.0/assay-v8.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "a2b3b99e2cff8c438805d0dadf49740a9d302759c3d9b4b01a8f22a0a0bed30c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rul1an/assay/releases/download/v8.1.0/assay-v8.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fde2f90cd282d43fc13629fbe7f37081b53841aec38be23a9d463f230dbea86a"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v8.1.0/assay-v8.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66030347004c348042643f8597921d7dfa6c57e453c78285b0a19e3dbee904da"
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
