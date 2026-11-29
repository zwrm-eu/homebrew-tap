class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.28"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.28/zwrm-darwin-arm64"
      sha256 "f212d3b479a2d8de82c54dcb73998b7ab471e25fb02d47ff76fe482c19a5ab27"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.28/zwrm-darwin-amd64"
      sha256 "7bbf6508e67efca8e96de37e194cb8ba874709dfaf29f509329e606cbb4ccf37"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.28/zwrm-linux-arm64"
      sha256 "dfe81578ca91d936b846af8661e795cfbf1779db17e758cfbe4b414572743ad9"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.28/zwrm-linux-amd64"
      sha256 "04708a09195300c9bc667733517c06167aeed033720c94b69e64ef6a063a5c93"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
