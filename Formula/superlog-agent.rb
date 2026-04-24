class SuperlogAgent < Formula
  desc "On-host OpenTelemetry agent for instrumenting macOS AppleScript automation"
  homepage "https://github.com/superloglabs/agent"
  version "0.1.0"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/superloglabs/agent/releases/download/v0.1.0/superlog-agent-0.1.0-darwin-arm64.tar.gz"
      sha256 "83d61ade4e79bc0da6f9ad34e8de42000a82774d733de9fe5eecdc250e062979"
    end
    on_intel do
      url "https://github.com/superloglabs/agent/releases/download/v0.1.0/superlog-agent-0.1.0-darwin-x86_64.tar.gz"
      sha256 "e40d311860641111d9dbc8cfacd2e67c402683963dbc6eddca7ee877e9507922"
    end
  end

  # otelcol-contrib is not in core Homebrew, so we pull the upstream release
  # binary at install time. The config this agent ships requires the contrib
  # distribution for the filelog receiver and file_storage extension.
  resource "otelcol-contrib" do
    on_macos do
      on_arm do
        url "https://github.com/open-telemetry/opentelemetry-collector-releases/releases/download/v0.150.1/otelcol-contrib_0.150.1_darwin_arm64.tar.gz"
        sha256 "8a1931a19d64c2eacbddc47e5e316758df06cf9e201d86e2d4779c8480f57dca"
      end
      on_intel do
        url "https://github.com/open-telemetry/opentelemetry-collector-releases/releases/download/v0.150.1/otelcol-contrib_0.150.1_darwin_amd64.tar.gz"
        sha256 "c014d33c272b081a75d672d859c16eaae50443bc51b6704c04860881ab0c932c"
      end
    end
  end

  def install
    resource("otelcol-contrib").stage do
      bin.install "otelcol-contrib"
    end
    bin.install "superlog-log"
    pkgshare.install "collector", "launchd", "README.md", "LICENSE"
  end

  def caveats
    <<~EOS
      superlog-agent binaries and templates are installed. To start the
      per-user LaunchAgent:

        superlog agent install \\
          --endpoint https://intake.superlog.sh \\
          --token superlog_live_... \\
          --project-id prj_... \\
          --service-name <client>-mac-automation

      The `superlog` CLI is distributed separately. See:
      https://github.com/superloglabs/agent
    EOS
  end

  test do
    # Helper rejects non-JSON with a clear error and exit 2.
    output = shell_output("#{bin}/superlog-log event 'not-json' 2>&1", 2)
    assert_match "invalid JSON", output

    # Collector binary is present and reports a version.
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/otelcol-contrib --version"))
  end
end
