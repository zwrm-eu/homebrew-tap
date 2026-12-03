class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.41.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.5/zwrm-darwin-arm64"
      sha256 "876fac46e2a05b58cc7b9c5c6e27a00bcad7ee86ffdf4941327bc98e04d640a4"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.5/zwrm-darwin-amd64"
      sha256 "8e14afb6f4edb63317782c8b315500f1c606b7e127d4564a7eadc5decd5ae39a"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.41.5/zwrm-linux-arm64"
      sha256 "5e71e81729a8ee28f8f48fcc1bea5956ddb1cab172837dd7f4e0517eac46184c"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.41.5/zwrm-linux-amd64"
      sha256 "2a055d2399b705b2bdc6faf64447ad3c61e4adb535592e483c6754ec7299b096"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
