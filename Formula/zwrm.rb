class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.37"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.37/zwrm-darwin-arm64"
      sha256 "7763b9afbc632f4dc24698b9e76942fa644e797681e4ee185669becc18f770c0"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.37/zwrm-darwin-amd64"
      sha256 "1926740ea32280f41cedd662721d2ac02dcc5249bd6e6d79a344369854df44b1"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.37/zwrm-linux-arm64"
      sha256 "e673fd138989a6a5cd6e46961fe6087300fc9d0c5a28c742ccb25d9800c48d4e"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.37/zwrm-linux-amd64"
      sha256 "0e4a618247e57d8634b352052054221c576f88b46e5542fe35e3197abf3b7195"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
