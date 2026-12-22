class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.0/zwrm-darwin-arm64"
      sha256 "8152e8daebc5f5f74d7e837f2901e6f8848450388ab3ac976683d0533b6e9d34"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.0/zwrm-darwin-amd64"
      sha256 "53496f89d6ec63e2ccee14ff8dbb91c735b5bd73b4eac8938d31e04cae49e5e4"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.0/zwrm-linux-arm64"
      sha256 "2b7b71cae614e94bdc00723b46a49b17e5a1cf33f959bab6ec80f6a432d8702b"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.0/zwrm-linux-amd64"
      sha256 "25182f54c0dca004e053033bc2ab892b6fa359645287291b7000051aab2dee76"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
