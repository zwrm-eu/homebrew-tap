class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.31"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.31/zwrm-darwin-arm64"
      sha256 "ff0b1a6df843f85558376e2361b336f8613ae673bb5b42998d657e44d1d37c0e"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.31/zwrm-darwin-amd64"
      sha256 "ac4598c3a249babbbcbd55a654f99b241a15cfaf3b79a4d49763dd21653683cf"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.31/zwrm-linux-arm64"
      sha256 "7e5d8e714fa68199c5dd8e648c1441fd3935e4a94d7e7d3eecb3276b6869925f"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.31/zwrm-linux-amd64"
      sha256 "c1d35d1ff0988a68b713fc54fc5552cf8e01df959558f77d5c0afbc78bad8f69"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
