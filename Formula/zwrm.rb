class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.2/zwrm-darwin-arm64"
      sha256 "d628f3082bade21cd1d571f2eaf69a74c3f20baf2acecb7c1ed088887fa5e7a7"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.2/zwrm-darwin-amd64"
      sha256 "8fa6b72767f55ce236cf1b1209ba36efc6ff052e43a50a99996c08412eb91346"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.2/zwrm-linux-arm64"
      sha256 "9ef4a033d8eae59aef00091dd02d1d58826c728535e7f93380bee4afafdf4aeb"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.2/zwrm-linux-amd64"
      sha256 "c16f98341f223d25f73a4aac015e523bd645fbf8efb96743745255994ac8d791"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
