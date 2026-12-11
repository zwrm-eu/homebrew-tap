class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.31"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.31/zwrm-darwin-arm64"
      sha256 "7211997f8b98b212db76fe94447405e3ba4d209ea263a3a5712efa1461be2d20"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.31/zwrm-darwin-amd64"
      sha256 "521af0d5b0d63e32e3d48a78516274b4c8ef6a488a90ef7dd28b9effeaaedde7"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.31/zwrm-linux-arm64"
      sha256 "d81e3400ca414c9d9b8cd5e5cdca9bbbcf36ed2838d2304a36846ac0dd51d4fc"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.31/zwrm-linux-amd64"
      sha256 "9bdfcbe05ab4f270eedba69faff91aee763ef4fc102ba06f53f6c54243e23e4c"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
