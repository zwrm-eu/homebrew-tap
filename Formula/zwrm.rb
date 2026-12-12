class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.42.33"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.33/zwrm-darwin-arm64"
      sha256 "8d29b7c989932e3915017b9d63ed89ea367eef9e1128f5614dd6ef83bc96ceba"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.33/zwrm-darwin-amd64"
      sha256 "1615c3d044153d833b0e58d6b607048ffdeca78963b4dccb8438e5098294fe81"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.42.33/zwrm-linux-arm64"
      sha256 "a72f77497f34e15e1265e07d9093b8438a41b90aaad84f4a5ec2a86812cd8d48"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.42.33/zwrm-linux-amd64"
      sha256 "dd43a17b2daddee96787c5b9674e6f2a54cdff8af88186c7872fbdd86629233f"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
