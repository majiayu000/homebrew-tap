# typed: false
# frozen_string_literal: true

class Remem < Formula
  desc "Persistent memory for Claude Code and Codex"
  homepage "https://github.com/majiayu000/remem"
  version "0.7.20"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.20/remem-darwin-x64.tar.gz"
      sha256 "f850f2e91bec1de905ee9b31f3e8710510d47b65e74b32ef88ecff9027d7a02d"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.20/remem-darwin-arm64.tar.gz"
      sha256 "5ec39c4855f4dfa0073fd490db4105fa9cd24bce37727785c0df49f7d45bd9d9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.20/remem-linux-x64.tar.gz"
      sha256 "cbe141657d6e60495f2e7d7b9a4183628f316fa9c4526c84dce8ab8310522cf0"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.20/remem-linux-arm64.tar.gz"
      sha256 "957deeebba3dbe8a216b6398f81c4f6533125cc0b71e43506d65a2d5dfb0b86a"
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
    assert_match "remem 0.7.20", shell_output("#{bin}/remem --version")
  end
end
