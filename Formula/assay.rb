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
      url "https://github.com/Rul1an/assay/releases/download/v9.3.0/assay-v9.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "282e014cd5dca2981579bd609f509718630d30920c7b8279d5056f557cfe5a6f"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v9.3.0/assay-v9.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "2d86335aaccf5746bf1c4734389b4e6edf3ef80e0e8cb5a22b1ef1df8d77e2ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rul1an/assay/releases/download/v9.3.0/assay-v9.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "64c14a6609df42254a831699fd390205e2f71d968a56c4b1cce4ca729fa89ae4"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v9.3.0/assay-v9.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c75884234b6e3b383d1a877b457b2de7c669812365d389f30a1da91091708e0"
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
