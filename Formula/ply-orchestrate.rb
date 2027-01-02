class PlyOrchestrate < Formula
  desc "Ply server: registry, capacity planner and assignment messenger for a pool of Ply Agents. Never holds the model itself"
  homepage "https://github.com/Akinus21/ply-orchestrate"
  version "0.3.0"

  on_intel do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.3.0/ply-orchestrate-linux-x86_64.tar.gz"
    sha256 "0c4dfefcde5747b2d5b1b088dc6a302d355bd245684fc285def9f8dffaf7d250"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.3.0/ply-orchestrate-linux-aarch64.tar.gz"
    sha256 "50f7577f11f365464515b589cbf9fc456204234b7cc866595c1d3432f684a7e0"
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
