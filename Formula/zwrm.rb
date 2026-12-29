class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.21"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.21/zwrm-darwin-arm64"
      sha256 "7024b1a146cf15882896553cc6a49b5c89226cdf0730e620dce7b51b03206e89"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.21/zwrm-darwin-amd64"
      sha256 "f66ed489cb28fb699380c90711718323270eac4da3ebb57708b6598d91e2972f"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.21/zwrm-linux-arm64"
      sha256 "8b852f7fd7f8d902f00cdf37873d1ae9acf8fecd0d9c9ae79e89fadbbcf8f046"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.21/zwrm-linux-amd64"
      sha256 "70aabc2bf7d81f891c14ec0ef95425270ee85311a4598c904748e0cb086e5efc"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
