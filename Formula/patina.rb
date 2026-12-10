class Patina < Formula
  desc "File browser front end for Corten, the tag-based file system — tags are the folders"
  homepage "https://github.com/Akinus21/patina"
  version "0.0.18"
  url "https://github.com/Akinus21/patina/releases/download/v0.0.18/patina-linux-x86_64.tar.gz"
  sha256 "2278937b463db413822fba3a05a8d0708d90fb8e555d767aae3288f1d286fc15"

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
