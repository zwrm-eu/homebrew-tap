class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.0/zwrm-darwin-arm64"
      sha256 "9fdecc676713790ec5ec625f1e5d04e4bf56e139db254e8af7821198b0332284"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.0/zwrm-darwin-amd64"
      sha256 "c57baafb527d696ec138131c26caee03fd6e2baa723d9c15ddd612869e6aa915"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.0/zwrm-linux-arm64"
      sha256 "0cfc77add64412a61a696b149a0cd92b885a3ce0ed584066e2e3c189625b8aed"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.0/zwrm-linux-amd64"
      sha256 "07ceb0326fa09fdb9e866dc7cb15d25fd900b6ee2bae68a16d33724e3189b74b"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
