# frozen_string_literal: true

# Formula for the Mektup Codex agent messaging CLI.
class Mektup < Formula
  desc "Reliable Codex thread control and agent messaging"
  homepage "https://github.com/agensfield/mektup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agensfield/mektup/releases/download/v1.0.23/mektup_1.0.23_darwin_arm64.tar.gz"
      sha256 "4787bb67b9e181a8a67886287f1847e9acc1c999a89be8c7bb6daeb34ca0c20e"
    else
      url "https://github.com/agensfield/mektup/releases/download/v1.0.23/mektup_1.0.23_darwin_amd64.tar.gz"
      sha256 "b4fa45a353a7c9e9b3200da9f056778487e98a98ede125f1453e0a79f1898938"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/agensfield/mektup/releases/download/v1.0.23/mektup_1.0.23_linux_arm64.tar.gz"
      sha256 "2f34d4f11336c0d8b3178161e941ef9637d4ded9b65ca62c0f7149c7be762b2e"
    else
      url "https://github.com/agensfield/mektup/releases/download/v1.0.23/mektup_1.0.23_linux_amd64.tar.gz"
      sha256 "ce48d8627edf22b27f0f85bebe5a88a29f414258b68a0047e0e5cea32905b01e"
    end
  end

  def install
    bin.install "mektup"
  end

  test do
    assert_match '"version":"1.0.23"', shell_output("#{bin}/mektup version --json")
    assert_match "Usage: mektup", shell_output("#{bin}/mektup --help")
  end
end
