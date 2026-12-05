class Ripgraph < Formula
  desc "Fast, standalone, zero-daemon Tree-sitter AST code graph and token-budgeted context packer"
  homepage "https://github.com/Tikkaaa3/ripgraph"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.11.0/ripgraph-macos-arm64.tar.gz"
      sha256 "0432264ac15c70c1787c6c1c4c4dea2184fc6317a19155287851e60f26e0885d"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.11.0/ripgraph-macos-x64.tar.gz"
      sha256 "4736790dc38a1b288031539b87cea42f879496afc203c29c6295fa05cf48b0de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.11.0/ripgraph-linux-arm64.tar.gz"
      sha256 "abd6d75af140a49769f333543afca853a395544d7449ca2e7126ea13eb5a4f09"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.11.0/ripgraph-linux-x64.tar.gz"
      sha256 "4c760379b9722b734337b6d0dd2fc7bc2fbab825f8fca1113fcd5a5e0eb952a3"
    end
  end

  def install
    bin.install "ripgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripgraph --version")
  end
end
