class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.6/zwrm-darwin-arm64"
      sha256 "e53b1b5b585fee92349d96a02e277bd4b9ff8b03ed89ad3a8d7bcd9ad60cb291"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.6/zwrm-darwin-amd64"
      sha256 "d23b53f22f5222e24dd866a789320e4bcb6e8f2e6d0f3eb210d86054780a9911"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.6/zwrm-linux-arm64"
      sha256 "80e50756fa3dd539ad1bd88058b052f217ef5e039893b67f62ec22d9a735c2a1"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.6/zwrm-linux-amd64"
      sha256 "03cddc0786687f3d8b16fdd1e678fd0827b55ea10352f68ddc57f644d3125a9e"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
