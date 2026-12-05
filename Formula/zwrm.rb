class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.12/zwrm-darwin-arm64"
      sha256 "1925a6c2c5903b38121938aaf8b85bf4a6a657415fa84775891982d24f4f7bf4"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.12/zwrm-darwin-amd64"
      sha256 "79a02c7946c2ca916e339a29d5c67ae7e4c756b58d860f42f9f8e59095e30181"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.12/zwrm-linux-arm64"
      sha256 "bb64a204515229d6b42b3173a6b8afb914e3040d5c1c430f21c2343aaf4c8105"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.12/zwrm-linux-amd64"
      sha256 "460f80133df706468bce1c4f0a3daf649c9e3c76105612b4ee45f0bfed9fb99f"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
