class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.40.39"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.39/zwrm-darwin-arm64"
      sha256 "9d8a70d154b36fa1a06cc8816505c58431cabb9b503515e047640da20b59a0a8"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.39/zwrm-darwin-amd64"
      sha256 "6ccec38a8a74d2243bac2c83ef692a68fbcafde73ec9028093f0f3a3a016c094"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.40.39/zwrm-linux-arm64"
      sha256 "a83323b56caf1ba95a87ba53104b8d94fc16894ede28ea79bd33c0f2ca886b2c"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.40.39/zwrm-linux-amd64"
      sha256 "e6a09748a7bcdc13be7bde25cbc3711066440d3d6fef6b7f2e0ca755ae8d315b"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
