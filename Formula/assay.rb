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
      url "https://github.com/Rul1an/assay/releases/download/v8.1.1/assay-v8.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "5a4a3b40b63b3ff8be4962d7642c75541f260dabb8313e9c831df2419b44429a"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v8.1.1/assay-v8.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "e27e53b5d559e1d4b415bf7d5b197b976b22f2cf92f93208cd5d676ede51390c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Rul1an/assay/releases/download/v8.1.1/assay-v8.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a285539ded1ba14497cb03e268c5495ee4dd4d22868454cc4708f25bc528904a"
    end
    on_intel do
      url "https://github.com/Rul1an/assay/releases/download/v8.1.1/assay-v8.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37f57c24f443c95f803cc3dca2a17d0cbf815ace05f7657ce2b78bbe065f44f6"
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
