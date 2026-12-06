class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.17/zwrm-darwin-arm64"
      sha256 "894f04cb73807f5c7557c116cae18cefd7ef1efbcafca14cab4df6411ba65bcf"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.17/zwrm-darwin-amd64"
      sha256 "a585cb394d30e6ee813326b6c9e39dd654e2523fca8e9ba0ec9e16be15ab7c57"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.17/zwrm-linux-arm64"
      sha256 "fb305a7e39fc3c0b1c2c460ee39d1fb24e2ee332e15cc3c77d14109ce3d65e9d"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.17/zwrm-linux-amd64"
      sha256 "7cc428a03c599d62680e92a97d0b97969e7ff1c875dbd9cb605ff603f4acda6a"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
