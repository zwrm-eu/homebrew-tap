class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.8/zwrm-darwin-arm64"
      sha256 "3ade675944e16bd9ab2ed09ed792a5154af7465833384ddd797ef8c9ff653bf0"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.8/zwrm-darwin-amd64"
      sha256 "5b53d0d40bb3446c3a8e70f11fc80cf158716e2cc70ec72f196c20cafb6422f3"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.8/zwrm-linux-arm64"
      sha256 "ef1c0a575859674908b866cdf56bd788fb26e75af8dd28de19efbd7dad578279"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.8/zwrm-linux-amd64"
      sha256 "f55de9ed68c68217d03a63df40b9e67519ce3e2b75cf7b46cb9141ae62b8c380"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
