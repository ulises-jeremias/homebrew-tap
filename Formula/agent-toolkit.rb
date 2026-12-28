class AgentToolkit < Formula
  desc "Composable AI agent toolkit — native V CLI (GitHub Release binaries)"
  homepage "https://github.com/ulises-jeremias/agent-toolkit"
  version "1.53.0"
  license "MIT"

  # GitHub Release binaries are used until a release publishes versioned
  # standalone archives. The updater switches these URLs to archives, which
  # contain the executable, its pinned offline bundle, and the license.

  on_macos do
    on_arm do
      url "https://github.com/ulises-jeremias/agent-toolkit/releases/download/v1.53.0/agent-toolkit-1.53.0-macos-arm64.tar.gz"
      sha256 "a0f58cf576b7a2d3e78ee96a91d4155bda9b31e07f9bc01ed0a30bae1b83d57a"
    end
    on_intel do
      url "https://github.com/ulises-jeremias/agent-toolkit/releases/download/v1.53.0/agent-toolkit-1.53.0-macos-x86_64.tar.gz"
      sha256 "773149d556e7e835cf61d8a62bb02bb889815d808d00d0508ee3487ed7916b65"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ulises-jeremias/agent-toolkit/releases/download/v1.53.0/agent-toolkit-1.53.0-linux-x86_64.tar.gz"
      sha256 "66d6f0d3a21caad2a4dac1b1ccdd9aa7f557d4484bfb59537f04142aa07b95f6"
    end
    on_arm do
      url "https://github.com/ulises-jeremias/agent-toolkit/releases/download/v1.53.0/agent-toolkit-1.53.0-linux-arm64.tar.gz"
      sha256 "994f77340f4cea3ef4e11a2918481507d2e5cf0223926d58450f49ccf9ff994e"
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
