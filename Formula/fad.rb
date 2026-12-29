class Fad < Formula
  desc "Upload, download, and install APK/AAB releases on Firebase App Distribution"
  homepage "https://github.com/ntsk/fad"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ntsk/fad/releases/download/v0.1.6/fad-v0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "1a0ac232f99487a2d3072ba912b9b1c474c9b8a4c33670e4e7b00d961f88a3c5"
    end
    on_intel do
      url "https://github.com/ntsk/fad/releases/download/v0.1.6/fad-v0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "cd196ac89dc1921a91b61fe38141963317ad6a97bcdde96aeea0cc5b9323b4d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ntsk/fad/releases/download/v0.1.6/fad-v0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88277b0c27f1e710ce5062a4d02b9b84e7e3f14673055543ddcf1215e4da6e1a"
    end
    on_intel do
      url "https://github.com/ntsk/fad/releases/download/v0.1.6/fad-v0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c59352b36cb2be9297b5a49c3f7e96eb12c02dbd25fd8e453b72b8db9cdfebe4"
    end
  end

  def install
    bin.install "fad"
  end

  test do
    assert_match "fad #{version}", shell_output("#{bin}/fad --version")
  end
end
