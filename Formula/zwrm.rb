class Zwrm < Formula
  desc "CLI for deploying and managing microVMs on ZWRM"
  homepage "https://github.com/zwrm-eu/zwrm"
  version "0.46.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.3/zwrm-darwin-arm64"
      sha256 "db49f7211d7953e7343e0f59a43340efc4e626a46814762dc159548e840a5a48"

      def install
        bin.install "zwrm-darwin-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.3/zwrm-darwin-amd64"
      sha256 "f770e204cfd7e3777e01f86b7081de206b2f7bab23b565f599324657124c3f20"

      def install
        bin.install "zwrm-darwin-amd64" => "zwrm"
      end
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://releases.zwrm.eu/zwrmd/v0.46.3/zwrm-linux-arm64"
      sha256 "f0250790c4f2b3f18935a4dd6abac150b8923d575a66365d503c3132bb77d2d5"

      def install
        bin.install "zwrm-linux-arm64" => "zwrm"
      end
    elsif Hardware::CPU.intel?
      url "https://releases.zwrm.eu/zwrmd/v0.46.3/zwrm-linux-amd64"
      sha256 "c52ac009367704909c9c103bdcf2f2e7c03277c3ede08dcd91f80d808534a033"

      def install
        bin.install "zwrm-linux-amd64" => "zwrm"
      end
    end
  end

  test do
    assert_match "zwrm", shell_output("#{bin}/zwrm --help")
  end
end
