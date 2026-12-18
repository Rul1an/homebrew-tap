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
      url "https://github.com/Rul1an/assay/releases/download/v9.1.0/assay-v9.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "d16f1339a44b88d8a62202ca5344f09f992bb7af8305f379f160d1e36ce1a349"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v9.1.0/assay-v9.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "5086ac2477b1ef23d79c770ea52f48804665b24fdd6e0037d9dc5503005dd4b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rul1an/assay/releases/download/v9.1.0/assay-v9.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2664234675a47313d52251ef81327d68a8430d2062f2c1a843abe6c828c4da20"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v9.1.0/assay-v9.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0b9ab99312a22f0842f65ebef92b3995866612f370531c8914be6db9598df8a"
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
