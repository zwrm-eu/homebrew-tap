class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.29/zwrm-darwin-arm64"
      sha256 "a8e549aa00e730190bac7210be79a0307cfcdabc75239d621430c8c556a8110f"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.29/zwrm-darwin-amd64"
      sha256 "ce0a1f901aef90d6758eb14f10b9f01d9b4db1f808e42c79067ec7a65442968a"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.29/zwrm-linux-arm64"
      sha256 "135d29ddcd1b41c39e784d8f2385b6b05efc896336ed62c6040fe852942d3feb"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.29/zwrm-linux-amd64"
      sha256 "df63ae4bb10a416f03955a8f123ae35f2c4f7f3683d49489d57a9b9740c64f61"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
