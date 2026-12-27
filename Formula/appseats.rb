class Appseats < Formula
  desc "Wrangler-style CLI, local Ed25519 simulator, and MCP server for AppSeats"
  homepage "https://appseats.com"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/appseats/homebrew-tap/releases/download/v#{version}/appseats-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "11239a36bc9f4d4621b18df076c07e809123ed5bce6305a075b0a9d0362f6c1b"
    else
      url "https://github.com/appseats/homebrew-tap/releases/download/v#{version}/appseats-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "8b76faebb2eda991620da15a0b298ba1166b3cbf419404d3aa6f753882f4a002"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/appseats/homebrew-tap/releases/download/v#{version}/appseats-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04dd4b49c2551405168ab369eff016f402d22fa5dd60844f78ecfc393ab5a6c5"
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
