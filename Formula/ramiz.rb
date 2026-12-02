# frozen_string_literal: true

# Agensfield copy-on-write Git worktrees.
class Ramiz < Formula
  desc "Ridiculously cheap Git worktrees using filesystem copy-on-write"
  homepage "https://github.com/agensfield/ramiz"
  license "MIT"

  depends_on "git"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agensfield/ramiz/releases/download/v1.0.5/ramiz_1.0.5_darwin_arm64.tar.gz"
      sha256 "d104d13c178fe4e9fe896d57e39f0c96220687783073898b393d44b3b9fba0dc"
    else
      url "https://github.com/agensfield/ramiz/releases/download/v1.0.5/ramiz_1.0.5_darwin_amd64.tar.gz"
      sha256 "f3635321c196253618af8422160124bb25493994ea0fb704ff6b6dcff7b9612b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/agensfield/ramiz/releases/download/v1.0.5/ramiz_1.0.5_linux_arm64.tar.gz"
      sha256 "e5613e33dfb683b9c9189cc90fe35b9486ec0b4f49db5e64089c7621c37d9ba5"
    else
      url "https://github.com/agensfield/ramiz/releases/download/v1.0.5/ramiz_1.0.5_linux_amd64.tar.gz"
      sha256 "abc5358485d6c4a973451be2f17842f71b7a8c0ee038cab7874d81c74632c976"
    end
  end

  def install
    bin.install "ramiz"
    bin.install "git-ramiz"
  end

  test do
    assert_equal "ramiz #{version}", shell_output("#{bin}/ramiz --version").strip
    assert_equal "ramiz #{version}", shell_output("#{bin}/git-ramiz --version").strip
    assert_equal "ramiz #{version}", shell_output("git ramiz --version").strip

    output = shell_output("#{bin}/ramiz update 2>&1", 1)
    assert_match "brew upgrade agensfield/tap/ramiz", output
  end
end
