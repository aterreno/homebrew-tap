class Offl1ne < Formula
  desc "Take your digital life offline — Google Drive/Takeout migration and portable local/NAS Google Suite"
  homepage "https://github.com/aterreno/offl1ne"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aterreno/offl1ne/releases/download/v0.1.0/offl1ne_0.1.0_darwin_arm64.tar.gz"
      sha256 "d529985688dc1b932f7da05cba28f6a1b54bff66d7e48557483f7bc356d77871"
    else
      url "https://github.com/aterreno/offl1ne/releases/download/v0.1.0/offl1ne_0.1.0_darwin_amd64.tar.gz"
      sha256 "313264606cfa9266e5ce0b931c7a4a61050923e5ef098e96be98904d91357089"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aterreno/offl1ne/releases/download/v0.1.0/offl1ne_0.1.0_linux_arm64.tar.gz"
      sha256 "a1a217f2ddc27f5e42112c99ed77c4575b8efdb479073dfb87cbc827a282c511"
    else
      url "https://github.com/aterreno/offl1ne/releases/download/v0.1.0/offl1ne_0.1.0_linux_amd64.tar.gz"
      sha256 "77480312d5b44b55afc97a30c6ef078bdcfe4ae845fe32ad4dcdd30fcac9231b"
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

      Quick start:
        offl1ne init --vault ~/offl1ne-vault
        offl1ne doctor
        offl1ne drive setup
        offl1ne drive pull --dry-run --max-per-type 20
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offl1ne version")
  end
end
