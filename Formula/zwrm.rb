class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.13/zwrm-darwin-arm64"
      sha256 "e983b75aa138907a9e61bde869c7c45fcfdbe338c6212ca2f867d50c7309177b"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.13/zwrm-darwin-amd64"
      sha256 "ef6eb5de56ba5137550c687d542fd262b75463fa839d6a4b7f9026aacfe1f9ad"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.13/zwrm-linux-arm64"
      sha256 "c1b475c49c0d8a736a8526f8f83e5df48bd10dadc67f70cbed3abebdab86e66c"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.13/zwrm-linux-amd64"
      sha256 "bb2529681496a10684651d045fe6d5499e6f9575476c9e8f2a3d52db5b2c4325"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
