class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.41.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.6/zwrm-darwin-arm64"
      sha256 "4ab8ea84e6eac4839b27c5e5d2f0112a901a17ad3b0818d1e1c0bd54c4241324"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.6/zwrm-darwin-amd64"
      sha256 "720e801673ccbddb5eeb10ff80da4e489f81019f55ff15a6cf7b96c1c3e1c1fd"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.6/zwrm-linux-arm64"
      sha256 "cab7099949fb283c533e9c6a078e436535e87b00fa1975688a34a661f698102d"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.6/zwrm-linux-amd64"
      sha256 "9d5a75776c0ce680ac5ce033d5523f37318759ddad5bcbd4051278414f2dd5d3"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
