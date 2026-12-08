class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.24"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.24/zwrm-darwin-arm64"
      sha256 "db60ac768cf9b4c1e251309d8dc2cb4f233e59a5ab01001a7b01a56061e4a3ea"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.24/zwrm-darwin-amd64"
      sha256 "728878bb1cb9bfb8d893683e18d5d9be44f8a393738cb3941486e3caf56b39e6"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.24/zwrm-linux-arm64"
      sha256 "8aad2d7ddf6cd738dae609dad8d278f25633a38344aa8e099384d15746d5a656"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.24/zwrm-linux-amd64"
      sha256 "81b09a81308639d6d605eb68f18a41e27430e546b5c07699cf8779cdf509a274"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
