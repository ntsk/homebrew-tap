class Fad < Formula
  desc "Upload, download, and install APK/AAB releases on Firebase App Distribution"
  homepage "https://github.com/ntsk/fad"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ntsk/fad/releases/download/v0.2.0/fad-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "250c1d1a66f63adfd8f813057d048bb83a5aa2ba25aef96c1a3da19ac22ca6aa"
    end
    on_intel do
      url "https://github.com/ntsk/fad/releases/download/v0.2.0/fad-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "ed1bd27b2c3ba73fa47015950330afff55ccb4ef335cd158a02b17bee9395412"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ntsk/fad/releases/download/v0.2.0/fad-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7fb8905b68b950e14093f298231ae7f6a152af0e12690f7fddaa380b913618de"
    end
    on_intel do
      url "https://github.com/ntsk/fad/releases/download/v0.2.0/fad-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "152af2447056fb978218c5beb8849da0e42e8cb19806efe52a6e51eb6c2a9ab2"
    end
  end

  def install
    bin.install "fad"
  end

  test do
    assert_match "fad #{version}", shell_output("#{bin}/fad --version")
  end
end
