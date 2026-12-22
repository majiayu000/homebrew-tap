class RustLitellmGateway < Formula
  desc "High-performance AI gateway with OpenAI-compatible APIs"
  homepage "https://github.com/majiayu000/litellm-rs"
  version "0.11.1"
  license "MIT"

  depends_on :macos

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/majiayu000/litellm-rs/releases/download/v0.11.1/rust-litellm-gateway-v0.11.1-macos-aarch64.tar.gz"
    sha256 "2cbfd7b43ad63baa4d1d130bbdc15250e24727128cd7ba3314f55fb79734c213"
  elsif OS.mac?
    url "https://github.com/majiayu000/litellm-rs/releases/download/v0.11.1/rust-litellm-gateway-v0.11.1-macos-x86_64.tar.gz"
    sha256 "30009adc85a773a649079a5915837488abdfeec0051062133ef4a8c6aab98412"
  end

  def install
    bin.install "gateway"
  end

  test do
    assert_match "gateway #{version}", shell_output("#{bin}/gateway --version")
  end
end
