class TimeMachineExcluder < Formula
  desc "Keeps dependency and build directories out of Time Machine backups"
  homepage "https://github.com/nakanoasaservice/time-machine-excluder"
  url "https://github.com/nakanoasaservice/time-machine-excluder/releases/download/v0.1.0/time-machine-excluder_0.1.0_darwin_universal.tar.gz"
  sha256 "3d06661ed6ea383b2a4972d351698e10505beaf6b28e7dd19974212e6654be15"
  license "MIT"

  depends_on :macos

  def install
    bin.install "time-machine-excluder"
  end

  # The same agent `time-machine-excluder service install` sets up, under the
  # same name, so that the program's own `service status` and `doctor` find it.
  service do
    run [opt_bin/"time-machine-excluder", "watch"]
    name macos: "time-machine-excluder.agent"
    keep_alive true
    process_type :background
    log_path var/"log/time-machine-excluder.log"
    error_log_path var/"log/time-machine-excluder.log"
  end

  test do
    assert_equal "time-machine-excluder #{version}", shell_output("#{bin}/time-machine-excluder --version").strip

    (testpath/"app/node_modules").mkpath
    (testpath/"app/package.json").write "{}"
    (testpath/"config.toml").write <<~TOML
      roots = ["#{testpath}"]
      repos_only = false
    TOML
    output = shell_output("#{bin}/time-machine-excluder --config #{testpath}/config.toml scan --dry-run")
    assert_match "would exclude", output
    assert_match "app/node_modules", output
  end
end
