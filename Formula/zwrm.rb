class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.30/zwrm-darwin-arm64"
      sha256 "0774f727f7b3355146696d584ae602202ed37898f7640e88052abde9c8ec1541"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.30/zwrm-darwin-amd64"
      sha256 "b751a809e900691a1220cd5bd8fd49c60f86f1c58af6b421ff90a687362dc997"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.30/zwrm-linux-arm64"
      sha256 "015657f714102da63fac7aebffdb5cd6d3653e698effb8e674f9ea7ad3fec66f"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.30/zwrm-linux-amd64"
      sha256 "1b8f0a0a3ec9e5b882d4e656e81b60705965e3991765b8e6f625eb020c1cf668"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
