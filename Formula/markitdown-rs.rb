# typed: false
# frozen_string_literal: true

class MarkitdownRs < Formula
  desc "Convert PDF, Office, HTML and EPUB files to Markdown for LLMs"
  homepage "https://github.com/majiayu000/markitdown-rs"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/markitdown-rs/releases/download/v0.2.3/markitdown-v0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "b66fccc4f1eabdee8dda9294481fda43cebe5a99748f1a3848429b18a1140ba6"
    end
    on_arm do
      url "https://github.com/majiayu000/markitdown-rs/releases/download/v0.2.3/markitdown-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "9118fcb3b807f50db963d9cd608e05f0198e0e3a735e61f749d4fa8170fe6480"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/markitdown-rs/releases/download/v0.2.3/markitdown-v0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fde75b36b02b627903594b26af1cd7282fd79493a23b79abed2026f5428bfc87"
    end
  end

  def install
    bin.install "markitdown"
  end

  test do
    assert_match "markitdown 0.2.3", shell_output("#{bin}/markitdown --version")
  end
end
