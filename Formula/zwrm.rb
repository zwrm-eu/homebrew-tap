class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.32"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.32/zwrm-darwin-arm64"
      sha256 "4240e817cd41aac7f9a031f1fca0d69a9266e1b790ce493880f01a1005a27e26"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.32/zwrm-darwin-amd64"
      sha256 "c3c35d20b10cb91c0739f35f12389f7fd44bcb74378c183f929b095b448fdf20"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.32/zwrm-linux-arm64"
      sha256 "f87c2dc5135b1c064b060ada3b0301237aa9c5f24bd0a359c03bc383dc7fd401"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.32/zwrm-linux-amd64"
      sha256 "00e2526c9f1bffb36737be526d3958898ff4c6bf72c3d0938a36195e4446025a"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
