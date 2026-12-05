class Apprentice < Formula
  desc "Native Linux desktop app for Muse"
  homepage "https://github.com/Akinus21/apprentice"
  version "0.0.3"
  url "https://github.com/Akinus21/apprentice/releases/download/v0.0.3/apprentice"
  sha256 "5ce61ee9301407ac3aaad179a5a90754e95de128acffbc81c64a3dc7ee82df04"

  def install
    bin.install "apprentice"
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
  end
end
