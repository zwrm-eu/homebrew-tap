class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.8/zwrm-darwin-arm64"
      sha256 "8b451be0288fe04c90f181ee00f34ffcacd795ad19356f7a1d2e1392709c6fa9"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.8/zwrm-darwin-amd64"
      sha256 "ad21274fa510adcf4a5496414f71f476e0b076377c87de123a17a6bd2ffa261d"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.8/zwrm-linux-arm64"
      sha256 "f211c21d2bb34ea7d0c886fa7c1e71f9a8621a100b00913177813c54bd50bac9"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.8/zwrm-linux-amd64"
      sha256 "e381ed29da9af6be0816be69a7be9b21b5d926e5b46902cd8e33c9f357b5b6b6"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
