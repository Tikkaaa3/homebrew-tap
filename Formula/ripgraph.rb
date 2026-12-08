class Ripgraph < Formula
  desc "Fast, standalone, zero-daemon Tree-sitter AST code graph and token-budgeted context packer"
  homepage "https://github.com/Tikkaaa3/ripgraph"
  version "0.14.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.14.1/ripgraph-macos-arm64.tar.gz"
      sha256 "fbe305773b6a34c4039dd5c3b38e3b80b8342670700a858e9cfdd2b9dd37fc41"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.14.1/ripgraph-macos-x64.tar.gz"
      sha256 "6afead98a1a62b06d57f4df75a293c816cde7f92d2d6c978582421db503d6fa9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.14.1/ripgraph-linux-arm64.tar.gz"
      sha256 "46bef3224bc5c0088ebb690b63f3a84a0f6d7aa20e2f0eb67dad6aab67b27006"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.14.1/ripgraph-linux-x64.tar.gz"
      sha256 "7285df83fd7ae35f02549a9b2ca0694eb612dddfcb485a42e527ddfb620c8d59"
    end
  end

  def install
    bin.install "ripgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripgraph --version")
  end
end