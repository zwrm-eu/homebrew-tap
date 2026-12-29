class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.20/zwrm-darwin-arm64"
      sha256 "b801659d4bcf718d705e60df7e6e9301fe245f8ac55f0ac5736d1bb5d8565b97"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.20/zwrm-darwin-amd64"
      sha256 "2464eb4689f3cdc15bae36f6bc764de9732c3eb7bf2a712a3b06d28c6a482923"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.20/zwrm-linux-arm64"
      sha256 "f1705d72b1e341013f4c13c1b2cbe74507dc4ad488a836749bf2c1b32b8b058c"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.20/zwrm-linux-amd64"
      sha256 "89a7782401bd06401af0cc95f1691bdbce8febbf124b05a74575486036c8f17b"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
