class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.25"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.25/zwrm-darwin-arm64"
      sha256 "c59a1d501ff04e5c1cef6704d8325f7d2838cafe959ff0338ffbfb84bc4e2326"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.25/zwrm-darwin-amd64"
      sha256 "c339ce7df494f09b92d4b09e3bc1ef504fb63ddee2768c8352fd47c0af89f5a8"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.25/zwrm-linux-arm64"
      sha256 "8b9d8b6b59eeb01700621f10c8ef62ced06d0ec869f1d4da81d918ce09303ee6"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.25/zwrm-linux-amd64"
      sha256 "e8390355ad17b627e8cd6e055eeb8a9651fefaf9fd248e5710af2d77a9e27af4"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
