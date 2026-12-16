class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.10/zwrm-darwin-arm64"
      sha256 "59edde4be8d6a7132052b3757c85389c96816de71f66813c54bd6224238af133"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.10/zwrm-darwin-amd64"
      sha256 "d333fccc15a52bdda164a156704678eedaa6c63cb34e95514f5fce837f0b1ef3"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.10/zwrm-linux-arm64"
      sha256 "0e92a9c37dde71f34940dc6e10c2a84baae172d6259e9a01bc6d4700830ac2b4"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.10/zwrm-linux-amd64"
      sha256 "faaacff1663f3b89de9a0fbf8b114505fe0f6309348b48ba0f78904d116facfb"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
