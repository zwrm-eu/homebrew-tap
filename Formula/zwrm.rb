class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.5/zwrm-darwin-arm64"
      sha256 "eee3b8b69bf668d1beddaa854bc449f4ddd3db37eddb63c2bead57adce2845da"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.5/zwrm-darwin-amd64"
      sha256 "9b15fda306723afa73a7d6cb4919c56d26763f3b519a644889ed6e2e5bda93f1"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.5/zwrm-linux-arm64"
      sha256 "ac20a21bc50ed244466bf4825254a56437530eb10a3e46ae150a6d2a241222ad"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.5/zwrm-linux-amd64"
      sha256 "89a62d916042c0f4dc0820446fc3a61672b036ff70632f92b3b00f0bbfcd6c62"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
