class Ripgraph < Formula
  desc "Fast, standalone, zero-daemon Tree-sitter AST code graph and token-budgeted context packer"
  homepage "https://github.com/Tikkaaa3/ripgraph"
  version "0.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.1/ripgraph-macos-arm64.tar.gz"
      sha256 "0b39566f512d6e99fcca8090089218c79a878fee92972b1de130b82119298300"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.1/ripgraph-macos-x64.tar.gz"
      sha256 "c7b3b844c2e5aae66d852b16e113077acec74a322637b9f28f2e01833cc07a74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.1/ripgraph-linux-arm64.tar.gz"
      sha256 "134b4f9ad841f67ccf7adffd480df92325a358392d8780f60b83b7dcc22636ba"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.1/ripgraph-linux-x64.tar.gz"
      sha256 "97c29d94de08d44d91a3e286f7230f0897d8b58d5f0f77ed400da9a5c4e8adba"
    end
  end

  def install
    bin.install "ripgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripgraph --version")
  end
end