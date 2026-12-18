# typed: false
# frozen_string_literal: true

class Vibeguard < Formula
  desc "Native hooks that guard coding agents against destructive commands"
  homepage "https://github.com/majiayu000/vibeguard"
  version "2.3.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/vibeguard/releases/download/v2.3.0/vibeguard-x86_64-apple-darwin.tar.gz"
      sha256 "8c36362245c85bfe73e37b31ea8c83d8670921291e8df2444590f44ff29a709f"
    end
    on_arm do
      url "https://github.com/majiayu000/vibeguard/releases/download/v2.3.0/vibeguard-aarch64-apple-darwin.tar.gz"
      sha256 "7655637dffff49a8d06ff405f0be728a0b334ef4eeb5223e2abbbb436b45875a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/vibeguard/releases/download/v2.3.0/vibeguard-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1f3c1c200d11694554acc924ae5f00e1b3fd660fc1f5220b5fbd88dcac2a2bc0"
    end
    on_arm do
      url "https://github.com/majiayu000/vibeguard/releases/download/v2.3.0/vibeguard-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ac53b38723b6aac825047bf15119319ee11f3b5a0fc2b80386f7becc4f75739b"
    end
  end

  def install
    bin.install "vibeguard-runtime"
    if OS.mac? && Hardware::CPU.arm?
      unless quiet_system "codesign", "--verify", bin/"vibeguard-runtime"
        system "codesign", "--force", "--sign", "-", bin/"vibeguard-runtime"
      end
    end
  end

  def caveats
    <<~EOS
      This installs the vibeguard-runtime executable only. Register hooks for a
      host (claude, codex or grok) after previewing the changes:

        vibeguard-runtime install claude --dry-run
        vibeguard-runtime install claude

      install copies the executable to ~/.vibeguard/bin and registers that copy.
      After `brew upgrade vibeguard`, run install again for each host to update it.
    EOS
  end

  test do
    assert_match "vibeguard-runtime #{version}", shell_output("#{bin}/vibeguard-runtime --version")
  end
end
