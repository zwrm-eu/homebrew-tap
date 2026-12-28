class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.16/zwrm-darwin-arm64"
      sha256 "80cdc231f58aa87965050d44fe0e727abe4ba2e2233841e258c464a07f6f9428"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.16/zwrm-darwin-amd64"
      sha256 "90636f576f04f77c021746107ea650c598f1f9e1a76e65b0677a3258c0069693"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.16/zwrm-linux-arm64"
      sha256 "e03671e83fe529e62e62e8c3a4117409c8a5e80570c0d8125948fbe25d4bc114"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.16/zwrm-linux-amd64"
      sha256 "0bc1dab7abe84773175b48ac2e41f43a0871624418129a1a3e6bf87cc3093a11"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
