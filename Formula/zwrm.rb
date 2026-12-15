class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.43.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.7/zwrm-darwin-arm64"
      sha256 "277795e12441e95dff1fefb75142311b3971eda5f0829002b677d3c9a054edf2"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.7/zwrm-darwin-amd64"
      sha256 "d1322efa96d3d31f28de7965a1e54a433f2de7fc7527cf581ab4f4b2b0c6476f"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.43.7/zwrm-linux-arm64"
      sha256 "f4f4f9db010a2a71c6f0bdec4667c60130e08541c9bf7c0f15579ef93d9b03ae"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.43.7/zwrm-linux-amd64"
      sha256 "c9dbf807db08e0ceec0276de52eb9045769f6d5b6bde4c82d81bdf71efeff644"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
