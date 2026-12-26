class Offl1ne < Formula
  desc "Take your digital life offline — Google Drive/Takeout migration and portable local/NAS Google Suite"
  homepage "https://github.com/aterreno/offl1ne"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aterreno/offl1ne/releases/download/v0.2.1/offl1ne_0.2.1_darwin_arm64.tar.gz"
      sha256 "a2ca7f1c2c3b52991734d13d611760240f913bb632eb2d8265d0724cd06cfc8f"
    else
      url "https://github.com/aterreno/offl1ne/releases/download/v0.2.1/offl1ne_0.2.1_darwin_amd64.tar.gz"
      sha256 "138ef5f45eab49c7d5bb84cd67881eae3428ac39a72cdd5556c041f7616f1c4f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aterreno/offl1ne/releases/download/v0.2.1/offl1ne_0.2.1_linux_arm64.tar.gz"
      sha256 "d08fa626664bc55b72203cd0eaafb92c6ad209accee3f61a9fe0eef78d1cb2e1"
    else
      url "https://github.com/aterreno/offl1ne/releases/download/v0.2.1/offl1ne_0.2.1_linux_amd64.tar.gz"
      sha256 "4673abaf531ef8068d7c013dd8bc4ed5fd6db9e1b00c0c3c7320d0d473a9e9d9"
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
