class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.32"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.32/zwrm-darwin-arm64"
      sha256 "370e426114238ab63d0761d30ef7590bd41fa9a36382b5ee2d1ce001846fedd2"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.32/zwrm-darwin-amd64"
      sha256 "6d59a84be2e9e354dae5e3588cf666581d32020f92076825af352db35afe5eb8"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.32/zwrm-linux-arm64"
      sha256 "125972a4280bc429e991ac860a10d418fe46b79868e3c950ba6126e1f7243310"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.32/zwrm-linux-amd64"
      sha256 "36eb475aa1b20c37799adaec586f340d74dec910c24cf252f19b730aa17602f6"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
