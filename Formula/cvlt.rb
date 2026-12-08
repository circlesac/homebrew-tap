class Cvlt < Formula
  desc "1Password-compatible secrets CLI for Circles Vault"
  homepage "https://github.com/circlesac/vault"
  version "26.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/circlesac/vault/releases/download/v#{version}/cvlt-darwin-arm64.tar.gz"
      sha256 "f1bcc083d1eec862e5891eec85b75773a33037c82de3c2edc8692c8f2c1e2609"
    end
    on_intel do
      url "https://github.com/circlesac/vault/releases/download/v#{version}/cvlt-darwin-amd64.tar.gz"
      sha256 "5bb087dbcadc6762b715dff1d0195e0ec51beddc5d3870c34af3fb83e11e8e53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/circlesac/vault/releases/download/v#{version}/cvlt-linux-arm64.tar.gz"
      sha256 "8a0f3b616f78795e87be1a5095644005439cb9c25d8ce52ce5dfcd0374ff76e0"
    end
    on_intel do
      url "https://github.com/circlesac/vault/releases/download/v#{version}/cvlt-linux-amd64.tar.gz"
      sha256 "f7101f4c7e2556c5c5654f4d4c9c16cfa8d94b131ff041ed239d275785a3118c"
    end
  end

  def install
    bin.install "cvlt"
  end

  test do
    system bin/"cvlt", "--help"
  end
end
