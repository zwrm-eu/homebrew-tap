class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.11/zwrm-darwin-arm64"
      sha256 "40126dacc0806bc7d969684c31b13ed6401f3dfd62d8f24b9d49b6546d3634c3"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.11/zwrm-darwin-amd64"
      sha256 "b69b40bf9ebd60ff81936b95b8ca2e6893daf2d38cf2a5b599bfbc4faf316594"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.11/zwrm-linux-arm64"
      sha256 "ff0b25efc0daf6e356e1d3f7d0f5195d2fae3fb027c0f211739d3dc201f74336"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.11/zwrm-linux-amd64"
      sha256 "55b271e47b6af29f0e27f4c80ea48e92e892a37747f6bbe44bb7c4d0bf50ddf5"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
