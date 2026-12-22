class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.44.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.7/zwrm-darwin-arm64"
      sha256 "b03fd65c5e0c656df68fbfa9e3146f614554a43b8a8607200d4ce9f07de95ca1"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.7/zwrm-darwin-amd64"
      sha256 "d55fc6ec958ba0e656ed5bce1e8b1d7709d1369881fb342b06e565300d5e2dd2"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.44.7/zwrm-linux-arm64"
      sha256 "81cad2168d5ad58acef7b857eaf254a3403c7b207620315420b52902a62f043b"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.44.7/zwrm-linux-amd64"
      sha256 "4825d8a2a97a73e9736032f172fe23ace25708f0e732818351c0fec3c405f6e3"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
