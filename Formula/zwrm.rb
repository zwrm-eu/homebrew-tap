class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.14/zwrm-darwin-arm64"
      sha256 "d20ea7a6a00ae6f25a3df2ccd6f2eb3ff9ddce40d7d60ce504f2beecb3c536b0"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.14/zwrm-darwin-amd64"
      sha256 "2c323b2bf139ffb082d4e2974d349c41b5cd86c70748f0ddda09bcf83ce7be00"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.14/zwrm-linux-arm64"
      sha256 "e0967baef13952cfc76fbed50a2740873843c73d92b07aca9003d08e84f038c9"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.14/zwrm-linux-amd64"
      sha256 "eddc379b29fab79f4add23fc0e5f9c2cb5b736b5f07765b87f795f694c509258"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
