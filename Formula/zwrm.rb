class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.10/zwrm-darwin-arm64"
      sha256 "095d2ea497fa145fe237e822fd3a5ec7a74af0f16fe909a93070a8555617db5b"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.10/zwrm-darwin-amd64"
      sha256 "16a8ab254a176374bd36b43977b2d3a50eea7c96789de2d5db26f71966f6f414"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.10/zwrm-linux-arm64"
      sha256 "7a6da98d4c68373f017138e6cccc52f33a3969e15d2033ac4d07df2f0afb3ccf"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.10/zwrm-linux-amd64"
      sha256 "c3fd6c3cfc238c552e73a6a2bb3300a52986991f834ea093f9a8326433d0fc9b"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
