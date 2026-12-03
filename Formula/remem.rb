# typed: false
# frozen_string_literal: true

class Remem < Formula
  desc "Persistent memory for Claude Code and Codex"
  homepage "https://github.com/majiayu000/remem"
  version "0.7.16"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.16/remem-darwin-x64.tar.gz"
      sha256 "d861ce0929d8a79b60ad67b22818e0e41cb80f258e87bdb1557fa6c2e64e3f8d"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.16/remem-darwin-arm64.tar.gz"
      sha256 "4fa903642667d9889e23a048bc7979ced5a435230beb3aa8f5bd174e69225a3d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.16/remem-linux-x64.tar.gz"
      sha256 "72f79d920045a76a23dd70a61742cb724a7a32eac5518e64637ec0a75c6ab035"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.16/remem-linux-arm64.tar.gz"
      sha256 "be362384dd003468b24da68642a8fdd2400dc363eae2c49b69b9474ac222a0b7"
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
    assert_match "remem 0.7.16", shell_output("#{bin}/remem --version")
  end
end
