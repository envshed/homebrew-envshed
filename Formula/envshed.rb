class Envshed < Formula
  desc "Envshed CLI — pull, inject, and rotate env vars from the terminal"
  homepage "https://envshed.com"
  version "0.0.0"
  license "FSL-1.1-MIT"

  on_macos do
    on_arm do
      url "https://github.com/envshed/envshed/releases/download/cli-v#{version}/envshed-macos-arm64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/envshed/envshed/releases/download/cli-v#{version}/envshed-macos-x64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/envshed/envshed/releases/download/cli-v#{version}/envshed-linux-arm64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/envshed/envshed/releases/download/cli-v#{version}/envshed-linux-x64"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    os_tag = OS.mac? ? "macos" : "linux"
    arch_tag = Hardware::CPU.arm? ? "arm64" : "x64"
    bin.install "envshed-#{os_tag}-#{arch_tag}" => "envshed"
  end

  test do
    assert_match(/envshed \d+\.\d+\.\d+/, shell_output("#{bin}/envshed --version"))
  end
end
