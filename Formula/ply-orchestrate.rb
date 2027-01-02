class PlyOrchestrate < Formula
  desc "Ply server: registry, capacity planner and assignment messenger for a pool of Ply Agents. Never holds the model itself"
  homepage "https://github.com/Akinus21/ply-orchestrate"
  version "0.1.1"

  on_intel do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.1.1/ply-orchestrate-linux-x86_64.tar.gz"
    sha256 "b9b1be792e3cc8bf3711102e1cf977a8b491f636ec89a35d4364487997cadabf"
  end

  on_arm do
    url "https://github.com/Akinus21/ply-orchestrate/releases/download/v0.1.1/ply-orchestrate-linux-aarch64.tar.gz"
    sha256 "d28d4e9b6121814ab29ab4a76c9c1dfcb2ee5ee14635b2a0e93043516ce89105"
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
