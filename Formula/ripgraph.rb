class Ripgraph < Formula
  desc "Fast, standalone, zero-daemon Tree-sitter AST code graph and token-budgeted context packer"
  homepage "https://github.com/Tikkaaa3/ripgraph"
  version "0.12.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.4/ripgraph-macos-arm64.tar.gz"
      sha256 "ed3be0a0db4d803b7de42020ee29feccb325755da23b799307b942604533832c"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.4/ripgraph-macos-x64.tar.gz"
      sha256 "df5c2b8ace7a3517dc276b1c36f7494618048b7822ee822e274b9c69999f342d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.4/ripgraph-linux-arm64.tar.gz"
      sha256 "d48a0c860ad78c3c9c13ba8dcf491798c4467554c9eafd5a5091965a97f26035"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.4/ripgraph-linux-x64.tar.gz"
      sha256 "cb79388990ec3bdcb6e84f15dd59e5b8bb65c5edcfbf264515fd14c9674b824a"
    end
  end

  def install
    bin.install "ripgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripgraph --version")
  end
end
