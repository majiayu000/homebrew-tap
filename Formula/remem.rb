# typed: false
# frozen_string_literal: true

class Remem < Formula
  desc "Persistent memory for Claude Code and Codex"
  homepage "https://github.com/majiayu000/remem"
  version "0.7.21"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.21/remem-darwin-x64.tar.gz"
      sha256 "bdb6289ccfe6fec5b890198d745895b1ad3d17cd3ae7aa38e5e33bc2eb0c5d94"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.21/remem-darwin-arm64.tar.gz"
      sha256 "42f87ed425c0771bf065f29e2f81bfdaf894b4eb5ffe8a9e1019565637374d39"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.21/remem-linux-x64.tar.gz"
      sha256 "31385ba3e341568cf25e4ef413e32f89351c46b3cc8044655935a49740e72ef2"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.21/remem-linux-arm64.tar.gz"
      sha256 "39d2e4ccc273c4ff5a2ade96be1b865800f7112451d76294d2a3b30c8a453090"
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
    assert_match "remem 0.7.21", shell_output("#{bin}/remem --version")
  end
end
