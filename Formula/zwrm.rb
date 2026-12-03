class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.41.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.9/zwrm-darwin-arm64"
      sha256 "70ae74336078f5c43597df26e495840d940e9f24b6031cd69db0a1a5c803fbf3"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.9/zwrm-darwin-amd64"
      sha256 "f6d94d5d826733d516d70eec552a01909dda2add0507e6091604dbbcf17cd521"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.9/zwrm-linux-arm64"
      sha256 "e7dfed323090744d19381a03c12ab2c1825fc5b44333ff04167d1d1465dc14b8"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.9/zwrm-linux-amd64"
      sha256 "f0793f0d635678ec26a474b3ee77ecaf0c157c2116a7ccf230ab51fd332e8c26"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
