class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.9/zwrm-darwin-arm64"
      sha256 "74f9b35843963f3c03aa3029cd02925441ee6dcd05b4559fda09a02df03f6a99"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.9/zwrm-darwin-amd64"
      sha256 "f23460d5116b036450e468f28aa900ea1084de14789e20a522526b738bb66fe5"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.9/zwrm-linux-arm64"
      sha256 "e26fc981ed09db25a93707f543e6111990423e600caf5d00611ea418e7c2a16e"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.9/zwrm-linux-amd64"
      sha256 "473a9b45e9646b17eff6a77633143c13b9ef3618130314cdf78030ed6b1312db"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
