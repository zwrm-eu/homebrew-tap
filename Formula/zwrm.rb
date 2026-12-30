class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.30/zwrm-darwin-arm64"
      sha256 "ccc705f0f62fb4d066236d6cf0763cf89e367bc1781be3d7587992c6620e9e34"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.30/zwrm-darwin-amd64"
      sha256 "ae72176d0cc21bd2e7a046e3da201b012241768c7672152c8bf137b4b9654214"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.30/zwrm-linux-arm64"
      sha256 "29b4fd1974a3939ede994f08f25ab7ce03282ce3bfc320977de1692aea0e5400"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.30/zwrm-linux-amd64"
      sha256 "02b7b63af29dbc0fbcab1090049b4e3b40437e3c76dd924a0226572b8e129d44"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
