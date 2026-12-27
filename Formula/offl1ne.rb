class Offl1ne < Formula
  desc "Take your digital life offline — Google Drive/Takeout migration and portable local/NAS Google Suite"
  homepage "https://github.com/aterreno/offl1ne"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aterreno/offl1ne/releases/download/v0.3.1/offl1ne_0.3.1_darwin_arm64.tar.gz"
      sha256 "483e39c1516ef94c407a1fb43720d3897bc70d7df841e30a7e1d696dfc3e99d5"
    else
      url "https://github.com/aterreno/offl1ne/releases/download/v0.3.1/offl1ne_0.3.1_darwin_amd64.tar.gz"
      sha256 "c164dff57fdc42cad9da3c3cf4654e5fbe2c98d1259a21581a8c8af935d3c707"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aterreno/offl1ne/releases/download/v0.3.1/offl1ne_0.3.1_linux_arm64.tar.gz"
      sha256 "6fa02f1fadd6f4515ed842aaec6d2581ac520020f25cc3866a6dad263669e403"
    else
      url "https://github.com/aterreno/offl1ne/releases/download/v0.3.1/offl1ne_0.3.1_linux_amd64.tar.gz"
      sha256 "0a9869e1f737b6827dcbb4136bd88446c2c62cefd2e9544913045c9ebc7e36ac"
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
