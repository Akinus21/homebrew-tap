class PlyAgent < Formula
  desc "Ply worker: probes this machine, registers with Ply Orchestrate, and runs its one assigned layer slice"
  homepage "https://github.com/Akinus21/ply-agent"
  version "0.3.0"

  on_intel do
    url "https://github.com/Akinus21/ply-agent/releases/download/v0.3.0/ply-agent-linux-x86_64.tar.gz"
    sha256 "05daaa0323e1a37178f263481b91ebee16635a11265668a17a430abb8c3f1ca3"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-agent/releases/download/v0.3.0/ply-agent-linux-aarch64.tar.gz"
    sha256 "53b7942a93129c38619bdba95dca501f3c9caf44c441517fb4a7f4a7ea8bfe8d"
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
