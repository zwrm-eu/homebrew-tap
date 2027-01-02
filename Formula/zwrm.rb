class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.13/zwrm-darwin-arm64"
      sha256 "46e5c99a60d5616023575a85c6743b8e851ebc36b2f431210a645687026fad05"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.13/zwrm-darwin-amd64"
      sha256 "d741fbe8ab8e3de70d757cccbc50bac3c6dcc5db9632b50545e4ee65f8314f80"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.13/zwrm-linux-arm64"
      sha256 "d5513db33afa0c8cebd6b6cf0bcd68550bd7ce65fc13d4dd739c84570ff87729"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.13/zwrm-linux-amd64"
      sha256 "70006feb2663a5c4791c121f84c145c16d45aa4a77085511100e9ab6b35d4fcc"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
