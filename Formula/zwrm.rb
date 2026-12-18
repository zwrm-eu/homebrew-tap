class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.44.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.3/zwrm-darwin-arm64"
      sha256 "723a240200db25116f5880daf8f20da9a4bb40624592a19b70999baf3f8b4cff"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.3/zwrm-darwin-amd64"
      sha256 "c296405d34cd166ef7500617fd72ed6ffd6883d44313d5a3972fa7a90c579d18"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.3/zwrm-linux-arm64"
      sha256 "9c11a8b7b87a17784e140483c60f4fe119d419e2d707905973d6650d691454c9"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.3/zwrm-linux-amd64"
      sha256 "3b94647ae8b1c45c68c8c217571e630085e1a7c5be1ec9273853327adabaf414"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
