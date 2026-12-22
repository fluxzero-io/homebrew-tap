class Fluxzero < Formula
  desc "Develop, test, and manage Fluxzero applications"
  homepage "https://fluxzero.io"
  license "EUPL-1.2"

  on_macos do
    on_arm do
      url "https://github.com/fluxzero-io/fluxzero-cli/releases/download/1.22.2/flux-macos-arm64"
      sha256 "e31e72b437797ccd22af7781a4083333ec16ab098958e2fe15920cf9ad03bdd0"
    end

    on_intel do
      url "https://github.com/fluxzero-io/fluxzero-cli/releases/download/1.22.2/flux-macos-amd64"
      sha256 "aca44b11db864c5453fd304fd7a1b7731e9e3b90d3d1b655f7e2ef5c37c3b66e"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/fluxzero-io/fluxzero-cli/releases/download/1.22.2/flux-linux-amd64"
      sha256 "2770e21ec3d633eecfbddd8554b78677b7d114610aba31fbc1e1624defe45da5"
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
