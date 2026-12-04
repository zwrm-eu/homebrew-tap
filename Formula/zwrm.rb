class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.1/zwrm-darwin-arm64"
      sha256 "3d9e84007de80b7499a74d4b229496fecaf368ef82332779d89818308dfab539"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.1/zwrm-darwin-amd64"
      sha256 "3d5a496e50c574ed8b6fc0f87d2de8537b4dabf06e7bd96b36cae5518764fb8b"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.1/zwrm-linux-arm64"
      sha256 "adba41f20e02fd8e81465a1ea3f704b0814b7a0cb2cef73c8e5774f514b8d6e6"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.1/zwrm-linux-amd64"
      sha256 "bcd46b9dc03f01ffd70120c6760e6ddbb849fa863ba8ff2484497b5c3c545a94"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
