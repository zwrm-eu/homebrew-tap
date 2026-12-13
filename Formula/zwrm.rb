class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.2/zwrm-darwin-arm64"
      sha256 "6d4ec256dd32da532ba34b3b9aa367290df4d15e7207579305e51bec9508cb6e"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.2/zwrm-darwin-amd64"
      sha256 "328d68c1ee30ae4a9ded725f89511ccb238d20cf32ac25d8ddddd2a65ea7ab31"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.2/zwrm-linux-arm64"
      sha256 "187ba498f27ab3ad4e342035223a487a6d525685223d7ff38c347bdda5245335"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.2/zwrm-linux-amd64"
      sha256 "9974ba02b9d984ce23cc7bb1891670ce857561eedf9b1cb4464fe3332c6cc815"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
