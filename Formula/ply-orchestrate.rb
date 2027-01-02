class PlyOrchestrate < Formula
  desc "Ply server: registry, capacity planner and assignment messenger for a pool of Ply Agents. Never holds the model itself"
  homepage "https://github.com/Akinus21/ply-orchestrate"
  version "0.4.0"

  on_intel do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.4.0/ply-orchestrate-linux-x86_64.tar.gz"
    sha256 "062203b06999e8ada19f38148cd5f9fe77f2f51828800837f17d5047a410249d"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.4.0/ply-orchestrate-linux-aarch64.tar.gz"
    sha256 "926b5ec0827bb027237533bfa8c1f7e8e5e99b7601916107832d4b772488d978"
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
