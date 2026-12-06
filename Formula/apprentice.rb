class Apprentice < Formula
  desc "Native Linux desktop app for Muse"
  homepage "https://github.com/Akinus21/apprentice"
  version "0.0.4"
  url "https://github.com/Akinus21/apprentice/releases/download/v0.0.4/apprentice-linux-x86_64.tar.gz"
  sha256 "9770f804c0946dce9995abfa44c136edff6b5ff7f2ac94706cd7a936c7511e12"

  def install
    bin.install "apprentice"
    (share/"applications").install "apprentice.desktop"
  end

  # Resident mode: no window at start; notifications + instant
  # quick chat (`apprentice --quick-chat`). Mirrors the systemd user
  # service the Niello image ships.
  service do
    run [opt_bin/"apprentice", "--background"]
    keep_alive true
    log_path var/"log/apprentice.log"
    error_log_path var/"log/apprentice.log"
  end

  test do
    assert_predicate bin/"apprentice", :executable?
    assert_predicate share/"applications/apprentice.desktop", :exist?
  end
end
