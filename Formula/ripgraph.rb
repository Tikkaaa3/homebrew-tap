class Ripgraph < Formula
  desc "Fast, standalone, zero-daemon Tree-sitter AST code graph and token-budgeted context packer"
  homepage "https://github.com/Tikkaaa3/ripgraph"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.10.1/ripgraph-macos-arm64.tar.gz"
      sha256 "edff8353f767b349d680a5d3d9e642a5e6c7fe80c568c63814de714aa6dbf4fd"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.10.1/ripgraph-macos-x64.tar.gz"
      sha256 "3241cd5453ca662d84a05eb13175019c1a8ee1cd90f0ca29df707bf82ddaa753"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.10.1/ripgraph-linux-arm64.tar.gz"
      sha256 "9855dcf91167432f9f3d5036ca1722f8e406852cc423facaf6037aa3e9d13efa"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.10.1/ripgraph-linux-x64.tar.gz"
      sha256 "9faea975b06001a0fe852ec608e3933c522699b39388f864ca107fab4fc98d2f"
    end
  end

  def install
    bin.install "ripgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripgraph --version")
  end
end
