class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.8/zwrm-darwin-arm64"
      sha256 "395edecd3eda0754e483c6efe520ac2d833772fc2d233afdfbd78e3be1800693"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.8/zwrm-darwin-amd64"
      sha256 "d58c0df2211636c1a279e5f8805e8b260002c27b20bb5df0976a95a6f7534000"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.8/zwrm-linux-arm64"
      sha256 "d17177cc4059151389f3694655435fa93b3dde8289c48883081e1ae51464043d"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.8/zwrm-linux-amd64"
      sha256 "cba980197c1ed44a70a4de2ae685c32641638215e346fb8086c50666eca58f7a"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
