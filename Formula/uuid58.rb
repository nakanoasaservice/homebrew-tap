class Uuid58 < Formula
  desc "Convert UUIDs to and from uuid58, a 22-character Base58 encoding"
  homepage "https://github.com/nakanoasaservice/uuid58"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nakanoasaservice/uuid58/releases/download/go/v0.2.0/uuid58_0.2.0_darwin_arm64.tar.gz"
      sha256 "9c1c6d18a5dfdbfa04cc68df6537ac75096d39dd31d0b3203fad8f884fc5dfd9"
    end
    on_intel do
      url "https://github.com/nakanoasaservice/uuid58/releases/download/go/v0.2.0/uuid58_0.2.0_darwin_amd64.tar.gz"
      sha256 "85c3d870626226363c01988bc70c8a9c0bd1c907656986348047c88cec491a9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nakanoasaservice/uuid58/releases/download/go/v0.2.0/uuid58_0.2.0_linux_arm64.tar.gz"
      sha256 "0e3d34ee31d913009a29fcf3ac97003612f2a9de1b0bde3f048de74eaaacbd26"
    end
    on_intel do
      url "https://github.com/nakanoasaservice/uuid58/releases/download/go/v0.2.0/uuid58_0.2.0_linux_amd64.tar.gz"
      sha256 "dbd24448e9fce8b82de207c3884cf0b492cb57ec373aa196709cd663d3148f04"
    end
  end

  def install
    bin.install "uuid58"
  end

  test do
    assert_equal "uuid58 #{version}", shell_output("#{bin}/uuid58 --version").strip
    assert_equal "XDY9dmBbcMBXqcRvYw8xJ2",
                 shell_output("#{bin}/uuid58 encode f4b247fd-1f87-45d4-aa06-1c6fc0a8dfaf").strip
  end
end
