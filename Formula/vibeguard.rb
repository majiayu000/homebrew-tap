# typed: false
# frozen_string_literal: true

class Vibeguard < Formula
  desc "Native hooks that guard coding agents against destructive commands"
  homepage "https://github.com/majiayu000/vibeguard"
  version "2.4.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/vibeguard/releases/download/v2.4.0/vibeguard-x86_64-apple-darwin.tar.gz"
      sha256 "1809c73b98bb831555b16906326096a9e7aacdeab2a21762ee9dc37f88852357"
    end
    on_arm do
      url "https://github.com/majiayu000/vibeguard/releases/download/v2.4.0/vibeguard-aarch64-apple-darwin.tar.gz"
      sha256 "4884de975a38bc154ff5210ce27ca2fcca1cbd083eeb9606715f6a118e9179bd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/vibeguard/releases/download/v2.4.0/vibeguard-x86_64-unknown-linux-musl.tar.gz"
      sha256 "249b64183bee4ad282842975d58eed41da3bc7a2816a8bb7cb319a505e2c9198"
    end
    on_arm do
      url "https://github.com/majiayu000/vibeguard/releases/download/v2.4.0/vibeguard-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2ba64d176440424ec4fd7f226160ee3b95915683bb0ebd7451523ea06f3a772f"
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
