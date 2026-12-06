class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.15"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.15/patina-linux-x86_64.tar.gz"
  sha256 "93f2f7f8e9e69ea23509fa688c4c4a714a6b510572bbbe164f10abf0c785e660"

  def install
    bin.install "patina"
    bin.install "patina-portal"
    (share/"applications").install "patina.desktop"
    (share/"patina/portals").install "patina.portal"
    (share/"patina/dbus-services").install "org.freedesktop.impl.portal.desktop.patina.service"
    inreplace share/"patina/dbus-services/org.freedesktop.impl.portal.desktop.patina.service",
              "@@EXEC@@", "#{opt_bin}/patina-portal"
  end

  test do
    assert_predicate bin/"patina", :executable?
    assert_predicate bin/"patina-portal", :executable?
    assert_predicate share/"applications/patina.desktop", :exist?
    assert_predicate share/"patina/portals/patina.portal", :exist?
    assert_predicate share/"patina/dbus-services/org.freedesktop.impl.portal.desktop.patina.service", :exist?
  end
end
