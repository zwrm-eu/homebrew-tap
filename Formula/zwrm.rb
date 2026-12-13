class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.1/zwrm-darwin-arm64"
      sha256 "b5a715f9bd2e750c79578ff51e092573339bcbd034ffee260422fa97670ee193"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.1/zwrm-darwin-amd64"
      sha256 "884131126aeb8ad6b3dafb39436ff05ff80cd0c73bc37e69ce2b117186ce25ba"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.1/zwrm-linux-arm64"
      sha256 "1b03d5a94fe12b8aa43716e94d506f8b3f98ba0713a2f5dc4dc28102af276976"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.1/zwrm-linux-amd64"
      sha256 "2cc79f848dded04ea571b409ce3ebc6a60d42628f21a9dd9a76e36c6ab7ca808"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
