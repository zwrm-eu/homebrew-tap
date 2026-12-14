class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.6/zwrm-darwin-arm64"
      sha256 "f53365e6778893a253838ddbc3abd9874bad33f3bd156eb988df1d291af7a056"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.6/zwrm-darwin-amd64"
      sha256 "61e3cf795d4c69a8e82c647fe216481f386012962b56b32020951fc669e96f2f"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.6/zwrm-linux-arm64"
      sha256 "1b8b03513087a2827ad33c294b4eb18ce816663737114a731247046a2de8cdc7"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.6/zwrm-linux-amd64"
      sha256 "427f59c61e3b7a27a17a0a27ebb1ced73581904e7c29f413f64a11734e155468"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
