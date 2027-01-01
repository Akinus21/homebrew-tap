class PlyOrchestrate < Formula
  desc "Ply server: registry, capacity planner and assignment messenger for a pool of Ply Agents. Never holds the model itself"
  homepage "https://github.com/Akinus21/ply-orchestrate"
  version "0.1.0"

  on_intel do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.1.0/ply-orchestrate-linux-x86_64.tar.gz"
    sha256 "ae4bbce8f4e12d234438c41df65a911d09927c6d2b26228f5a349c7db9cb0e7d"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.1.0/ply-orchestrate-linux-aarch64.tar.gz"
    sha256 "020f25db493c03d29b17da43b361442ef8326260ef78b33de31e948312e53a99"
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
