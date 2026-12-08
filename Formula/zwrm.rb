class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.23/zwrm-darwin-arm64"
      sha256 "b081047d7c554a2e4d26f66758f828ebf9f16d84fefa0244370afe008221f8fb"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.23/zwrm-darwin-amd64"
      sha256 "370853c6a25d7f81ff88ad0ee9c60451a7cc8918233ebe6fc0c91176de55a552"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.23/zwrm-linux-arm64"
      sha256 "5f0320e1fae29f55953095aaabe17ec810aa9c0f78422377edcc0fcec9e638d0"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.23/zwrm-linux-amd64"
      sha256 "e658f75c538d3f8f5be62f945fef03532a0a4706651cecdd4872362ac74876ab"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
