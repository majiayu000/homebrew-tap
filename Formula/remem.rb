# typed: false
# frozen_string_literal: true

class Remem < Formula
  desc "Persistent memory for Claude Code and Codex"
  homepage "https://github.com/majiayu000/remem"
  version "0.7.27"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.27/remem-darwin-x64.tar.gz"
      sha256 "d120f3a27366aa076a1148c3d64bea7a83b207db841b93f32da3e0ca1845f3a7"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.27/remem-darwin-arm64.tar.gz"
      sha256 "447a817539a9c29b2c5b1be358953cb8ad141f5fde43a09d1440296bba1c7c61"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.27/remem-linux-x64.tar.gz"
      sha256 "27c79c4b2bec77bb74794c40446ff1543c6f886a2bd24c50328231bf22796fdd"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.27/remem-linux-arm64.tar.gz"
      sha256 "ae627f991e0d598c026a132bfdc7ae692cafe68bf14e68e2fa58871218b617b3"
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
    assert_match "remem 0.7.27", shell_output("#{bin}/remem --version")
  end
end
