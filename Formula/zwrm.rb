class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.28"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.28/zwrm-darwin-arm64"
      sha256 "e5706adbaaa7a7bfb72c06ab19b856d3b88fe6e1acf97482f93398d693593243"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.28/zwrm-darwin-amd64"
      sha256 "bb103bb144d05250fc214d14b0e95f5867db9a7f884497a0198f4671e04ae600"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.28/zwrm-linux-arm64"
      sha256 "85c51dc450936abb170c27514d1047d072193b802ce94cdf786859010ee9041f"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.28/zwrm-linux-amd64"
      sha256 "41589056bf6a9c12a9314692384895e7f2aa2c3a9edaa2dc38b63207d70135ee"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
