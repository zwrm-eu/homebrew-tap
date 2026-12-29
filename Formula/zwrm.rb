class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.45.26"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.26/zwrm-darwin-arm64"
      sha256 "2d761e59f1c7fa9b914c35a2dd0920e5e029a0eddcfe639edb5d2958bf3bbebc"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.26/zwrm-darwin-amd64"
      sha256 "09590ffa795f59a5e91383ae19d371d13581af8ad7a69b49c614068134e9aab4"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.45.26/zwrm-linux-arm64"
      sha256 "4849041482cd73901c76aba5d60c918bd3e9762c341fb1ee9792f829a76f0d5e"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.45.26/zwrm-linux-amd64"
      sha256 "70c857e26eb1c1883b582ba8ecb314fc7e9400c13603210be8d398fd0c298d59"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
