# typed: false
# frozen_string_literal: true

class Remem < Formula
  desc "Persistent memory for Claude Code and Codex"
  homepage "https://github.com/majiayu000/remem"
  version "0.7.17"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.17/remem-darwin-x64.tar.gz"
      sha256 "23333dfecf06e37696626addc78910816999e2167ddaeee42f41f6836e18b81d"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.17/remem-darwin-arm64.tar.gz"
      sha256 "8ed1d843be40747ea1f51b663283b2f43a06e9c3df367168cd5bc51a009beb42"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.17/remem-linux-x64.tar.gz"
      sha256 "45b62693a502276e0229e3d4470b42cf51196adeea293ae1ab5571f2ae774733"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.17/remem-linux-arm64.tar.gz"
      sha256 "60bac16d631346dd4bdb9bd93135672d896fcb6a5df53b918bc7f2837e813db5"
    end
  end

  def install
    bin.install "remem" => "remem"
    if OS.mac? && Hardware::CPU.arm?
      unless quiet_system "codesign", "--verify", bin/"remem"
        system "codesign", "--force", "--sign", "-", bin/"remem"
      end
    end
  end

  def caveats
    <<~EOS
      Finish agent integration after installing the binary by choosing
      the agent configuration to create:

        REMEM_INSTALL_BINARY=#{opt_bin}/remem remem install --target codex
        REMEM_INSTALL_BINARY=#{opt_bin}/remem remem install --target claude
        REMEM_INSTALL_BINARY=#{opt_bin}/remem remem install --target all

      If Claude Code or Codex CLI config directories already exist,
      auto-detection is also available:

        REMEM_INSTALL_BINARY=#{opt_bin}/remem remem install

      Run remem doctor to verify or troubleshoot the integration.
    EOS
  end

  test do
    assert_match "remem 0.7.17", shell_output("#{bin}/remem --version")
  end
end
