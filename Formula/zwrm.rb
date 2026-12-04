class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.3/zwrm-darwin-arm64"
      sha256 "755f5ddb154fa47d2f77c1371729f704fa828961494af2206f14009034dcf2dc"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.3/zwrm-darwin-amd64"
      sha256 "5b1cd0dcc92fa1679387ec32769e237b3b1795a1073859e153effae2a0d85a4b"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.3/zwrm-linux-arm64"
      sha256 "11fc6a9fb9d1d311f1bbbd5f49a7640ea9c49262c3686bf1fd2e65fed6f11de8"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.3/zwrm-linux-amd64"
      sha256 "a7260292dac61cefa11bb8c2547e4d1592b6b5dfc89d0a27092370db6433f926"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
