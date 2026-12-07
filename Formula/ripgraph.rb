class Ripgraph < Formula
  desc "Fast, standalone, zero-daemon Tree-sitter AST code graph and token-budgeted context packer"
  homepage "https://github.com/Tikkaaa3/ripgraph"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.14.0/ripgraph-macos-arm64.tar.gz"
      sha256 "c32c689d3dca230944f31308ba921ff6782beb9f50aa29d6c2a11f98dc50b749"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.14.0/ripgraph-macos-x64.tar.gz"
      sha256 "b99a72143c075418ccad025d43ad6df0cf2ba05d4c13abad66c5d824003ed79c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.14.0/ripgraph-linux-arm64.tar.gz"
      sha256 "b309a6fa610c5552cc4db19bee0b2e502c3929115dae1f37a85512dc859d1e97"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.14.0/ripgraph-linux-x64.tar.gz"
      sha256 "04becef001f5cbc25697d7453451199d4622cba8ebbd36c789004599d080585f"
    end
  end

  def install
    bin.install "ripgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripgraph --version")
  end
end