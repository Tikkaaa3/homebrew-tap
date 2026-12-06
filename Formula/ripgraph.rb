class Ripgraph < Formula
  desc "Fast, standalone, zero-daemon Tree-sitter AST code graph and token-budgeted context packer"
  homepage "https://github.com/Tikkaaa3/ripgraph"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.0/ripgraph-macos-arm64.tar.gz"
      sha256 "2e30a325f57a267c675b02bf5a9e7ad515e202956dceab7b223fc35661422fe5"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.0/ripgraph-macos-x64.tar.gz"
      sha256 "4b3b14b290bd3868ce2840483a08ea59daf59615496b178c64f12a4beee674a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.0/ripgraph-linux-arm64.tar.gz"
      sha256 "6051f105d1ba91a403407d75e0868d281c07fd4b41194af373053925c187f18a"
    end
    on_intel do
      url "https://github.com/Tikkaaa3/ripgraph/releases/download/v0.12.0/ripgraph-linux-x64.tar.gz"
      sha256 "52a32cc1e9519742fd0c46229ba9305ccb86cb325fab6a564c90696b32a45b93"
    end
  end

  def install
    bin.install "ripgraph"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripgraph --version")
  end
end
