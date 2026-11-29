class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.29/zwrm-darwin-arm64"
      sha256 "242457931e1fdd340ca6b5e8d359d86fe9259f8c89befd6fe9668959ff746e10"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.29/zwrm-darwin-amd64"
      sha256 "2c6890ccf971954db3e249b92a91810454bc7761f60142b0d018da9c786bcb48"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.29/zwrm-linux-arm64"
      sha256 "278045f7bb3dbe93ba0c34d01c10d97ab4af6a58106f52c64336efc33d9b51ff"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.29/zwrm-linux-amd64"
      sha256 "88e0a412db606006ece0b98dc4f2aac43f4ddbb530d32e2ed77b143fb021e77f"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
