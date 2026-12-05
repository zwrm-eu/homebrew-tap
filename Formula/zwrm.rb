class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.10/zwrm-darwin-arm64"
      sha256 "65ebc3cc5bffc4b2bf599bf5440a789e895156e5530426a3a2048e762e8b46a3"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.10/zwrm-darwin-amd64"
      sha256 "bcc5a5fe0fe969d23cdc1c47b3e77cc81611092650c93025792f21d6dc1a7a56"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.10/zwrm-linux-arm64"
      sha256 "da858b6f5b8ea4eed050a4ed0264063ecbbab1c426649847a7ce17757e971f11"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.10/zwrm-linux-amd64"
      sha256 "c4390c073d0f9ff0099dcb1de98078ba2142af89bbce203c1054c14b2ecc208b"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
