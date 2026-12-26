class Offl1ne < Formula
  desc "Take your digital life offline — Google Drive/Takeout migration and portable local/NAS Google Suite"
  homepage "https://github.com/aterreno/offl1ne"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aterreno/offl1ne/releases/download/v0.3.0/offl1ne_0.3.0_darwin_arm64.tar.gz"
      sha256 "72c69684dc9daf2b1b14eb2565f9ce7983c48138b2bbbd124effdd5913aa840a"
    else
      url "https://github.com/aterreno/offl1ne/releases/download/v0.3.0/offl1ne_0.3.0_darwin_amd64.tar.gz"
      sha256 "aea63892cd5885b77b20ef34ff20024a3de929d269b06cc7ab3e905299fe2380"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aterreno/offl1ne/releases/download/v0.3.0/offl1ne_0.3.0_linux_arm64.tar.gz"
      sha256 "0efae1702fc570faa4634e0dc175bc391b4b6022f011897646baa441d7abf726"
    else
      url "https://github.com/aterreno/offl1ne/releases/download/v0.3.0/offl1ne_0.3.0_linux_amd64.tar.gz"
      sha256 "2e4ce43139e23376e965c4ccd2376d52889da56b39fe845605e5138e67a03117"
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
        offl1ne takeout pull --delete-archives   # after "Add to Drive" on takeout.google.com
        offl1ne stop
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offl1ne version")
  end
end
