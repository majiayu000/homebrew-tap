# typed: false
# frozen_string_literal: true

class Remem < Formula
  desc "Persistent memory for Claude Code and Codex"
  homepage "https://github.com/majiayu000/remem"
  version "0.7.28"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.28/remem-darwin-x64.tar.gz"
      sha256 "d2e43baed176d4cfb0e65d02463fd44dcd4a80a77e982302a706e205b62cf96e"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.28/remem-darwin-arm64.tar.gz"
      sha256 "b42b9e524b3109667fe7c947aa4097b7b0ec500b57602ee859ca9e655af1770c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.28/remem-linux-x64.tar.gz"
      sha256 "68cbf6778018c667bb0051202d9067f2719b4858fb2883af8a74ab19d25ffc8f"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.28/remem-linux-arm64.tar.gz"
      sha256 "9e353ff53ca78d42b5055be6421794dad27f19861cc2c7addab394255e6e01be"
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
    assert_match "remem 0.7.28", shell_output("#{bin}/remem --version")
  end
end
