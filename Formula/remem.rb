# typed: false
# frozen_string_literal: true

class Remem < Formula
  desc "Persistent memory for Claude Code and Codex"
  homepage "https://github.com/majiayu000/remem"
  version "0.7.26"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.26/remem-darwin-x64.tar.gz"
      sha256 "f3a709a6d54b3753e6d5a0faea66b67bd897d87ca8b7cac7d737b37a990c390d"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.26/remem-darwin-arm64.tar.gz"
      sha256 "87f86e1be93a3010cd6969e60bb541ef95997eb57dfe8a2ab7a1a76bbf640407"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.26/remem-linux-x64.tar.gz"
      sha256 "85d96ad955bbc093812304553c7d01933671801d6b853b247fe0a6657e1989f9"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.26/remem-linux-arm64.tar.gz"
      sha256 "3997cb46a4164ccc5ed56618aab1d91547f76f15e0aea672334013b7ab600c7f"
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
    assert_match "remem 0.7.26", shell_output("#{bin}/remem --version")
  end
end
