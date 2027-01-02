class PlyAgent < Formula
  desc "Ply worker: probes this machine, registers with Ply Orchestrate, and runs its one assigned layer slice"
  homepage "https://github.com/Akinus21/ply-agent"
  version "0.2.0"

  on_intel do
    url "https://github.com/Akinus21/ply-agent/releases/download/v0.2.0/ply-agent-linux-x86_64.tar.gz"
    sha256 "d7bd1620eb8ebeb49cdcde317902f66e62a97e80cf4c100a680f520549090836"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-agent/releases/download/v0.2.0/ply-agent-linux-aarch64.tar.gz"
    sha256 "60c013cfc4ba3b82e77b77671daaf68b6d54ae41b1e3bbe12f89ef873cccf21a"
  end

  def install
    bin.install "ply-agent"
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
