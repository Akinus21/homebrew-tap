class Ingot < Formula
  desc "Cast web pages into standalone apps for the Iron browser runtime"
  homepage "https://github.com/Akinus21/ingot"
  version "0.1.7"
  url "https://github.com/Akinus21/ingot/releases/download/v0.1.7/ingot"
  sha256 "32d9d886045dba7927e7667859315a2914d6523aeebb08549b1bc13e3a822b06"

  depends_on "gtk4"
  depends_on "libadwaita"

  resource "desktop" do
    url "https://github.com/Akinus21/ingot/releases/download/v0.1.7/com.akinus21.ingot.desktop"
    sha256 "8e671e8f673e495aa9f4cb386a8e2e4f784aaad5f0aca86f99a1e0e391d0cb7b"
  end

  resource "icon" do
    url "https://github.com/Akinus21/ingot/releases/download/v0.1.7/com.akinus21.ingot.svg"
    sha256 "8d0eed3cea0b8def2f3b6cbd737f558497a67403a6373aa8a5587aa792310359"
  end

  # The bundled Niello Icons pack (184 icons). Ingot copies
  # it from share/ingot/icon-pack into its resource dir on
  # first run; entries pick icons from it and the auto-color
  # feature recolors from it.
  resource "icon-pack" do
    url "https://github.com/Akinus21/ingot/releases/download/v0.1.7/niello-icons.tar.gz"
    sha256 "1dd3b799c756774c743452f7eace36110b412db515f1a2059aaeb2a813bb3d91"
  end

  def install
    bin.install "ingot" => "ingot.bin"

    (bin/"ingot").write <<~SH
      #!/bin/bash
      cd "$(dirname "#{bin}/ingot.bin")"
      exec ./ingot.bin "$@"
    SH

    resource("desktop").stage do
      (share/"applications").install "com.akinus21.ingot.desktop"
    end

    resource("icon").stage do
      (share/"icons/hicolor/scalable/apps").install "com.akinus21.ingot.svg"
    end

    resource("icon-pack").stage do
      (share/"ingot/icon-pack").install Dir["*"]
    end
  end

  test do
    assert_match "ingot", shell_output("#{bin}/ingot --version 2>&1 || true")
  end
end
