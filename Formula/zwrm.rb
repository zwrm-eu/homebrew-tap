class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.36"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.36/zwrm-darwin-arm64"
      sha256 "2d13a08ab947687bb3019e5c656730afc9b264642201bb2b414977c2fb6dcc1c"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.36/zwrm-darwin-amd64"
      sha256 "3bccdf4015883966c0dfab2d32d6880019e8621444fb6691d6a1851baa88f9aa"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.36/zwrm-linux-arm64"
      sha256 "48d97c87b621915cb65b3d518001d85592ce568d9dad2e765d3b1c1b84e86dca"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.36/zwrm-linux-amd64"
      sha256 "30fa5d6f695051ed33935a24fafaeebc9def52afb896472f06fef27c8cfc2d99"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
