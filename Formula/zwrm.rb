class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.4/zwrm-darwin-arm64"
      sha256 "90fb777fa819bbbb081ac1ea4c6b6430cb5b2f717fe0ae5631a91c449c8dd123"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.4/zwrm-darwin-amd64"
      sha256 "0c0e9f33e39300bf8c8b0d99a9059a91daf8abc04ec55d25666ead2ca06c2a2e"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.4/zwrm-linux-arm64"
      sha256 "9f890a3fac8c169fd159e717a960c92f5748654411abc521fa76543786c110b9"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.4/zwrm-linux-amd64"
      sha256 "ecbda64f3adbcc64075816872ce5f1d38133fddf8864668e9dcdaaeaaf48adc9"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
