class Holla < Formula
  desc "CLI tool that acts as you on messaging platforms"
  homepage "https://github.com/circlesac/holla-cli"
  version "26.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/circlesac/holla-cli/releases/download/v#{version}/holla-darwin-arm64.tar.gz"
      sha256 "b72cac02c4cb3e9e6d9669849dc3f08323e5ca5407695da93bbbcd5856960c77"
    end
    on_intel do
      url "https://github.com/circlesac/holla-cli/releases/download/v#{version}/holla-darwin-x64.tar.gz"
      sha256 "abcf95cebdb5ae8c175f699357f08f4592c339d6369834e3b97800981e084fbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/circlesac/holla-cli/releases/download/v#{version}/holla-linux-arm64.tar.gz"
      sha256 "59efc8c89bf649fb1754060bd2a740aec5afb5379a5f7d7cbc46d5b6a67f0566"
    end
    on_intel do
      url "https://github.com/circlesac/holla-cli/releases/download/v#{version}/holla-linux-x64.tar.gz"
      sha256 "fa706994bc3a123479ca7c5f77de539ee3f0ef5c6b06ca289dbe85d17257fb02"
    end
  end

  def install
    bin.install "holla"
  end

  test do
    system "#{bin}/holla", "--help"
  end
end
