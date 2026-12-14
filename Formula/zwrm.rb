class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.5/zwrm-darwin-arm64"
      sha256 "cca78c482e754e21e068c8fe1c476e27eb6c765b171568eb8aa6457f1288cdc8"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.5/zwrm-darwin-amd64"
      sha256 "a0f80e877db41c1369f6aa0ec2db8fd48e39edac96472415b214df0b3ab5ddec"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.5/zwrm-linux-arm64"
      sha256 "bb596a7ee8836bc1dc2bd528b2c99b462229a500f4960f09ff0f667d2214b28e"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.5/zwrm-linux-amd64"
      sha256 "d5e17f1495fe5153fb650014132cf2f8970f50aa0fe205802c4be1cb4c730e6e"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
