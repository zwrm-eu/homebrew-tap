class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.29/zwrm-darwin-arm64"
      sha256 "480a213adb60afaaff71fab411c8daa624d8e8f1c39f2d9cab60d3f735efbf13"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.29/zwrm-darwin-amd64"
      sha256 "8d2a2f636d688e1518ae2d6a358bf95337c5b195d6fee7a9046ca2e7861b45e9"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.29/zwrm-linux-arm64"
      sha256 "d38162095082142f9cb27cd50fc394720e5e018d5d96c469457bc23876bcf0cc"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.29/zwrm-linux-amd64"
      sha256 "e94ef7ba80c8c4ae502b7a5f80d723e468d38990a2c9d5172dbe9a774c7608c2"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
