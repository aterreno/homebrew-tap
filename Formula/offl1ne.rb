class Offl1ne < Formula
  desc "Take your digital life offline — Google Drive/Takeout migration and portable local/NAS Google Suite"
  homepage "https://github.com/aterreno/offl1ne"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aterreno/offl1ne/releases/download/v0.4.0/offl1ne_0.4.0_darwin_arm64.tar.gz"
      sha256 "0b1e82b52cec5c256e1b6ef1df7037d15f7e360a845f1f59c2b0e9dcf26e9f82"
    else
      url "https://github.com/aterreno/offl1ne/releases/download/v0.4.0/offl1ne_0.4.0_darwin_amd64.tar.gz"
      sha256 "381c83613bfd1e8fe6a4899b993c831986646c3d082e134b8f287cc5c412e621"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aterreno/offl1ne/releases/download/v0.4.0/offl1ne_0.4.0_linux_arm64.tar.gz"
      sha256 "40a3bffea07f9dd46f1fd8a636e47b3271c5a02f3c085b65cc14edbf1ebf225e"
    else
      url "https://github.com/aterreno/offl1ne/releases/download/v0.4.0/offl1ne_0.4.0_linux_amd64.tar.gz"
      sha256 "9cda8b23a8c4724788e9642d0a455194c5e9d032715e201a1deeac9011320a15"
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

      Quick start (zero config required):
        offl1ne start
        offl1ne sync
        offl1ne takeout pull --delete-archives   # after "Add to Drive" on takeout.google.com
        offl1ne import all                       # Contacts + Calendar -> Nextcloud, index Gmail
        offl1ne mail serve                       # Browse your offline Gmail at http://localhost:8095
        offl1ne stop
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/offl1ne version")
  end
end
