class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.41.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.1/zwrm-darwin-arm64"
      sha256 "ba02aa11462a74dfab5b32aff78c9429c4f5d37dadd5e5112a061ee04eada036"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.1/zwrm-darwin-amd64"
      sha256 "526d48540b1bd0bb4269710c95a9fac20a98c46f393ab8b99e8c044e003a755f"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.1/zwrm-linux-arm64"
      sha256 "8239580be38bc106dfa8f5c6ab4fb9108eb046a24e9b6131f570f071363cd379"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.1/zwrm-linux-amd64"
      sha256 "9df941740379b94c6aac0bf97eee73bf60eb538f84ddd7d1cc08afa834a085ae"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
