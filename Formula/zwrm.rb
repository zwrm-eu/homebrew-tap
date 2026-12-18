class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.44.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.2/zwrm-darwin-arm64"
      sha256 "2abd7f2e7465b264c1d119935e1875f55f484c91dfcbe434a5fea788fd33b479"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.2/zwrm-darwin-amd64"
      sha256 "3ec1a778e819a3eb07763a5e76720247917c1ebce749de7f355435178ade9324"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.2/zwrm-linux-arm64"
      sha256 "8bd93a3bf0f0f355d20c01e8f24b2805b9903723a58c5693b07044f17e256ec1"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.2/zwrm-linux-amd64"
      sha256 "31524c54ae44c3c20060152d3a40298358c7459077540faac4aecc54a2ee3536"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
