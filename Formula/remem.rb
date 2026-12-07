# typed: false
# frozen_string_literal: true

class Remem < Formula
  desc "Persistent memory for Claude Code and Codex"
  homepage "https://github.com/majiayu000/remem"
  version "0.7.18"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.18/remem-darwin-x64.tar.gz"
      sha256 "7a270c1a734a134c838a1beafd096f35435ac5c165c931a62035b9112c828b56"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.18/remem-darwin-arm64.tar.gz"
      sha256 "9c91a29a527dd280dfc1a5bd613e6bb806ddc2084c4342714ec5e137d38cab9b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.18/remem-linux-x64.tar.gz"
      sha256 "6a77776bc9da6d95157c0e9f7e882046d50cce4ccf645c4a230de450ee1c5b19"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.18/remem-linux-arm64.tar.gz"
      sha256 "0c967b40aafe3ded62b31564616f0c1d63f2a25815efa9132a9e9839a741336f"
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
    assert_match "remem 0.7.18", shell_output("#{bin}/remem --version")
  end
end
