class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.41.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.7/zwrm-darwin-arm64"
      sha256 "5e5437cf34343fbb53f69bd63b759cdf4f740abc039536412c78567e04da4197"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.7/zwrm-darwin-amd64"
      sha256 "d5e444d7e0889c492bea9daa9e4234c91f36ec32ce45b63b8a9126a82a0fcd32"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.7/zwrm-linux-arm64"
      sha256 "2c7be98c277d14c3f463d02a6e38bf1223b7a84309a08f159afa1a3bfcd30fc7"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.7/zwrm-linux-amd64"
      sha256 "282935ec09061298fb0723ae7bac26b800a1fa1d425f29921edd63f12412b5cd"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
