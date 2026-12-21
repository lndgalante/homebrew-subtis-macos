class Subtis < Formula
  desc "Find Spanish subtitles that match your video files"
  homepage "https://subtis.io"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lndgalante/homebrew-subtis-macos/releases/download/v2.0.0/subtis-2.0.0-darwin-arm64.tar.gz"
      sha256 "7cf1e15a3d9ced6baa515dc21a6d146b54c3301881884ddd0fb618b9f53269ce"
    end
    on_intel do
      url "https://github.com/lndgalante/homebrew-subtis-macos/releases/download/v2.0.0/subtis-2.0.0-darwin-x64.tar.gz"
      sha256 "0dddb66f87382f07b6fbe64a000ca7d4bf7a50a1642ce00eb6014f498a604aa9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lndgalante/homebrew-subtis-macos/releases/download/v2.0.0/subtis-2.0.0-linux-arm64.tar.gz"
      sha256 "8e531261265c53f4dbd8a3d81c2c5f8f07eefb4891a1894d115021e28be26f78"
    end
    on_intel do
      url "https://github.com/lndgalante/homebrew-subtis-macos/releases/download/v2.0.0/subtis-2.0.0-linux-x64.tar.gz"
      sha256 "8809a8028be9255ef3314688c7923d145b94b48bce10c64fb06a385c83b9b46d"
    end
  end

  def install
    bin.install "subtis"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/subtis --version").strip
  end
end
