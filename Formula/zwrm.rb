class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.41.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.2/zwrm-darwin-arm64"
      sha256 "aa5855d28466057ed5867fb5a2c577ced5d1ae7273ab2b567a2d0a230e874329"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.2/zwrm-darwin-amd64"
      sha256 "c81ecbc5547ab87cb9139e0e51d43f095d90ff966c5305b5269cb04bae4307b1"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.2/zwrm-linux-arm64"
      sha256 "bfb04783e137a9fcebb240b6da6178a51878467b1e21efb641e84e7ee3bb4b71"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.2/zwrm-linux-amd64"
      sha256 "05d4e8f4422e02a5f062ab27d3267785e0c1434fc45f35c3a39be58b8770f0ac"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
