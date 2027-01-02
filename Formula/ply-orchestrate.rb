class PlyOrchestrate < Formula
  desc "Ply server: registry, capacity planner and assignment messenger for a pool of Ply Agents. Never holds the model itself"
  homepage "https://github.com/Akinus21/ply-orchestrate"
  version "0.1.2"

  on_intel do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.1.2/ply-orchestrate-linux-x86_64.tar.gz"
    sha256 "216448f76c4c9ffb8808bf293116ee9188e1263aa38d30e0c0b1f4511a4d023c"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.1.2/ply-orchestrate-linux-aarch64.tar.gz"
    sha256 "1398048dda41e2b6932b86d1a4e79df63601a3adb77f33c64818003128a97e56"
  end

  def install
    bin.install "ply-orchestrate"
  end

  service do
    run [opt_bin/"ply-orchestrate"]
    keep_alive true
    log_path var/"log/ply-orchestrate.log"
    error_log_path var/"log/ply-orchestrate.log"
  end

  test do
    assert_predicate bin/"ply-orchestrate", :executable?
    assert_match "ply-orchestrate", shell_output("#{bin}/ply-orchestrate --version")
  end
end
