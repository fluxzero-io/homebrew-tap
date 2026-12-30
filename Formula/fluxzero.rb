class Fluxzero < Formula
  desc "Develop, test, and manage Fluxzero applications"
  homepage "https://fluxzero.io"
  license "EUPL-1.2"

  on_macos do
    on_arm do
      url "https://github.com/fluxzero-io/fluxzero-cli/releases/download/1.23.3/flux-macos-arm64"
      sha256 "092d9ce9f1bb83664e6f0075512d0f58b34e59cda7c0632a8e000c99eed66318"
    end

    on_intel do
      url "https://github.com/fluxzero-io/fluxzero-cli/releases/download/1.23.3/flux-macos-amd64"
      sha256 "9c0338226f0ed26bfadcf6725fcdeaa58bb963f23d56ce7e9483e0e0584fbdc5"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/fluxzero-io/fluxzero-cli/releases/download/1.23.3/flux-linux-amd64"
      sha256 "e8d0462e9e304c079162b6c472aa399e752b56620f9b912a40ffdfb22ec2eb3c"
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
