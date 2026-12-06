class Ripgraph < Formula
  desc "Fast, standalone, zero-daemon Tree-sitter AST code graph and token-budgeted context packer"
  homepage "https://github.com/Tikkaaa3/ripgraph"
  version "0.12.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.5/ripgraph-macos-arm64.tar.gz"
      sha256 "d3748c77da3a2f5e0ce8736f9692d537f976a340011981df49a250ff5f1de2bf"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.5/ripgraph-macos-x64.tar.gz"
      sha256 "bd3272a052cab309da462b4c82c5624861bdc5164189b532c241ee3bd0d0b5ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.5/ripgraph-linux-arm64.tar.gz"
      sha256 "bd5302c040da0f6d4557872506ea1898424ebb4adfb24b6af4a695385bc71776"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.5/ripgraph-linux-x64.tar.gz"
      sha256 "099147a5f3b7d52e1f3387cdec9504343cfae0cb7b5c9e07a0963b8197fc7689"
    end
  end

  def install
    bin.install "ripgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripgraph --version")
  end
end
