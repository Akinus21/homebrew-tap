class PlyOrchestrate < Formula
  desc "Ply server: registry, capacity planner and assignment messenger for a pool of Ply Agents. Never holds the model itself"
  homepage "https://github.com/Akinus21/ply-orchestrate"
  version "0.2.1"

  on_intel do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.2.1/ply-orchestrate-linux-x86_64.tar.gz"
    sha256 "6fcb6dc7c1e624467bf130aee733f40c66f92de8964a296776b0f62056472ae7"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.2.1/ply-orchestrate-linux-aarch64.tar.gz"
    sha256 "e9d1b1e7135bc53ce9d403634cc677da8c8ea813414823562f6f15fecca49eee"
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
