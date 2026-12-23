class Fluxzero < Formula
  desc "Develop, test, and manage Fluxzero applications"
  homepage "https://fluxzero.io"
  license "EUPL-1.2"

  on_macos do
    on_arm do
      url "https://github.com/fluxzero-io/fluxzero-cli/releases/download/1.23.0/flux-macos-arm64"
      sha256 "e660109e3876bb46a753285d79fbdca1d7181da757aa60d09aaa148dcd30e7ea"
    end

    on_intel do
      url "https://github.com/fluxzero-io/fluxzero-cli/releases/download/1.23.0/flux-macos-amd64"
      sha256 "f20f1148f8c3759a0b6d3fda1517594ac71bc3e5f4b3cf661d0158dacfad0c69"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/fluxzero-io/fluxzero-cli/releases/download/1.23.0/flux-linux-amd64"
      sha256 "f25075218e4cba604b3e64a005747cd171305e8fbc60edf3ea3d956228bb353f"
    end
  end

  option "with-cli-update-guard", "Check the version selected by the automatic CLI updater"

  def install
    # Explicit brew upgrades do not set this variable, even if the option is retained in the receipt.
    expected = ENV["HOMEBREW_FLUXZERO_CLI_UPDATE_VERSION"]
    if expected && version.to_s != expected
      raise "CLI update deferred: requested #{expected}, but Homebrew now offers #{version}"
    end

    binary = if OS.mac?
      Hardware::CPU.arm? ? "flux-macos-arm64" : "flux-macos-amd64"
    else
      "flux-linux-amd64"
    end

    bin.install binary => "fz"
    bin.install_symlink "fz" => "fluxzero"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fz version")
    assert_equal "fz", File.basename(File.readlink(bin/"fluxzero"))
  end
end
