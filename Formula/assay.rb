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
      url "https://github.com/Rul1an/assay/releases/download/v9.0.0/assay-v9.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "48db81c73ea75b72cb724f6bcf4786418a48e031a0d1c6565cf1d6ff9d44d64f"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v9.0.0/assay-v9.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "134fa5e12158f87205c23811ec137999c046ded64d7b0aecac274513a8a4d9e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rul1an/assay/releases/download/v9.0.0/assay-v9.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f351b0d9d915f8e8b104cb176a7fcebd27957c7180dd6cd7a0ec1f06bcd5a41b"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v9.0.0/assay-v9.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "27f4688b507a8786ec2fa0f0231ce49001a4b8b40845129f50a441157b682643"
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
