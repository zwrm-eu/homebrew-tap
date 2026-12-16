class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.11/zwrm-darwin-arm64"
      sha256 "2c596060084fb4a7819867e4d9c45aa0117da26585a4ac7acd9f059327409cf8"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.11/zwrm-darwin-amd64"
      sha256 "4804ce2f92ae56f2cdbc544994b1790b85ab35674f7c9f467ffae0334bcce6bf"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.11/zwrm-linux-arm64"
      sha256 "811baaa1edfe4fb9173c3f5b2a2e2d6af4d9f57477c667e3279bff8f96f1ce2c"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.11/zwrm-linux-amd64"
      sha256 "6e8abc05b49f6a8c09462c4497000a768faa83386945933a1ffa430db772d72c"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
