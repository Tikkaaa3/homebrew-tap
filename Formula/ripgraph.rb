class Ripgraph < Formula
  desc "Fast, standalone, zero-daemon Tree-sitter AST code graph and token-budgeted context packer"
  homepage "https://github.com/Tikkaaa3/ripgraph"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.13.0/ripgraph-macos-arm64.tar.gz"
      sha256 "19d591e0edc6f1273a06b608f505952d15b89ab8d51f6a1e65799098387f3d57"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.13.0/ripgraph-macos-x64.tar.gz"
      sha256 "1c7107fd569d9ba4052971d0d5facd27490ca5ecd40d9e9b1ebaa65446f0c367"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.13.0/ripgraph-linux-arm64.tar.gz"
      sha256 "26297f72ce1c12315e5af77eb0601e4f34b969a57a493183718532d3a7c9c7bb"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.13.0/ripgraph-linux-x64.tar.gz"
      sha256 "45ae1a721e347bb077abab40aa10d4ce8b18f00ea559e0d44cd629455aca7fb7"
    end
  end

  def install
    bin.install "ripgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripgraph --version")
  end
end