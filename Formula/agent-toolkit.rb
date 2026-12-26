class AgentToolkit < Formula
  desc "Composable AI agent toolkit — native V CLI (GitHub Release binaries)"
  homepage "https://github.com/ulises-jeremias/agent-toolkit"
  version "1.52.0"
  license "MIT"

  # GitHub Release binaries are used until a release publishes versioned
  # standalone archives. The updater switches these URLs to archives, which
  # contain the executable, its pinned offline bundle, and the license.

  on_macos do
    on_arm do
      url "https://github.com/ulises-jeremias/agent-toolkit/releases/download/v1.52.0/agent-toolkit-1.52.0-macos-arm64.tar.gz"
      sha256 "7b7f3680723820e680572aafc97025de11d07d9d5ba0d9ea76331e3f37e5ed1e"
    end
    on_intel do
      url "https://github.com/ulises-jeremias/agent-toolkit/releases/download/v1.52.0/agent-toolkit-1.52.0-macos-x86_64.tar.gz"
      sha256 "101bf664d899c0aa879e0e9dee4be127ae74a29f5eb68af39c18376c03a5dd74"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ulises-jeremias/agent-toolkit/releases/download/v1.52.0/agent-toolkit-1.52.0-linux-x86_64.tar.gz"
      sha256 "4b2fcad09691269a92445f4a0d565367aa57be37f3a57c1b4f93384a2c7d9cc9"
    end
    on_arm do
      url "https://github.com/ulises-jeremias/agent-toolkit/releases/download/v1.52.0/agent-toolkit-1.52.0-linux-arm64.tar.gz"
      sha256 "4bfa98f229a77f44dd553c6139c3251b19eecb340230d6541436a3891f376ecc"
    end
  end

  def install
    binary = Dir["agent-toolkit*"].find do |path|
      File.file?(path) && !path.end_with?(".tar.gz", ".zip", ".bundle.gz")
    end
    raise "GitHub Release did not provide an Agent Toolkit executable" unless binary

    bin.install binary => "agent-toolkit"
    if url.end_with?(".tar.gz") && !File.file?("embedded_data.bundle.gz")
      raise "standalone release archive is missing its offline resource bundle"
    end
    if File.file?("embedded_data.bundle.gz")
      bin.install "embedded_data.bundle.gz"
      lib.install "LICENSE" if File.file?("LICENSE")
    end
  end

  test do
    output = shell_output("#{bin}/agent-toolkit version")
    assert_match "agent-toolkit", output
  end

  def caveats
    <<~EOS
      This formula installs the native V binary and matching offline resources from GitHub Releases
      (https://github.com/ulises-jeremias/agent-toolkit/releases), not the
      Python wheel. `brew upgrade` owns the binary; `agent-toolkit update`
      only refreshes skills/profiles.
    EOS
  end
end
