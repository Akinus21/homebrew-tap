class Billet < Formula
  desc "Per-app gamepad profile editor for Niello Handheld"
  homepage "https://github.com/Akinus21/Billet"
  version "0.1.0"
  url "https://github.com/Akinus21/Billet/releases/download/v0.1.0/billet-v0.1.0.x86_64_linux.tar.gz"
  sha256 "c198eb8f5ff9b73323b03e0a44783fd9015cb49df0b9be9ad5ea3ffd183eaaec"
  license "MIT"

  depends_on "gtk4"

  def install
    bin.install "billet-v#{version}/billet" => "billet"
    (share/"applications").install "billet-v#{version}/share/applications/org.blueak.billet.desktop"
    (share/"icons/hicolor/scalable/apps").install "billet-v#{version}/share/icons/hicolor/scalable/apps/billet.svg"
  end

  test do
    assert_predicate bin/"billet", :exist?
    assert_predicate bin/"billet", :executable?
  end
end
