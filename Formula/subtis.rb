class Subtis < Formula
  desc "Find Spanish subtitles that match your video files"
  homepage "https://subtis.io"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lndgalante/homebrew-subtis-macos/releases/download/v2.0.0/subtis-2.0.0-darwin-arm64.tar.gz"
      sha256 "a2731e19dcc1165642f391a3f340936d44a9f521483ac53fa72b92343d534f9f"
    end
    on_intel do
      url "https://github.com/lndgalante/homebrew-subtis-macos/releases/download/v2.0.0/subtis-2.0.0-darwin-x64.tar.gz"
      sha256 "02a52963ff384f187fa32da9254d1098306ab22aec94ecd8c4849c56812ab652"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lndgalante/homebrew-subtis-macos/releases/download/v2.0.0/subtis-2.0.0-linux-arm64.tar.gz"
      sha256 "3c6db5822672c4429d0c5b8106c32fc0c31a197d58bc5dc76259ffdfd2e0ff41"
    end
    on_intel do
      url "https://github.com/lndgalante/homebrew-subtis-macos/releases/download/v2.0.0/subtis-2.0.0-linux-x64.tar.gz"
      sha256 "d2c299bc3df66013a16ba1daaebba39f6aceacde55bbe52c01a6407f046225f6"
    end
  end

  def install
    bin.install "subtis"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/subtis --version").strip
  end
end
