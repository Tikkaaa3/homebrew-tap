class Ripgraph < Formula
  desc "Fast, standalone, zero-daemon Tree-sitter AST code graph and token-budgeted context packer"
  homepage "https://github.com/Tikkaaa3/ripgraph"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.10.0/ripgraph-macos-arm64.tar.gz"
      sha256 "f81fbae4b8c6a417f49c053d7b7bc08f1f58c4a4f9cf623c23581b1e694043ae"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.10.0/ripgraph-macos-x64.tar.gz"
      sha256 "6db0266d992a3d2a9148773a80b334cd59bbde8400cbdbe9381ffc282a09242b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.10.0/ripgraph-linux-arm64.tar.gz"
      sha256 "aeaf18bb2a9dfd008803ce0b9fd97ee4ccca4976e743553e9e0c1e011ba05caa"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.10.0/ripgraph-linux-x64.tar.gz"
      sha256 "c50f4e65cfa1353e879b43dd2ddba335222254251b0bf2b7e09fea88ab6fe646"
    end
  end

  def install
    bin.install "ripgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripgraph --version")
  end
end
