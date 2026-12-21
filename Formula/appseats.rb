class Appseats < Formula
  desc "Wrangler-style CLI, local Ed25519 simulator, and MCP server for AppSeats"
  homepage "https://appseats.com"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/appseats/homebrew-tap/releases/download/v#{version}/appseats-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "c877fd6b51442dd1b426d6cf4648ecfdccbdd863c0efae4c79bcab73dc66e151"
    else
      url "https://github.com/appseats/homebrew-tap/releases/download/v#{version}/appseats-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "12bc0256469b18438e69fbaf0f6a164f72edd01f8c2f281c5197b13063b4c9d4"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/appseats/homebrew-tap/releases/download/v#{version}/appseats-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "969efc459dffdfae73fc2bc6fa7cdecf9fe72416d8d142f5f61a0ac4b470335c"
    end
  end

  def install
    bin.install "appseats"
  end

  test do
    assert_match "appseats", shell_output("#{bin}/appseats --version")
    assert_match "bin appseats", shell_output("#{bin}/appseats spec")
  end
end
