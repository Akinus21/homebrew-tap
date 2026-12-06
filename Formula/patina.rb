class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.14"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.14/patina-linux-x86_64.tar.gz"
  sha256 "87a023f61cdf439d595a14bca5fada484e9ac27ce74ebf17aeae345028bdc213"

  def install
    bin.install "patina"
    bin.install "patina-portal"
    (share/"applications").install "patina.desktop"
    (share/"patina/portals").install "patina.portal"
    (share/"patina/dbus-services").install "org.freedesktop.impl.portal.desktop.patina.service"
    inreplace share/"patina/dbus-services/org.freedesktop.impl.portal.desktop.patina.service",
              "@@EXEC@@", "#{bin}/patina-portal"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate bin/"patina-portal", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
    assert_predicate share/"patina/portals/patina.portal", :exist?
    assert_predicate share/"patina/dbus-services/org.freedesktop.impl.portal.desktop.patina.service", :exist?
  end
end
