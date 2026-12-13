class Dykem < Formula
  desc "Zim-like notes app: Markdown files, live-rendered editor, git sync"
  homepage "https://github.com/Akinus21/dykem"
  version "0.1.1"
  url "https://github.com/Akinus21/dykem/releases/download/v0.1.1/dykem"
  sha256 "fd525862cc63f12a7a4872c98c9bb731716f856333178e39af6afaf7e6b62475"

  depends_on "gtk4"
  depends_on "libadwaita"

  resource "desktop" do
    url "https://github.com/Akinus21/dykem/releases/download/v0.1.1/com.akinus21.dykem.desktop"
    sha256 "74a81739ab92512897c7f1274447aee82ded2c311bfafc8e377383c999171e64"
  end

  resource "icon" do
    url "https://github.com/Akinus21/dykem/releases/download/v0.1.1/com.akinus21.dykem.svg"
    sha256 "e6e2221c9df10af6f90d6befced8aec72d06d323443224ae5f8ab25e4b457db1"
  end

  def install
    bin.install "dykem" => "dykem.bin"

    (bin/"dykem").write <<~SH
      #!/bin/bash
      cd "$(dirname "#{bin}/dykem.bin")"
      exec ./dykem.bin "$@"
    SH

    resource("desktop").stage do
      (share/"applications").install "com.akinus21.dykem.desktop"
    end

    resource("icon").stage do
      (share/"icons/hicolor/scalable/apps").install "com.akinus21.dykem.svg"
    end
  end

  test do
    assert_match "dykem", shell_output("#{bin}/dykem --version 2>&1 || true")
  end
end
