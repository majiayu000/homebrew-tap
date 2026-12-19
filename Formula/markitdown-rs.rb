# typed: false
# frozen_string_literal: true

class MarkitdownRs < Formula
  desc "Convert PDF, Office, HTML and EPUB files to Markdown for LLMs"
  homepage "https://github.com/majiayu000/markitdown-rs"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/majiayu000/markitdown-rs/releases/download/v0.2.4/markitdown-v0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "e46f6e2c704cbe36a8594ff5fee638384e785ec4f79e9b5d5c88a56889ca1f1f"
    end
    on_arm do
      url "https://github.com/majiayu000/markitdown-rs/releases/download/v0.2.4/markitdown-v0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "a1b5827d728d127e292df1bc5b39f99b66570e345e1657ae64c048826b175914"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/majiayu000/markitdown-rs/releases/download/v0.2.4/markitdown-v0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a941e8deabda51ef6201a78de7d8e64fa64bb21646e1c21424c7ed7c627e0514"
    end
  end

  def install
    bin.install "markitdown"
  end

  test do
    assert_match "markitdown 0.2.4", shell_output("#{bin}/markitdown --version")
  end
end
