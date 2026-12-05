class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.7/zwrm-darwin-arm64"
      sha256 "d45cbf946d962d58ed445675d32099a1f0b5c2f2512ace6cf85123c427509d52"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.7/zwrm-darwin-amd64"
      sha256 "cca91d56d2e597bba46c3cfa89c7d8ca26480313b20a65f2d5ffc59e9332130a"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.7/zwrm-linux-arm64"
      sha256 "29ed5069feac487de506e454d48d80e8e97b4504728a374162f476514aeb1e69"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.7/zwrm-linux-amd64"
      sha256 "ef2bcc6280da4d7b5f9fd0ea93cd2361da7a8e1b3c029a27cd94ae52c0b7919b"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
