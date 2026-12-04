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
      url "https://github.com/Rul1an/assay/releases/download/v8.2.0/assay-v8.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "aa151733ad702fd53015b8114d97bbc08e72754252530b8080b3c4707ab8f27a"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v8.2.0/assay-v8.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "e1d9483808e159e17cbc71f14713e049248101470c3990a4dac806e6fb8c8251"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rul1an/assay/releases/download/v8.2.0/assay-v8.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf5870e70a88998c4fc5d07ab28a2f990df3959f89ba501619ebaeff75e755b3"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v8.2.0/assay-v8.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab635149fc45d5f122fd4ae35a307a1fa270ea735b7f49ffd62f0a86e194ac73"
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
