class Ripgraph < Formula
  desc "Fast, standalone, zero-daemon Tree-sitter AST code graph and token-budgeted context packer"
  homepage "https://github.com/Tikkaaa3/ripgraph"
  version "0.12.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.2/ripgraph-macos-arm64.tar.gz"
      sha256 "94cfc1d0402dacaa5a6522e85caa17f5d4b0734024f503036c59bb21e115cf2d"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.2/ripgraph-macos-x64.tar.gz"
      sha256 "4d28113235abfb12bb172dd1b31e9ef8859380a2cf4b1b92ee5a82eab078b668"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.2/ripgraph-linux-arm64.tar.gz"
      sha256 "36b6ff013ee9d74ba64e2a2122b94ddc404f2e33b50e899eed09307db63a5ad5"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.2/ripgraph-linux-x64.tar.gz"
      sha256 "80b498e4d0c6eabd1623fbb60b2b6fef4ff10636d3add26f942134dd0391db2a"
    end
  end

  def install
    bin.install "ripgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripgraph --version")
  end
end