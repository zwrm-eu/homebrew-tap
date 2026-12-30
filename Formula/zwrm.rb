class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.36"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.36/zwrm-darwin-arm64"
      sha256 "c4503ee4c54177dc257ab527616e058ffc0f09c91011ad1fa68e4b2dd45c2d09"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.36/zwrm-darwin-amd64"
      sha256 "70e60c87f43b103c7c32d0bf51d0aa3ca772904aadc68cd16ac6af446a6f5442"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.36/zwrm-linux-arm64"
      sha256 "a95d9fd250ee022192335e4fa1a10ddea194360b36f8aef4176cce550dcbee4d"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.36/zwrm-linux-amd64"
      sha256 "1ed22791b932e7df3049726ea667c01270f1e36f39f876b0e066ac514940c0da"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
