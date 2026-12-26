class Offl1ne < Formula
  desc "Take your digital life offline — Google Drive/Takeout migration and portable local/NAS Google Suite"
  homepage "https://github.com/aterreno/offl1ne"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aterreno/offl1ne/releases/download/v0.2.0/offl1ne_0.2.0_darwin_arm64.tar.gz"
      sha256 "9eb3dd3e17c9027f8b06172dc53ef23ef316a84108d9e8ec6916f91be9cf9fcd"
    else
      url "https://github.com/aterreno/offl1ne/releases/download/v0.2.0/offl1ne_0.2.0_darwin_amd64.tar.gz"
      sha256 "9d0d1716c893c01711e7cf30004caa94772ddb9a7ecb74089ecda46968c4ab36"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aterreno/offl1ne/releases/download/v0.2.0/offl1ne_0.2.0_linux_arm64.tar.gz"
      sha256 "3e138248d1371614e54555b9dc1795b0ac821028b43d376d2110efba3dc8611f"
    else
      url "https://github.com/aterreno/offl1ne/releases/download/v0.2.0/offl1ne_0.2.0_linux_amd64.tar.gz"
      sha256 "f9c990fcb9435c4c69e636bcaa910e1793dcd1a0767e27c467d21b2089532f47"
    end
  end

  def install
    bin.install "offl1ne"
    doc.install "README.md", "LICENSE", "NAS_MIGRATION.md"
  end

  def caveats
    <<~EOS
      Recommended companion tools:
        brew install rclone exiftool

      3-command quick start (zero config required):
        offl1ne start
        offl1ne sync
        offl1ne stop
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offl1ne version")
  end
end
