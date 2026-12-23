# typed: false
# frozen_string_literal: true

class Remem < Formula
  desc "Persistent memory for Claude Code and Codex"
  homepage "https://github.com/majiayu000/remem"
  version "0.7.25"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.25/remem-darwin-x64.tar.gz"
      sha256 "3af30adfb3c32d166ec3f8cb2974c4bdd705400a5cc8f583a48f3eb253eccbf6"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.25/remem-darwin-arm64.tar.gz"
      sha256 "cc3c7d909dec0580bc65d1094b28b0b0edd481cbb06b97cf04a837ffc34addf1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.25/remem-linux-x64.tar.gz"
      sha256 "951999f855d05a7925cd3e5e054f0bff36d1279b96b0779f7fe76cffa892ff0b"
    end
    on_arm do
      url "https://github.com/majiayu000/remem/releases/download/v0.7.25/remem-linux-arm64.tar.gz"
      sha256 "0b3772728b40bc3975bf4a97367161e310cbb29bb7010dcf5eff37697bc2851c"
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
    assert_match "remem 0.7.25", shell_output("#{bin}/remem --version")
  end
end
