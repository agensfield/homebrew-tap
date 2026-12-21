# frozen_string_literal: true

# Formula for the Mektup Codex agent messaging CLI.
class Mektup < Formula
  desc "Reliable Codex thread control and agent messaging"
  homepage "https://github.com/agensfield/mektup"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agensfield/mektup/releases/download/v1.0.22/mektup_1.0.22_darwin_arm64.tar.gz"
      sha256 "b5143b170053ea30ed88ed7a0eb0f182fb7deaa5b6edecc4b4c980c05f33207d"
    else
      url "https://github.com/agensfield/mektup/releases/download/v1.0.22/mektup_1.0.22_darwin_amd64.tar.gz"
      sha256 "a1b70dee07f06f2e156a1dc2816b3459ab2984df7504de7ec690e293f13e308b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/agensfield/mektup/releases/download/v1.0.22/mektup_1.0.22_linux_arm64.tar.gz"
      sha256 "a28652de8a3e370adc94aaee3b356567a54efd145aee23339774f890d17dbd11"
    else
      url "https://github.com/agensfield/mektup/releases/download/v1.0.22/mektup_1.0.22_linux_amd64.tar.gz"
      sha256 "27127a216b01f9ffef91c94a128a20a9ca9dfb6913c78e1d43248a344c6570f7"
    end
  end

  def install
    bin.install "mektup"
  end

  test do
    assert_match '"version":"1.0.22"', shell_output("#{bin}/mektup version --json")
    assert_match "Usage: mektup", shell_output("#{bin}/mektup --help")
  end
end
