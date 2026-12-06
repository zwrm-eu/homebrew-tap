class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.13/zwrm-darwin-arm64"
      sha256 "12b4dc8fccbd4a8d7e309b0b0ff1b602089de459b45b3574d3043bdbb7c6f2e2"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.13/zwrm-darwin-amd64"
      sha256 "d6b25777e7779c560e3cc49aa0b0659b63f594e6583a52053dd2415c6f3e0511"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.13/zwrm-linux-arm64"
      sha256 "b337339df94f68d72fbff1e3b11c421764ebbeb882b037cbddb2a6b017d0cf8c"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.13/zwrm-linux-amd64"
      sha256 "36a5a6051343964a8c423ecc3c94ffb9685fb991a6fcee992f8a42d9f23d5057"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
