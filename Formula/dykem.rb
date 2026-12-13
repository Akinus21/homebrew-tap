class Dykem < Formula
  desc "Zim-like notes app: Markdown files, live-rendered editor, git sync"
  homepage "https://github.com/Akinus21/dykem"
  version "0.1.0"
  url "https://github.com/Akinus21/dykem/releases/download/v0.1.0/dykem"
  sha256 "3123c9ce980e4f13f71912820643e00ad89fd3ffb22fac2e7bf05a3c75b10566"

  depends_on "gtk4"
  depends_on "libadwaita"

  def install
    bin.install "dykem" => "dykem.bin"

    (bin/"dykem").write <<~SH
      #!/bin/bash
      cd "$(dirname "#{bin}/dykem.bin")"
      exec ./dykem.bin "$@"
    SH
  end

  test do
    assert_match "dykem", shell_output("#{bin}/dykem --version 2>&1 || true")
  end
end
