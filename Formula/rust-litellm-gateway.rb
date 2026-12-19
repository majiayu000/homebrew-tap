class RustLitellmGateway < Formula
  desc "High-performance AI gateway with OpenAI-compatible APIs"
  homepage "https://github.com/majiayu000/litellm-rs"
  version "0.11.0"
  license "MIT"

  depends_on :macos

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/majiayu000/litellm-rs/releases/download/v0.11.0/rust-litellm-gateway-v0.11.0-macos-aarch64.tar.gz"
    sha256 "b7887f5695b320dbded2f7a36536208fa7985ec24d2728efbe292b3953219eea"
  elsif OS.mac?
    url "https://github.com/majiayu000/litellm-rs/releases/download/v0.11.0/rust-litellm-gateway-v0.11.0-macos-x86_64.tar.gz"
    sha256 "85cd892f290ed762fb9781a15677977ba3ae86a5d42c560dd7749f1167114542"
  end

  def install
    bin.install "gateway"
  end

  test do
    assert_match "gateway #{version}", shell_output("#{bin}/gateway --version")
  end
end
