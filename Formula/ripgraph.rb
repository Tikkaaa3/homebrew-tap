class Ripgraph < Formula
  desc "Fast, standalone, zero-daemon Tree-sitter AST code graph and token-budgeted context packer"
  homepage "https://github.com/Tikkaaa3/ripgraph"
  version "0.12.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.3/ripgraph-macos-arm64.tar.gz"
      sha256 "4600f191a6e933f73bbb67cfea889a0fbc0d34497d6b4256922becd881eb0ed9"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.3/ripgraph-macos-x64.tar.gz"
      sha256 "db63b2f7a7d612a0a3526edb3fba6cf4e05668abfd45e165f206272635a2768f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.3/ripgraph-linux-arm64.tar.gz"
      sha256 "659d65c03b03f0c64e797fec763c1f8901616dd35bea5204a5aedf221ea37442"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.3/ripgraph-linux-x64.tar.gz"
      sha256 "6626d30de33cf915e5fd266b4b565c0135a448f85908a52253f309185035f0b1"
    end
  end

  def install
    bin.install "ripgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripgraph --version")
  end
end
