class PlyAgent < Formula
  desc "Ply worker: probes this machine, registers with Ply Orchestrate, and runs its one assigned layer slice"
  homepage "https://github.com/Akinus21/ply-agent"
  version "0.4.0"

  on_intel do
    url "https://github.com/Akinus21/ply-agent/releases/download/v0.4.0/ply-agent-linux-x86_64.tar.gz"
    sha256 "be1a033206040d55c71d705581223edd373bc53f7dbb6a5bde3db3e88ae0abbd"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-agent/releases/download/v0.4.0/ply-agent-linux-aarch64.tar.gz"
    sha256 "e5697b062840e591c0f735c3579580b007bcfedbdbf426c94f5192316559df03"
  end

  def install
    bin.install "ply-agent", "ply-stage", "ply-slice"
  end

  service do
    run [opt_bin/"ply-agent"]
    keep_alive true
    log_path var/"log/ply-agent.log"
    error_log_path var/"log/ply-agent.log"
  end

  test do
    assert_predicate bin/"ply-agent", :executable?
    assert_match "ply-agent", shell_output("#{bin}/ply-agent --version")
  end
end
