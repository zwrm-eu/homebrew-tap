class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.41"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.41/zwrm-darwin-arm64"
      sha256 "7d2d549e825727ae59ce93dbfec696f150cd0f88dacf3afaf7d778a3a7333237"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.41/zwrm-darwin-amd64"
      sha256 "8f2aaa751bd2ef92abcf064d23bdb073be93d9c20250590fedf1cbd34d21485b"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.41/zwrm-linux-arm64"
      sha256 "881cd0670ae3b6eeb463e5775e9d55ad1e2976a4cf477938e4d6afe07827a849"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.41/zwrm-linux-amd64"
      sha256 "e14980f1bf03af91b60e7038d3459e2cfb265a975ebcc7129e9153c7bbf2ef6f"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
